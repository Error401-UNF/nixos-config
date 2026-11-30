{ config, pkgs, lib, ... }:

let
  # Picom v12+ config with Hyprland-style popin open/close & tiling geometry animations
  picomConf = pkgs.writeText "picom.conf" ''
    backend = "glx";
    vsync = false;
    use-damage = true;
    unredir-if-possible = false;

    shadow = true;
    shadow-radius = 18;
    shadow-offset-x = -9;
    shadow-offset-y = -9;
    shadow-opacity = 0.45;

    fading = true;
    fade-in-step = 0.07;
    fade-out-step = 0.07;
    fade-delta = 4;

    animations = (
      {
        triggers = ["open", "show"];
        preset = "appear";
        duration = 0.16;
        scale = 0.87;
      },
      {
        triggers = ["close", "hide"];
        preset = "disappear";
        duration = 0.12;
        scale = 0.87;
      },
      {
        triggers = ["geometry"];
        preset = "geometry-change";
        duration = 0.16;
      }
    );
  '';

  # Noctalia-inspired dark modern 5x3 card-grid Rofi theme
  rofiKanagawaGrid = pkgs.writeText "kanagawa-grid.rasi" ''
    * {
      bg:           #1F1F28;
      bg-card:      #2A2A37;
      bg-selected:  #363646;
      fg:           #DCD7BA;
      fg-dim:       #727169;
      accent:       #7E9CD8;
      cyan:         #7AA89F;
      background-color: transparent;
      text-color:   @fg;
      font:         "Sans Serif 10";
    }

    window {
      width:            760px;
      background-color: @bg;
      border:           2px;
      border-color:     @cyan;
      border-radius:    18px;
      padding:          22px;
    }

    mainbox {
      spacing:  16px;
      children: [ inputbar, listview, mode-switcher ];
    }

    inputbar {
      background-color: @bg-card;
      border:           1px;
      border-color:     @bg-selected;
      border-radius:    12px;
      padding:          12px 16px;
      spacing:          10px;
      children:         [ prompt, entry ];
    }

    prompt {
      text-color: @cyan;
      font:       "Sans Serif Bold 11";
    }

    entry {
      placeholder:       "Search applications...";
      placeholder-color: @fg-dim;
    }

    listview {
      columns:      5;
      lines:        3;
      spacing:      12px;
      fixed-height: true;
      cycle:        true;
    }

    element {
      orientation:      vertical;
      background-color: @bg-card;
      border:           1px;
      border-color:     transparent;
      border-radius:    14px;
      padding:          16px 10px;
      spacing:          10px;
    }

    element-icon {
      size:             56px;
      horizontal-align: 0.5;
    }

    element-text {
      horizontal-align: 0.5;
      vertical-align:   0.5;
    }

    element selected {
      background-color: @bg-selected;
      border-color:     @cyan;
      text-color:       @cyan;
    }

    mode-switcher {
      spacing: 10px;
    }

    button {
      background-color: @bg-card;
      text-color:       @fg-dim;
      border-radius:    10px;
      padding:          8px 12px;
      font:             "Sans Serif Bold 9";
    }

    button selected {
      background-color: @accent;
      text-color:       @bg;
    }
  '';
in
{
  services.xserver = {
    enable = true;
    videoDrivers = [ "amdgpu" ];

    deviceSection = ''
      Option "TearFree" "true"
      Option "DRI" "3"
      Option "VariableRefresh" "true"
    '';

    displayManager.startx.enable = true;

    windowManager.awesome = {
      enable = true;
      luaModules = with pkgs.luaPackages; [
        luarocks
        luadbi-mysql
      ];
    };
  };

  security.pam.services.i3lock.enable = true;

  systemd.services.betterlockscreen = {
    description = "Lock screen on sleep/suspend with betterlockscreen";
    before = [ "sleep.target" ];
    wantedBy = [ "sleep.target" ];
    serviceConfig = {
      User = "aaronb";
      Type = "forking";
      Environment = [
        "DISPLAY=:0"
        "XAUTHORITY=/home/aaronb/.Xauthority"
      ];
      ExecStart = "${pkgs.betterlockscreen}/bin/betterlockscreen -l dimblur";
      TimeoutSec = "infinity";
    };
  };

  services.picom = {
    enable = true;
    backend = "glx";
    vSync = false;

    shadow = true;
    shadowOffsets = [ (-9) (-9) ];
    shadowOpacity = 0.45;

    fade = true;
    fadeDelta = 4;
    fadeSteps = [ 0.07 0.07 ];

    settings = {
      shadow-radius = 18;
      use-damage = true;
      unredir-if-possible = false;

      animations = [
        {
          triggers = [ "open" "show" ];
          preset = "appear";
          duration = 0.16;
          scale = 0.87;
        }
        {
          triggers = [ "close" "hide" ];
          preset = "disappear";
          duration = 0.12;
          scale = 0.87;
        }
        {
          triggers = [ "geometry" ];
          preset = "geometry-change";
          duration = 0.16;
        }
      ];
    };
  };

  systemd.user.services.picom.unitConfig.ConditionEnvironment = [
    "XDG_SESSION_TYPE=x11"
  ];

  environment.variables.ROFI_CONFIG_FILE = toString (pkgs.writeText "config.rasi" ''
    configuration {
      modi: "drun,window,run";
      display-drun: "Apps";
      display-window: "Windows";
      display-run: "Run";
      show-icons: true;
      icon-theme: "Adwaita";
      terminal: "kitty";
      drun-display-format: "{name}";
      sorting-method: "fzf";
      drun-use-desktop-cache: true;
    }
    @theme "${rofiKanagawaGrid}"
  '');

  environment.systemPackages = with pkgs; [
    betterlockscreen
    polybar
    rofi
    albert
    maim
    xclip
    vicinae
    xss-lock
    xdotool
    xwininfo
    xprop
    arandr
    brightnessctl
    networkmanagerapplet
    blueman
  ];
}
