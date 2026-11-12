{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
    };
  in {
    devShells.${system}.default = pkgs.mkShell {
      nativeBuildInputs = with pkgs; [
        llvmPackages.libclang
        stdenv.cc
        pkg-config
        ffmpeg
        clang

        cargo
        rustfmt
        clippy
        rust-analyzer

        perf
      ];

      inputsFrom = [
        pkgs.ffmpeg
      ];

      LIBCLANG_PATH = "${pkgs.llvmPackages.libclang.lib}/lib";

      BINDGEN_EXTRA_CLANG_ARGS = with pkgs; ''
        -I${stdenv.cc.cc.lib}/include
        -I${stdenv.cc.libc.dev}/include
      '';
    };
  };
}
