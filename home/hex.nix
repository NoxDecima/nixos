# Hex local-first voice dictation (https://anoma.ly/hex/)
# Hyprland needs an explicit bind (SUPER+D in hypr-config/keybinds.lua); the
# shortcut set in Hex's settings is ignored.
# Autostart: the module's `autostart` hangs the service off
# graphical-session.target, which never activates here (no UWSM), so
# hyprland.lua runs `systemctl --user start hex` instead.
{ inputs, settings, ... }:

{
    imports = [ inputs.hex.homeManagerModules.default ];

    programs.hex = {
        enable = true;
        # The module defaults to building Hex against our nixpkgs (26.05);
        # use the flake's own package so it builds against the nixpkgs Hex
        # pins and tests with.
        package = inputs.hex.packages.${settings.system}.default;
    };
}
