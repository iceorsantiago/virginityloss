# Windows → Debian handoff

Written by Claude on the Windows side, for Claude on Debian. Snapshot: **2026-12-16, 23:31 (UTC-5)**.
Nothing on the Debian side was inspected or changed from Windows.

## Do this first on Debian

**Goal:** make the NVIDIA driver load with Secure Boot on, *before* the owner turns it on for EA FC 26.

Secure Boot is currently **off**, although the README assumes it is on. This matters because
`steps/30-nvidia.sh` skips the MOK key when Secure Boot is off, and `install.sh` still marks the step
as done. A plain re-run then skips it, and `--verify` only checks the key when Secure Boot is on.
Whether that happened on this install is **unknown**. Check:

```bash
mokutil --sb-state
dpkg -l shim-signed grub-efi-amd64-signed      # both should show "ii"
ls -l /var/lib/dkms/mok.pub
sudo mokutil --test-key /var/lib/dkms/mok.pub  # want: "already enrolled"
modinfo -F signer nvidia                       # want: the DKMS key, not empty
sudo dkms status
```

- **Key enrolled and module signed by it:** ready. Tell the owner Secure Boot can go on.
- **Key exists but isn't enrolled:** the owner runs `sudo mokutil --import /var/lib/dkms/mok.pub`
  (it asks for a one-time password), reboots, and picks **Enroll MOK → Continue → Yes**.
- **No key:** `sudo dkms generate_mok`, rebuild the NVIDIA module so it gets signed, confirm with
  `modinfo`, then enroll as above.
- **Signed boot packages missing:** fix that before anything else, or Debian may not boot.

Then the owner enables it in the BIOS: **F2 → Security → Secure Boot → Enabled**. Afterwards run
`./install.sh --verify`. If Debian gets a black screen, turning Secure Boot off again undoes it.

## Then: choose the OS on every boot

The owner wants the GRUB menu to show Debian and Windows on every boot. `steps/25-dualboot.sh` already
sets this up, and `system/grub/91-loq-dualboot.cfg` now always shows the menu and waits 10 seconds.
A plain `./install.sh` skips that step if it is already marked done, so apply it by hand from the repo:

```bash
sudo apt install --no-install-recommends os-prober
sudo install -Dm644 system/grub/91-loq-dualboot.cfg /etc/default/grub.d/91-loq-dualboot.cfg
sudo update-grub                               # want: "Found Windows Boot Manager"
sudo grep 'Windows Boot Manager' /boot/grub/grub.cfg
```

- The menu only appears if **debian** is first in the BIOS boot order: **F2 → Boot**. The current order
  was not checked from Windows.
- To pick an OS for one boot only: tap **F12** at power-on.

## Windows state

| Item | State |
|---|---|
| Windows | 11 Home 26H2, build 26300.9457 |
| Secure Boot / TPM | **Off** / present and ready |
| NVIDIA (Windows only) | Updated 591.66 → **621.47**; working. Unrelated to Debian's driver branch |
| Wi-Fi | **Updated 2026-12-17:** Realtek RTL8852BE got an IP but couldn't reach the Wi-Fi 7 router in Wi-Fi 6 mode. Fixed on Windows by turning Wi-Fi 6 off: 5 GHz is set to 802.11a/n/ac and 2.4 GHz to 802.11b/g/n. **Debian is not affected: the owner confirms its network works, so change nothing there.** See `wifi-fix-prompt.json` and `netlife-mensaje.md` |
| GameSir controller | Works over USB as an Xbox 360 controller (XInput); USB ID `3537:1040` |
| Xbox app, Gaming Services | Installed; services running |
| Safe Exam Browser | 3.10.3 installed; not tested with an exam |
| EA FC 26 | **Still downloading** to `D:\EA SPORTS FC 26`; never launched yet |
| Hibernation | Off, no `hiberfil.sys`, so Fast Startup can't run (its registry flag is still 1) |
| Clock in UTC | **Not set** (`RealTimeIsUniversal` is missing), so the time may be off between systems |
| Power | Balanced. Automatic sleep is off for the download; it was 5 min on AC, 3 min on battery |
| Removed | OneDrive app, Outlook, Copilot, temp files, NVIDIA installer |
| Git | 2.56.1 installed; this repo is at `C:\Users\<user>\virginityloss` |
| Restore point | "Before gaming and SEB setup", made before the driver and app installs |

`prepare-windows.ps1` was **not** run this session. Hibernation was turned off separately.

### Disks, as seen from Windows

| Where | Size | What |
|---|---|---|
| Internal, partition 1 | 1 GB | EFI |
| Internal, partition 2 | 350.3 GB | Unreadable from Windows; presumed Debian |
| Internal, partition 4 | 109.1 GB | `C:` Windows, 69 GB free |
| Internal, partition 5 | 0.9 GB | Windows recovery |
| Internal, partition 6 | 15.7 GB | Unreadable from Windows; presumed swap |
| External SSD | 475.7 GB | `D:` (label `ICE-SSD`), NTFS, 213 GB free |

- **Never format D:.** It holds `debian-backup-2026-12-16`, another backup, personal files and the games.
- D: wrote at about 38 MB/s while 0% idle, which is typical of USB 2.0. Not confirmed. On Debian,
  `lsusb -t` shows the real link speed (480M = USB 2.0); if so, try another port or cable.

## Still open

1. **Debian:** the Secure Boot check and the GRUB menu, both above.
2. **Windows:** let FC 26 finish. Don't reboot into Debian until it is done or paused.
3. **Windows:** restart, then run as admin `dism /Online /Cleanup-Image /StartComponentCleanup`.
   It failed with `0x800f0806` because updates were waiting for a restart.
4. **Windows:** set the clock to UTC with `windows/utc-time.reg` (as admin).
5. **Windows:** turn sleep back on: `powercfg /change standby-timeout-ac 5` and
   `powercfg /change standby-timeout-dc 3`.
6. **After Secure Boot is on:** launch FC 26. EA has a help page for enabling Secure Boot, and it is a
   commonly reported launch fix, but EA's FC 26 spec page doesn't list it. Not tested on this laptop.

Before writing to `C:` or `D:` from Debian, shut Windows down fully. Windows still has updates pending,
so leave `C:` alone until it has restarted. A Windows update can also put itself first in the boot
order; the fix is in the README's Troubleshooting section.
