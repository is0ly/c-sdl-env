# c-sdl-env

C + GCC + SDL3 окружение для NixOS.

Flake добавляет GCC, SDL3 и runtime-библиотеки, которые SDL3 использует для Wayland, Vulkan и OpenGL/EGL.

## В проекте

```sh
echo 'use flake github:is0ly/c-sdl-env' > .envrc
direnv allow
```

После входа в каталог доступны `gcc` и SDL3, а `LD_LIBRARY_PATH` уже содержит:

- SDL3;
- Wayland client libraries;
- xkbcommon;
- Vulkan loader;
- GLVND;
- системный графический драйвер NixOS из `/run/opengl-driver/lib`.

Собирать обычным GCC:

```sh
gcc main.c -o game -lSDL3
./game
```

## Разово, без direnv

```sh
nix develop github:is0ly/c-sdl-env
```

## Важно

Этот flake рассчитан на `x86_64-linux` и прежде всего на NixOS с Wayland. Он не принуждает SDL использовать конкретный video/render driver: SDL выбирает его сама. Flake только предоставляет компилятор, SDL3 и необходимые динамические библиотеки.
