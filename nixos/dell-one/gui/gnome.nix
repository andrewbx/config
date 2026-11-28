{ config, pkgs, lib, ... }:

{
  services.displayManager.gdm = {
    enable = true;

    settings = {
      daemon = {
        AutomaticLoginEnable = false;
      };
    };
  };

  # Enable the native host connector service
  services.gnome.gnome-browser-connector.enable = true;

  # Link the browser connector files globally so Brave can see them
  environment.etc."chromium/native-messaging-hosts/org.gnome.chrome_gnome_shell.json".source = 
    "${pkgs.gnome-browser-connector}/etc/chromium/native-messaging-hosts/org.gnome.chrome_gnome_shell.json";

  services.desktopManager.gnome.enable = true;
  services.desktopManager.cosmic.enable = false;
  services.displayManager.cosmic-greeter.enable = false;

  # Force GNOME's Login Manager (GDM) to load the Pixel Pusher backdrop at startup
  services.desktopManager.gnome.extraGSettingsOverrides = ''
    [org.gnome.shell]
    always-show-log-out=true
  '';

  environment.systemPackages = with pkgs; [
    gtk3
    gnomeExtensions.just-perfection
    gnomeExtensions.appindicator
    gnomeExtensions.no-overview
    gnomeExtensions.dash-to-dock
    gnomeExtensions.desktop-icons-ng-ding
    gnomeExtensions.blur-my-shell
    gnomeExtensions.appindicator
    gnomeExtensions.caffeine
    hardinfo2
  ];

  programs.dconf.enable = true;

  programs.dconf.profiles.user.databases = [
    {
      lockAll = false;

      settings = {
        "org/gnome/shell" = {
          enabled-extensions = [
            pkgs.gnomeExtensions.dash-to-dock.extensionUuid           
          ];
        };

        "org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          monospace-font-name = "JetBrainsMono Nerd Font Mono 12";
          clock-show-weekday = true;
          show-battery-percentage = true;
          enable-hot-corners = true;
        };

        "org/gnome/desktop/wm/preferences" = {
          button-layout = "close,minimize,maximize:";
        };

        "org/gnome/desktop/wm/keybindings" = {
          close = [ "<Super>q" ];
          show-desktop = [ "<Super>d" ];
        };

        "org/gnome/desktop/peripherals/touchpad" = {
          tap-to-click = false;
          natural-scroll = false;
        };
      };
    }
  ];

  environment.sessionVariables.XDG_DATA_DIRS = lib.mkAfter [
    "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
    "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  ];

  security.wrappers.cdrecord = {
    source = "${pkgs.cdrtools}/bin/cdrecord";
    owner = "root";
    group = "cdrom";
    capabilities = "cap_dac_read_search,cap_dac_override,cap_sys_rawio,cap_ipc_lock,cap_net_raw,cap_sys_nice+ep";
  };
}
