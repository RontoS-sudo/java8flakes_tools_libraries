{
  description = "A reproducible development environment for a Python project";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux"; # Pastikan ini sesuai dengan arsitektur Anda
      pkgs = nixpkgs.legacyPackages.${system};

      buildInputs = with pkgs; [
	jdk8
	maven
	poetry
        git
        sqlite
      ];

    in
    {
      devShells.${system}.default = pkgs.mkShell {
        inherit buildInputs;

        shellHook = ''
          echo "=========================================="
          echo "  JAVANYA BISA COY🤑🤑🤑🤑 "
          echo "       PBO GIH KARANG      "
          echo "=========================================="
        '';
      };
    };
}
