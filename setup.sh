#!/bin/sh
# BACSE106 KernelWatch: check the lab tools and build xv6 once.
# Run it from this folder:   sh setup.sh
cd "$(dirname "$0")" || exit 1

missing=""
for tool in make gcc gdb qemu-system-i386; do
  command -v "$tool" >/dev/null 2>&1 || missing="$missing $tool"
done
# xv6 is a 32-bit kernel: gcc must be able to build 32-bit code.
if command -v gcc >/dev/null 2>&1 && ! gcc -m32 -c -x c /dev/null -o /dev/null 2>/dev/null; then
  missing="$missing gcc-multilib"
fi
if [ -n "$missing" ]; then
  echo "Missing:$missing"
  echo "Install them, then run  sh setup.sh  again:"
  echo "  sudo apt update && sudo apt install -y qemu-system-x86 gcc-multilib gdb make"
  case "$missing" in *gcc-multilib*)
    echo "To install gcc multilib, use this command:"
    echo "  sudo apt update && sudo apt install -y gcc-multilib" ;;
  esac
  exit 1
fi

echo "Building xv6 (about 30 seconds)..."
if make >setup.log 2>&1 && make fs.img >>setup.log 2>&1; then
  rm -f setup.log
  echo
  echo "KernelWatch ready. Every lab uses two terminals in this folder:"
  echo "  Terminal 1:  make qemu-nox-gdb"
  echo "  Terminal 2:  gdb -q -n -x .gdbinit -x kw/gdb/k02_syscall.gdb   (change the script for each lab)"
  echo "Your worksheet on Moodle names the script and the program for each lab."
else
  echo "The build failed. The last lines of setup.log:"
  tail -n 15 setup.log
  exit 1
fi
