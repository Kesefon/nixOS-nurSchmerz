{
  lib,
  config,
  pkgs,
  ...
}:

{
  programs.gram = {
    enable = true;
    settings = {
      tabs = {
        show_diagnostics = "errors";
        git_status = true;
      };
      status_bar = {
        active_encoding_button = "enabled";
      };
      colorize_brackets = true;
      middle_click_paste = true;
      ensure_final_newline_on_save = false;
      remove_trailing_whitespace_on_save = false;
      indent_guides = {
        background_coloring = "disabled";
        coloring = "indent_aware";
      };
      preferred_line_length = 120;
      autosave = "on_focus_change";
      client_side_decoration_rounding = 5.0;
      buffer_font_family = lib.head config.fonts.fontconfig.defaultFonts.monospace;
      session = {
        restore_unsaved_buffers = true;
      };
      use_system_prompts = true;
      use_system_path_prompts = true;
      base_keymap = "JetBrains";
      theme = {
        mode = "system";
        light = "Melange Light";
        dark = "Melange Dark";
      };
      lsp = {
        nil.binary = {
          path = lib.getExe pkgs.nil;
          arguments = [ ];
        };
      };
    };
    extraPackages = with pkgs; [
      nil
    ];
    keymaps = [
      {
        context = "Editor";
        bindings = {
          ctrl-enter = "editor::DuplicateSelection";
        };
      }
    ];
  };
}
