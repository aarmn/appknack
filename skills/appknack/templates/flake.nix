{
  description = "APP: one-line description";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # Rust: rust-overlay reads the same rust-toolchain.toml as everyone else.
    rust-overlay = { url = "github:oxalica/rust-overlay"; inputs.nixpkgs.follows = "nixpkgs"; };
  };

  outputs = { self, nixpkgs, rust-overlay }:
    let
      systems = { x86_64-linux = "linux-x64"; aarch64-linux = "linux-arm64"; x86_64-darwin = "darwin-x64"; aarch64-darwin = "darwin-arm64"; };
      forAll = f: nixpkgs.lib.genAttrs (builtins.attrNames systems) (system: f system (import nixpkgs { inherit system; overlays = [ rust-overlay.overlays.default ]; }));
      # `just pkg-nix` rewrites version and hashes after each release.
      version = "0.0.0";
      hashes = {
        "linux-x64" = { hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; };
        "linux-arm64" = { hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; };
        "darwin-x64" = { hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; };
        "darwin-arm64" = { hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; };
      };
    in {
      packages = forAll (system: pkgs:
        let target = systems.${system}; in rec {
          # Prebuilt release binary: fast to install, same bits as every other channel.
          bin = pkgs.stdenvNoCC.mkDerivation {
            pname = "APP"; inherit version;
            src = pkgs.fetchurl { url = "https://github.com/OWNER/REPO/releases/download/v${version}/APP-${version}-${target}.tar.gz"; inherit (hashes.${target}) hash; };
            sourceRoot = ".";
            nativeBuildInputs = pkgs.lib.optionals pkgs.stdenv.isLinux [ pkgs.autoPatchelfHook ];
            installPhase = ''
              install -Dm755 APP $out/bin/APP
              [ -d share ] && cp -r share $out/ || true
            '';
          };
          # From source (Rust). Bun: stdenv + bun build --compile; Python: python3Packages.buildPythonApplication.
          fromSource = (pkgs.makeRustPlatform {
            cargo = pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml;
            rustc = pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml;
          }).buildRustPackage {
            pname = "APP";
            version = (builtins.fromTOML (builtins.readFile ./Cargo.toml)).package.version;
            src = ./.;
            cargoLock.lockFile = ./Cargo.lock;
          };
          default = bin;
        });

      devShells = forAll (system: pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [ just gh jq (rust-bin.fromRustupToolchainFile ./rust-toolchain.toml) ];
        };
      });
    };
}
