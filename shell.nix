{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    python311
    python311Packages.pip
    python311Packages.virtualenv
    stdenv.cc.cc.lib
    gcc
    zlib
  ];

  shellHook = ''
    export LD_LIBRARY_PATH="${pkgs.stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
    echo "NixOS development environment loaded"
    echo "LD_LIBRARY_PATH set to: $LD_LIBRARY_PATH"
  '';
}
