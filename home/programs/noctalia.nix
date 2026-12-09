{ pkgs, config, ... }:

{
  programs.noctalia = {
    enable = true;

    settings = {
      accessibility = {
        ui_scale = 1.4;
      };

      backdrop = {
        blur_intensity = 0.7;
        enabled = true;
        tint_intensity = 0.0;
      };

      bar = {
        order = [ "default" "Side" ];

        Side = {
          auto_hide = true;
          background_opacity = 0.6;
          capsule_thickness = 0.8;
          center = [ "group:g1" ];
          enabled = true;
          end = [ ];
          font_weight = 800;
          margin_ends = 0;
          position = "bottom";
          reserve_space = false;
          scale = 1.5;
          shadow = false;
          show_on_workspace_switch = false;
          start = [ ];
          thickness = 70;
          widget_spacing = 17;

          dead_zone.actions.left =
            "panel-toggle control-center home";

          capsule_group = [
            {
              accordion = false;
              accordion_direction = "end";
              enabled = true;
              fill = "surface_variant";
              id = "g1";
              members = [
                "session"
                "settings"
                "taskbar"
                "clipboard"
                "todo_2"
                "notifications"
              ];
              opacity = 1.0;
              padding = 6.0;
            }
          ];
        };

        default = {
          capsule_fill = "outline_variant";
          center = [ "clock" "date" ];
          end = [ "cpu" "ram" "battery" "network" ];
          font_family = "JetBrainsMono Nerd Font Mono";
          margin_ends = 0;
          radius_top_left = 0;
          radius_top_right = 0;
          scale = 1.25;
          shadow = false;
          start = [ "text_2" "workspaces" ];
          thickness = 40;
          widget_spacing = 17;

          dead_zone.actions.left =
            "panel-toggle control-center home";
        };
      };

      brightness = {
        enable_ddcutil = true;
        minimum_brightness = 0.05;
      };

      control_center.sidebar_section = "none";

      desktop_widgets = {
        schema_version = 2;
        widget_order = [ ];

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        widget."desktop-widget-0000000000000001" = {
          box_height = 144.0;
          box_width = 320.0;
          cx = 3568.0;
          cy = 1968.0;
          output = "HDMI-A-1";
          rotation = 0.0;
          type = "clock";
        };
      };

      dock = {
        background_opacity = 1.0;
        enabled = false;
        magnification = false;
        reserve_space = false;
        shadow = false;
        show_dots = true;
        smart_auto_hide = true;
      };

      hooks = {
        started = "noctalia msg session lock";
      };

      hot_corners.top_left.action = "control_center";

      idle = {
        behavior_order = [
          "lock-and-suspend"
          "lock"
          "screen-off"
        ];

        behavior = {
          lock = {
            action = "lock";
            enabled = false;
            timeout = 600.0;
          };

          lock-and-suspend = {
            action = "lock_and_suspend";
            enabled = false;
            timeout = 300.0;
          };

          screen-off = {
            action = "screen_off";
            enabled = false;
            timeout = 660.0;
          };
        };
      };

      location.address = "Gouda, Netherlands";

      lockscreen = {
        blurred_desktop = true;
      };

      lockscreen_widgets = {
        enabled = true;
        schema_version = 2;

        widget_order = [
          "lockscreen-login-box@eDP-1"
          "lockscreen-login-box@HDMI-A-1"
          "lockscreen-widget-0000000000000001"
          "lockscreen-widget-0000000000000002"
          "lockscreen-widget-0000000000000003"
        ];

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        widget = {
          "lockscreen-login-box@HDMI-A-1" = {
            box_height = 70.0;
            box_width = 272.0;
            cx = 1920.0;
            cy = 1496.0;
            output = "HDMI-A-1";
            placement_height = 2160.0;
            placement_width = 3840.0;
            rotation = 0.0;
            type = "login_box";

            settings = {
              background_color = "surface_variant";
              background_opacity = 0.0;
              background_radius = 12.0;
              center_password_text = true;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "compact";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = false;
              show_media = false;
              show_session_buttons = true;
              show_unlock_hint = false;
              show_weather = false;
            };
          };

          "lockscreen-login-box@eDP-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 960.0;
            cy = 1001.5;
            output = "eDP-1";
            placement_height = 1200.0;
            placement_width = 1920.0;
            rotation = 0.0;
            type = "login_box";

            settings = {
              background_color = "surface_variant";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
          };

          lockscreen-widget-0000000000000001 = {
            box_height = 400.0;
            box_width = 672.0;
            cx = 1920.0;
            cy = 896.0;
            output = "HDMI-A-1";
            placement_height = 2160.0;
            placement_width = 3840.0;
            rotation = 0.0;
            type = "clock";

            settings = {
              background = false;
              background_opacity = 1.0;
              color = "primary";
              format = "{:%H}";
            };
          };

          lockscreen-widget-0000000000000002 = {
            box_height = 400.0;
            box_width = 672.0;
            cx = 1920.0;
            cy = 1264.0;
            output = "HDMI-A-1";
            placement_height = 2160.0;
            placement_width = 3840.0;
            rotation = 0.0;
            type = "clock";

            settings = {
              background = false;
              background_opacity = 1.0;
              color = "secondary";
              format = "{:%M}";
            };
          };

          lockscreen-widget-0000000000000003 = {
            box_height = 0.0;
            box_width = 0.0;
            cx = 1920.0;
            cy = 1080.0;
            output = "HDMI-A-1";
            placement_height = 2160.0;
            placement_width = 3840.0;
            rotation = 0.0;
            type = "clock";

            settings = {
              background = false;
              color = "tertiary";
              format = "{:%S}";
            };
          };
        };
      };

      notification.background_opacity = 0.99999997764825821;

      osd.background_opacity = 0.99999997764825821;

      plugin_settings = {
        "nightwatch75/todo" = {
          panel_placement = "floating";
        };

        "ramosdetrigo/godot-provider" = {
          godot_command =
            "/opt/godot/Godot_v4.7.1-stable_mono_linux.x86_64";
        };

        "yuuto/calculator" = {
          panel_placement = "floating";
        };
      };

      plugins.enabled = [
        "yuuto/calculator"
        "ramosdetrigo/godot-provider"
        "nightwatch75/todo"
      ];

      shell = {
        app_icon_color = "primary";
        avatar_path = "";
        corner_radius_scale = 2.0;
        font_family = "JetBrainsMono Nerd Font Mono";
        niri_overview_type_to_launch_enabled = true;
        polkit_agent = true;
        popup_shadows = false;
        telemetry_enabled = true;

        panel = {
          clipboard_placement = "floating";
          clipboard_position = "auto";
          control_center_placement = "floating";
          open_near_click_clipboard = true;
          open_near_click_control_center = true;
          open_near_click_session = true;
          session_placement = "floating";
          shadow = false;
          wallpaper_placement = "floating";
        };

        session = {
          grid = true;
          grid_columns = 2;

          actions = [
            {
              action = "lock";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "1";
              variant = "default";
            }

            {
              action = "logout";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "2";
              variant = "default";
            }

            {
              action = "lock_and_suspend";
              countdown_seconds = 0.0;
              enabled = false;
              shortcut = "3";
              variant = "default";
            }

            {
              action = "reboot";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "4";
              variant = "default";
            }

            {
              action = "shutdown";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "5";
              variant = "destructive";
            }
          ];
        };

        shadow.alpha = 0.0;
      };

      theme = {
        builtin = "Tokyo-Night";
        community_palette = "Catppuccin Mocha Blue";
        mode = "dark";
        pure_black_dark = false;
        source = "community";
        wallpaper_scheme = "m3-content";
      };

      wallpaper = {
        directory = "/home/luuk/nixos-config/assets/wallpapers";
        edge_smoothness = 0.0;
        enabled = true;
        transition = [ "disc" "stripes" ];
        transition_duration = 1000;

        default.path =
          "/home/luuk/nixos-config/assets/wallpapers/image.jpg";

        last.path =
          "/home/luuk/nixos-config/assets/wallpapers/image.jpg";

        monitors = {
          "HDMI-A-1".path =
            "/home/luuk/nixos-config/assets/wallpapers/image.jpg";

          "eDP-1".path =
            "/home/luuk/Pictures/Wallpapers/image.jpg";
        };
      };

      weather.refresh_minutes = 60;

      widget = {
        active_window = {
          display = "text_only";
          max_length = 271;
          title_scroll = "always";
        };

        cpu = {
          display = "text";
          visualization = "none";
        };

        network = {
          show_label = false;
        };

        ram = {
          display = "text";
          stat = "ram_pct";
          visualization = "none";
        };

        spacer_2.type = "spacer";
        spacer_3.type = "spacer";

        taskbar = {
          anchor = true;
          capsule_padding = 2;
          group_by_workspace = true;
          group_single_icon_per_app = true;
          hide_empty_workspaces = true;
          minimal = true;
          scale = 1.75;
          show_active_indicator = false;
          show_workspace_label = false;
          workspace_group_capsule = false;
        };

        text_2 = {
          color = "primary";
          scale = 2.5;
          text = "";
          type = "text";

          actions.left =
            "panel-toggle control-center home";
        };

        todo_2 = {
          type = "nightwatch75/todo:todo";
        };

        workspaces.scale = 1.2;
      };
    };
  };
}