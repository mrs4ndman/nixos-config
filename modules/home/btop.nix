{ pkgs, ... }:

{
  programs.btop = {
    enable = true;

    # Necesario para leer métricas de tu gráfica NVIDIA (y la integrada si es Intel/AMD)
    package = pkgs.btop-cuda;

    themes = {
      rose-pine = builtins.readFile (
        pkgs.fetchurl {
          url = "https://raw.githubusercontent.com/rose-pine/btop/refs/heads/main/rose-pine.theme";
          sha256 = "sha256-CIZ1OHsLNmXwQkrGslB0jezY8jh6Cs+CG8j0eoDP0sY";
        }
      );
      rose-pine-dawn = builtins.readFile (
        pkgs.fetchurl {
          url = "https://raw.githubusercontent.com/rose-pine/btop/refs/heads/main/rose-pine-dawn.theme";
          sha256 = "sha256-nFhj/v4szOUuBu/Aydem8fdTh+DexQRSuwu7ViZnQ6w";
        }
      );
      rose-pine-moon = builtins.readFile (
        pkgs.fetchurl {
          url = "https://raw.githubusercontent.com/rose-pine/btop/refs/heads/main/rose-pine-moon.theme";
          sha256 = "sha256-iJNhWAQ6xzl6EsI0wWxtN14/KqZ7YWZFJaqFOZjLO8g";
        }
      );
    };

    settings = {
      # Tema Rosé Pine (btop incluye "rose-pine" de serie)
      color_theme = "rose-pine";
      theme_background = true;
      truecolor = true;
      force_tty = false;

      # Diseño y cajas (añadido gpu0 y gpu1 para NVIDIA + integrada)
      presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
      shown_boxes = "cpu net proc mem gpu0 gpu1";
      rounded_corners = true;
      terminal_sync = true;
      background_update = true;
      clock_format = "%X";

      # Controles y refresco
      vim_keys = true;
      update_ms = 500;
      save_config_on_exit = false; # Recomendado en false para evitar conflictos con el enlace simbólico de Nix

      # Símbolos de gráficas
      graph_symbol = "braille";
      graph_symbol_cpu = "default";
      graph_symbol_mem = "default";
      graph_symbol_net = "default";
      graph_symbol_proc = "default";

      # Procesos
      proc_sorting = "memory";
      proc_reversed = false;
      proc_tree = false;
      proc_colors = true;
      proc_gradient = true;
      proc_per_core = false;
      proc_mem_bytes = true;
      proc_cpu_graphs = true;
      proc_info_smaps = false;
      proc_left = false;
      proc_filter_kernel = false;
      proc_aggregate = false;
      keep_dead_proc_usage = false;

      # CPU
      cpu_graph_upper = "total";
      cpu_graph_lower = "total";
      cpu_invert_lower = true;
      cpu_single_graph = false;
      cpu_bottom = false;
      show_uptime = true;
      show_cpu_watts = true;
      check_temp = true;
      cpu_sensor = "Auto";
      show_coretemp = true;
      cpu_core_map = "";
      temp_scale = "celsius";
      show_cpu_freq = true;
      freq_mode = "first";
      custom_cpu_name = "";

      # Memoria y Discos
      base_10_sizes = false;
      mem_graphs = true;
      mem_below_net = false;
      zfs_arc_cached = true;
      show_swap = true;
      swap_disk = true;
      show_disks = true;
      disks_filter = "";
      only_physical = true;
      use_fstab = true;
      zfs_hide_datasets = false;
      disk_free_priv = false;
      show_io_stat = true;
      io_mode = false;
      io_graph_combined = false;
      io_graph_speeds = "";

      # Red
      net_download = 100;
      net_upload = 100;
      net_auto = true;
      net_sync = true;
      net_iface = "";
      base_10_bitrate = "Auto";

      # Batería y Logs
      show_battery = true;
      selected_battery = "Auto";
      show_battery_watts = true;
      log_level = "WARNING";
    };
  };
}
