# ~/nixos-config/piper-tts.nix
{ config, pkgs, lib, ... }:

let
  wyomingOpenAiBridge = pkgs.writers.writePython3Bin "wyoming-openai-tts" {
    libraries = with pkgs.python3Packages; [
      fastapi
      uvicorn
      wyoming
    ];
    flakeIgnore = [ "E302" "E501" ];
  } ''
    import io
    import os
    import subprocess
    import tempfile
    import wave
    from fastapi import FastAPI, Request
    from fastapi.responses import Response
    import uvicorn
    from wyoming.audio import AudioChunk, AudioStart, AudioStop
    from wyoming.client import AsyncTcpClient
    from wyoming.tts import Synthesize

    app = FastAPI()


    async def synthesize_wyoming(text: str, fmt: str = "wav") -> bytes:
        buf = io.BytesIO()
        async with AsyncTcpClient("127.0.0.1", 10200) as client:
            await client.write_event(Synthesize(text=text).event())
            wav_file = None
            while True:
                event = await client.read_event()
                if event is None:
                    break
                if AudioStart.is_type(event.type):
                    start = AudioStart.from_event(event)
                    wav_file = wave.open(buf, "wb")
                    wav_file.setnchannels(start.channels)
                    wav_file.setsampwidth(start.width)
                    wav_file.setframerate(start.rate)
                elif AudioChunk.is_type(event.type) and wav_file is not None:
                    chunk = AudioChunk.from_event(event)
                    wav_file.writeframes(chunk.audio)
                elif AudioStop.is_type(event.type):
                    if wav_file is not None:
                        wav_file.close()
                    break

        suffix = ".pcm" if fmt == "pcm" else ".wav"
        out_fmt = "s16le" if fmt == "pcm" else "wav"

        with tempfile.NamedTemporaryFile(suffix=suffix, delete=False) as tmp:
            tmp_path = tmp.name

        try:
            subprocess.run(
                [
                    "${pkgs.ffmpeg}/bin/ffmpeg",
                    "-y",
                    "-hide_banner",
                    "-loglevel",
                    "error",
                    "-i",
                    "pipe:0",
                    "-map_metadata",
                    "-1",
                    "-ac",
                    "1",
                    "-ar",
                    "24000",
                    "-acodec",
                    "pcm_s16le",
                    "-f",
                    out_fmt,
                    tmp_path,
                ],
                input=buf.getvalue(),
                check=True,
            )
            with open(tmp_path, "rb") as f:
                return f.read()
        finally:
            if os.path.exists(tmp_path):
                os.remove(tmp_path)


    @app.post("/v1/audio/speech")
    async def speech(request: Request):
        body = await request.json()
        text = body.get("input", "")
        req_fmt = str(body.get("response_format", "wav")).lower()
        fmt = "pcm" if req_fmt == "pcm" else "wav"
        media_type = "audio/pcm" if fmt == "pcm" else "audio/wav"
        audio_bytes = await synthesize_wyoming(text, fmt=fmt)
        return Response(content=audio_bytes, media_type=media_type)


    if __name__ == "__main__":
        uvicorn.run(app, host="127.0.0.1", port=8000)
  '';
in
{
  environment.systemPackages = with pkgs; [
    wyoming-piper
    wmctrl
    xdotool
    xwininfo
    xprop
  ];

  services.wyoming.piper.servers.capri = {
    enable = true;
    voice = "en_US-lessac-high";
    uri = "tcp://127.0.0.1:10200";
  };

  systemd.services.wyoming-openai-tts = {
    description = "OpenAI-compatible HTTP bridge for Wyoming Piper TTS";
    wantedBy = [ "multi-user.target" ];
    after = [ "wyoming-piper-capri.service" ];
    requires = [ "wyoming-piper-capri.service" ];
    serviceConfig = {
      ExecStart = "${wyomingOpenAiBridge}/bin/wyoming-openai-tts";
      Restart = "on-failure";
      RestartSec = "3s";
      DynamicUser = true;
    };
  };
}
