#!/bin/sh

mkdir -p build

CFLAGS="-Wall -Werror"
LFLAGS=""

if [ "$DEBUG" = "1" ]; then
  CFLAGS="$CFLAGS -g -O0"
fi

clang $CFLAGS $LFLAGS src/main.c -o build/main
