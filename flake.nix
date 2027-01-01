{
  description = "NixOS configuration with Google Calendar and Outlook app windows, and wih fetch";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  inputs.fetch.url = "github:areofyl/fetch";

  outputs = { self, nixpkgs, fetch, ... }: {
    nixosConfigurations.djuro-laptop-thinkpad = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        ({ pkgs, ... }: {
          nix.settings.experimental-features = [ "nix-command" "flakes" ];

          environment.systemPackages = [
            fetch.packages.${pkgs.stdenv.hostPlatform.system}.default
            pkgs.chromium
            (pkgs.makeDesktopItem {
              name = "google-calendar";
              desktopName = "Google Calendar";
              comment = "Open Google Calendar in its own window";
              exec = "${pkgs.chromium}/bin/chromium --app=https://calendar.google.com";
              icon = "chromium";
              categories = [ "Office" "Calendar" ];
            })
            (pkgs.makeDesktopItem {
              name = "microsoft-outlook";
              desktopName = "Microsoft Outlook";
              comment = "Open Microsoft Outlook in its own window";
              exec = "${pkgs.chromium}/bin/chromium --app=https://outlook.office.com/mail/";
              icon = "chromium";
              categories = [ "Office" ];
            })
          ];
        })
      ];
    };
  };
}
