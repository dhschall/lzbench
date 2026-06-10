{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSEnv {
  name = "lzbench-cpu-env";
  targetPkgs = pkgs: with pkgs; [

    llvmPackages.clang
    llvmPackages.libcxx
    llvm
    glibc.static

    # Add any other compiler tools your SPEC config needs here (e.g., gfortran, m4)
  ];
  runScript = "bash";
}).env
