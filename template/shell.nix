{ pkgs }:

pkgs.mkShell {
  packages = [
    pkgs.just
    pkgs.gdb
    pkgs.clang-tools # clangd, clang-format, clang-tidy
    pkgs.nixfmt
    pkgs.valgrind
    pkgs.bear
  ];

  # При -O0 glibc ругается, что _FORTIFY_SOURCE требует оптимизации.
  hardeningDisable = [ "fortify" ];

  shellHook = ''
    # clangd не читает NIX_CFLAGS_COMPILE и на NixOS сам по себе не находит
    # ни <vector>, ни остальной libstdc++. Спрашиваем пути у компилятора и
    # раскладываем в файл, который clangd понимает.
    {
      echo "-std=c++23"
      echo "-Wall"
      echo "-Wextra"
      echo | ''${CXX:-g++} -xc++ -E -v - 2>&1 \
        | sed -n '/#include <...> search starts here:/,/End of search list/p' \
        | grep "^ /" \
        | sed "s|^ |-isystem |"
    } > compile_flags.txt

    echo "g++ $(''${CXX:-g++} -dumpfullversion)"
  '';
}
