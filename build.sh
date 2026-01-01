#!/bin/bash

source /home/tracy/.emsdk/emsdk_env.sh

# Build to Web Assembly
emcc -o ./out/index.html \
  main.c -Os -Wall /home/tracy/.raylib/src/libraylib.a \
  -I. -I /usr/include/ \
  -L. -L /home/tracy/.raylib/src \
  -s USE_GLFW=3 \
  -s ASYNCIFY \
  --shell-file shell.html \
  -s TOTAL_STACK=64MB \
  -s INITIAL_MEMORY=128MB \
  -s ASSERTIONS \
  -DPLATFORM_WEB
