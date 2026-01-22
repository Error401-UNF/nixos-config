{ pkgs, ...}: {
  home.stateVersion = "25.11";
  home.username = "aaronb";
  home.homeDirectory = builtins.getEnv "HOME";

  systemd.user.services.home-manager = {
    Unit = {
      Description = "Home Manager environment activation";
      After = [ "graphical-session.target" ]; # Keep this
    };
    Service = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.home-manager}/bin/home-manager switch";
    };
    Install = {
      WantedBy = [ "desktop.target" ];
    };
  };

  programs.bash = {
    enable = true;
    bashrcExtra = ''
      . ~/oldbashrc/.bashrc
    '';
  };

  programs.neovim = {
    enable = true;
    extraPackages = with pkgs; [
      nil        # Nix Language Server
      alejandra  # A popular formatter for Nix
    ];
    plugins = with pkgs.vimPlugins; [
      # The core plugin to configure LSPs
      nvim-lspconfig
      # For syntax highlighting and structural navigation
      nvim-treesitter.withAllGrammars
      # Optional: A utility for asynchronous operations (often required)
      plenary-nvim
    ];
    extraLuaConfig = /* lua */ ''
      local lspconfig = require('lspconfig')

      -- Configure the 'nil_ls' language server
      lspconfig.nil_ls.setup {
        -- You can pass specific settings to nil here
        settings = {
          ['nil'] = {
            # Optional: Configure the external formatter (e.g., using alejandra)
            formatting = {
              command = { 'alejandra' },
            },
            # If you want to configure diagnostics, etc.
            # Example: Ignore unused variable warnings globally
            # ignoredDiagnostics = { 'unused_variable' },
          },
        },

        -- Optional: The 'on_attach' function is for keymaps, etc.
        on_attach = function(client, bufnr)
          # Enable formatting on save for nil files
          if client.name == "nil_ls" then
            client.server_capabilities.document_formatting = true
          end
        end,
      }
    '';
  };
}
