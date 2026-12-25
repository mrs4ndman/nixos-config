{ ... }:

{
  programs.wofi = {
    enable = true;
    settings = {
      width = 600;
      height = 360;
      location = "top";
      show = "drun";
      prompt = "Search...";
      filter_rate = 100;
      allow_markup = true;
      allow_images = true;
      image_size = 24;
      insensitive = true;
    };
    style = ''
      /* Rosé Pine (base) */
      @define-color base     #191724;
      @define-color surface  #1f1d2e;
      @define-color overlay  #26233a;
      @define-color muted    #6e6a86;
      @define-color subtle   #908caa;
      @define-color text     #e0def4;
      @define-color love     #eb6f92;
      @define-color gold     #f6c177;
      @define-color rose     #ebbcba;
      @define-color pine     #31748f;
      @define-color foam     #9ccfd8;
      @define-color iris     #c4a7e7;
      @define-color highlight_low  #21202e;
      @define-color highlight_med  #403d52;
      @define-color highlight_high #524f67;

      window {
        margin: 0px;
        background-color: @base;
        border: 2px solid @love;
        border-radius: 12px;
        color: @text;
        font-family: "JetBrainsMono Nerd Font", monospace;
        font-size: 13px;
      }

      #input {
        margin: 5px;
        padding: 8px 12px;
        border-radius: 8px;
        border: none;
        color: @love;
        background-color: @overlay;
      }

      #inner-box {
        margin: 5px;
        border: none;
        background-color: @overlay;
        color: @base;
        border-radius: 8px;
      }

      #outer-box {
        margin: 15px;
        border: none;
        background-color: @base;
        border-radius: 12px;
      }

      #scroll {
        margin: 0px;
        border: none;
      }

      #img {
        margin-right: 10px;
        background-color: transparent;
      }

      #text {
        margin: 5px;
        border: none;
        color: @text;
      }

      #entry {
        padding: 4px 8px;
        border-radius: 8px;
      }

      #entry:selected {
        background-color: @iris;
        color: @base;
        border-radius: 8px;
        outline: none;
      }

      #entry:selected * {
        background-color: @iris;
        color: @base;
        border-radius: 8px;
        outline: none;
      }
    '';
  };
}
