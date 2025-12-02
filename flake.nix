{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

  outputs = { self, nixpkgs }: {
    nixosConfigurations.aws = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        "${nixpkgs}/nixos/maintainers/scripts/ec2/amazon-image.nix"

        ({ pkgs, ... }: {
          networking.hostName = "repro";
          services.openssh.enable = true;
          users.users.root.openssh.authorizedKeys.keys = [ ];
        })
      ];
    };
    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, ... }: {
          networking.hostName = "repro";
          services.openssh.enable = true;
          users.users.root.openssh.authorizedKeys.keys = [ ];
        })
      ];
    };
  };
}

