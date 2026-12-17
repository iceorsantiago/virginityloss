# loq-dots: notes for Claude

Dotfiles and installer for a dual-boot Lenovo LOQ 15ARP9 (83JC). Debian 13 is the main system;
Windows 11 is only for games and Safe Exam Browser. See `README.md` for the full setup.

- **State of the Windows side: read `windows/HANDOFF.md` first** when the task touches Windows,
  Secure Boot, NVIDIA, GRUB, the clock, or the external SSD. It is a dated snapshot: check it
  against the live system before acting on it.
- The RTX 4050 is the only GPU. If the NVIDIA module doesn't load, there is no desktop.
- This repo is public. Keep emails, keys, passwords and personal file names out of it.
- `install.sh`, `steps/` and `system/` are for Debian. Only `windows/` is for Windows.
