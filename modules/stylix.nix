{ pkgs, ... }: {

  stylix = {
    enable = true;
    
    # 1. Provide a base image/wallpaper (Stylix can use this to auto-generate colors!)
    image = /home/mz/Downloads/spacewallpaper.jpg; 

    # 2. Pick a polar theme alignment (light or dark)
    polarity = "dark"; 

    # 3. Choose a color scheme framework (Base16 theme)
    # You can point directly to a built-in theme scheme file
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";

    # 4. Global Typography settings
    fonts = {
      monospace = {
        package = pkgs.nerdfonts.override { fonts = [ "JetBrainsMono" ]; };
        name = "JetBrainsMono Nerd Font Mono";
      };
      sansSerif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Sans";
      };
      serif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Serif";
      };
      sizes = {
        applications = 12;
        terminal = 14;
        desktop = 10;
      };
    };

    # 5. Global styling options (like background opacity)
    opacity = {
      applications = 1.0;
      terminal = 0.85;
      desktop = 1.0;
    };
    
    # 6. Target customization (Optional)
    # If a specific app looks bad with auto-theming, you can disable it here
    # targets.gnome.enable = false;
  };
}

