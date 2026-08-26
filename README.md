# cpp-env

Окружение и шаблон для проектов на C++ под NixOS.

## Новый проект

```sh
mkdir myproj && cd myproj
nix flake init -t github:is0ly/cpp-env
direnv allow
just run
```

## Что в шелле

- g++ из stdenv
- gdb — под него заточен gf2
- clangd, clang-format, clang-tidy (`clang-tools`)
- just, nixfmt, valgrind, bear

## Рецепты

- `fmt` — clang-format по `src`, nixfmt по флейкам
- `check` — синтаксис с `-Werror`, без сборки
- `tidy` — clang-tidy
- `build` / `run` / `debug` (gf2) / `gdb` / `memcheck` / `clean`
- `all` — fmt, check, build

## compile_flags.txt

Генерируется при каждом входе в шелл. clangd не читает `NIX_CFLAGS_COMPILE`,
поэтому пути к libstdc++ и libc вытаскиваются из самого компилятора. Файл
в `.gitignore` — это производная от окружения, а не часть проекта.

## Структура репозитория

```
flake.nix
README.md
template/
  flake.nix
  shell.nix
  justfile
  .clang-format
  .envrc
  .gitignore
  src/main.cpp
```

Файлы шаблона обязаны лежать именно в `template/` — на этот путь ссылается
`templates.default` в корневом флейке.

## Разово, без создания проекта

```sh
nix develop github:is0ly/cpp-env
```
