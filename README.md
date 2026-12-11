# KernelWatch: watch a real kernel run (BACSE106 Operating Systems lab)

In this lab you run **xv6**, a small teaching operating system, inside the **QEMU** emulator, and watch it with the **GDB** debugger while your own small programs run. You do not write kernel code. Each experiment gives you a tiny program and a GDB script that stops the kernel at the right moment and prints what is happening.

**The experiments and their worksheets are released on Moodle, one at a time.** Each worksheet tells you which GDB script to load and which program to run in xv6. This repository holds everything you need to run them.

## One-time setup

You need an Ubuntu machine (the lab PCs already have everything). On your own laptop, install the tools first:

```sh
sudo apt update && sudo apt install -y qemu-system-x86 gcc-multilib gdb make git
```

To install gcc multilib on its own, use this command:

```sh
sudo apt update && sudo apt install -y gcc-multilib
```

Then get this repository and build it:

```sh
git clone https://github.com/innovativeclass-lab/xv6-kernelwatch.git
cd xv6-kernelwatch
sh setup.sh
```

`setup.sh` checks the tools and builds xv6. It ends with **`KernelWatch ready.`** If a tool is missing, it tells you what to install.

If the course announces an update to this repository, run `git pull` and then `sh setup.sh` again.

## Every experiment: two terminals, both in the `xv6-kernelwatch` folder

| Terminal 1 (the machine) | Terminal 2 (the debugger) |
|---|---|
| `make qemu-nox-gdb` | `gdb -q -n -x .gdbinit -x kw/gdb/<script from your worksheet>` |
| waits for GDB… | type `c` (continue) to switch the machine on |
| at the `$` prompt, type the program your worksheet names | GDB stops and prints `>>` lines: read them |

For example, the system-call lab uses `gdb -q -n -x .gdbinit -x kw/gdb/k02_syscall.gdb` and the program `kwsys`.

**GDB commands you will use**

| Type | It does |
|---|---|
| `c` | continue running |
| `bt` | show which functions called this one |
| `finish` | run until the current function returns |
| `p <expression>` | print a value, e.g. `p cpus[0].proc->pid` |
| `info registers <names>` | show CPU registers, e.g. `info registers cs eip cr0` |
| **Ctrl-C** (in GDB) | pause the machine; `c` resumes it |

Your worksheet may introduce a few more commands; it explains each one.

**To stop:** type `quit` in GDB, then press **Ctrl-A** and then **X** in terminal 1.

## Submitting an experiment

1. Download the experiment's worksheet from Moodle.
2. Run every lab in it **yourselves**, on your own screen. Your numbers may differ from another team's.
3. Fill in one worksheet per team, with the screenshots it asks for.
4. Export it as **one PDF** and upload it on Moodle, then book your viva slot. In the viva, any team member may be asked to run any lab in that worksheet.

## If something goes wrong

| What you see | What to do |
|---|---|
| GDB reports the same breakpoint twice in a row | Type `c` again. This is a known QEMU quirk. |
| `Connection refused` when GDB starts | Start terminal 1 (`make qemu-nox-gdb`) first, then GDB. |
| terminal 1 says the port is already in use | An old QEMU is still running. Close it with Ctrl-A X in its terminal, or run `pkill qemu`. |
| xv6 seems frozen | GDB has stopped it at a breakpoint. Look at terminal 2 and type `c`. |
| `setup.sh` says something is missing | Install what it names, then run `sh setup.sh` again. |

## What is in this repository

- The **xv6** source code from [mit-pdos/xv6-public](https://github.com/mit-pdos/xv6-public) (commit `eeb7b41`), with three changes to the `Makefile`:
  - `-Werror` removed, because today's gcc refuses to build this older code with it;
  - `-O0` instead of `-O2`, so GDB can show every variable;
  - `CPUS := 1`, so every run behaves the same.
- Small programs, `kw*.c`, added to the xv6 disk.
- The GDB scripts in `kw/gdb/`.

xv6 is by Frans Kaashoek, Robert Morris and Russ Cox (MIT), under the MIT licence in [`LICENSE`](LICENSE); its own README is [`README.xv6`](README.xv6). The KernelWatch programs and scripts were written for the BACSE106 Operating Systems course.
