{
  lib,
  osConfig,
  pkgs,
  ...
}:

lib.mkIf osConfig.dotfiles.apps.zed.enable {
  programs.zed-editor = {
    enable = true;
    extensions = [
      "nix"
    ];
    # Keep settings declarative: Zed must not rewrite the generated file.
    mutableUserSettings = false;

    # Python support is built into Zed; the Nix extension adds Nix language
    # support and pairs with the system `nixd` and `nixfmt`.
    userSettings = {
      terminal.font_family = "Annotation Mono";
      accessible_mode = true;

      languages.Nix.language_servers = [
        "nixd"
        "!nil"
      ];

      vim.cursor_shape.insert = "bar";
      cursor_animation.enabled = true;

      icon_theme = "Warm Charmed Icons";
      theme = {
        mode = "system";
        light = "Noctalia Light";
        dark = "Noctalia Dark";
      };
      theme_overrides."Aura Dark" = {
        "editor.document_highlight.read_background" = "#00000000";
        "editor.document_highlight.write_background" = "#00000000";
        "border.variant" = "#15141C";
        border = "#15141C";
        "title_bar.background" = "#15141C";
        "panel.background" = "#15141C";
        "panel.focused_border" = "#4E466E";
        players = [
          {
            cursor = "#BD9DFF";
          }
        ];
        syntax = {
          comment.font_style = "italic";
          "comment.doc".font_style = "italic";
        };
      };

      title_bar = {
        open_menus_on_hover = false;
        show_menus = false;
        show_onboarding_banner = false;
        show_project_items = false;
        show_branch_name = false;
        show_user_menu = false;
      };
      tab_bar.show = false;
      toolbar = {
        selections_menu = true;
        quick_actions = false;
      };
      # The Vim mode indicator lives in the status bar.
      status_bar."experimental.show" = true;

      project_panel = {
        dock = "right";
        default_width = 400.0;
        hide_root = true;
        auto_fold_dirs = false;
        starts_open = false;
        git_status = false;
        sticky_scroll = false;
        scrollbar.show = "never";
      };
      outline_panel = {
        default_width = 300;
        indent_guides.show = "never";
      };
      file_finder.modal_max_width = "large";
      scrollbar.show = "never";
      gutter = {
        min_line_number_digits = 0;
        folds = false;
        runnables = false;
      };
      indent_guides = {
        background_coloring = "disabled";
        coloring = "fixed";
        active_line_width = 3;
        line_width = 3;
        enabled = true;
      };

      ui_font_family = "Annotation Mono";
      ui_font_size = 20;
      buffer_font_family = "Annotation Mono";
      buffer_font_size = 20;
      buffer_line_height.custom = 2;
      agent_buffer_font_size = 20;

      vim_mode = true;
      multi_cursor_modifier = "cmd_or_ctrl";
      cursor_shape = "block";
      cursor_blink = true;
      selection_highlight = false;
      drag_and_drop_selection.enabled = false;
      seed_search_query_from_cursor = "never";
      current_line_highlight = "none";
      show_whitespaces = "none";
      tab_size = 2;
      auto_indent = "none";
      auto_indent_on_paste = false;
      show_completions_on_input = false;
      show_completion_documentation = false;
      inline_code_actions = false;
      lsp_document_colors = "none";
      hover_popover_enabled = false;
      format_on_save = "off";
      autosave.after_delay.milliseconds = 1000;
      auto_update = false;
      extend_comment_on_newline = false;
      horizontal_scroll_margin = 1;
      vertical_scroll_margin = 1;
      when_closing_with_no_tabs = "keep_window_open";
      close_on_file_delete = true;
      restore_on_file_reopen = false;
      restore_on_startup = "empty_tab";
      session.restore_unsaved_buffers = false;

      git = {
        git_gutter = "hide";
        inline_blame.enabled = false;
      };
      centered_layout = {
        right_padding = 0.15;
        left_padding = 0.15;
      };

      # OpenCode as an external agent over ACP in Zed's agent panel.
      agent_servers.OpenCode = {
        type = "custom";
        command = lib.getExe pkgs.opencode;
        args = [ "acp" ];
      };

      # OpenCode Zen/Go as an LLM provider for Zed's native agent, separate from
      # the ACP external agent above. Zed reads the key from the system keychain
      # (Agent Settings -> LLM Providers -> OpenCode) or OPENCODE_API_KEY.
      language_models.opencode = {
        show_zen_models = true;
        show_go_models = true;
      };
    };
  };
}
