#!/usr/bin/env bash
set -x
export PATH="/mingw64/bin:$PATH"
ldd /mingw64/bin/clang.exe || true
echo "----"
/mingw64/bin/clang.exe --version
echo "RC=$?"
