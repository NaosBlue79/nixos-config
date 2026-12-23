{ config, lib, pkgs, ... }:

{
  programs.starship = {
    enable = true;

    # Instead of `settings = { ... }` inline, point at an external TOML file.
    # This file gets symlinked into ~/.config/starship.toml
    settings = builtins.fromTOML (builtins.readFile ./starship.toml);

    # Makes sure starship is initialized in your shells
    enableZshIntegration = true;
    enableBashIntegration = false;  # trim as desired
  };

  # Ensure the shell knows about it (usually redundant with the above,
  # but harmless and explicit)
  programs.zsh.enable = true;
}
