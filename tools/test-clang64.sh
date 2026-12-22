#!/usr/bin/env bash
export PATH="/clang64/bin:$PATH"
ldd /clang64/bin/clang.exe | head -40
echo "----"
/clang64/bin/clang.exe --version
echo "RC=$?"
echo 'int main(void){return 0;}' > /tmp/t.c
/clang64/bin/clang.exe --target=armv7-unknown-linux-musleabihf -nostdlib -c /tmp/t.c -o /tmp/t.o
echo "COMPILE=$?"
ls -la /tmp/t.o
