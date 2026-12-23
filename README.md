# Lunduke's Linux Kernel

Linux kernel packaging for [LCOS](https://lunduke.com) (Lunduke Computer Operating System).

**LCOS 0.7** ISOs ship **Lunduke's Linux Kernel** as the default (and only) kernel. Older LCOS releases used the Devuan-supplied kernel by default, with LLK available from the apt overlay.

## Install (on LCOS)

```bash
sudo apt update
sudo apt install lunduke-linux-kernel
```

On LCOS 0.7 this is already the default. On older releases, reboot and pick **7.3.10-lunduke** in GRUB (the Distro kernel stays installed).

Apt overlay: `https://lcos.lunduke.com/apt` (suite `excalibur`, component `main`).

## Current release

| Field | Value |
|-------|-------|
| Upstream | Linux **7.3.10** LTS ([kernel.org](https://www.kernel.org/)) |
| Flavor / LOCALVERSION | `-lunduke` |
| Package version | **7.3.10-lcos40** (LCOS 1.1, in development) |
| Metapackage | `lunduke-linux-kernel` |
| Image | `linux-image-7.3.10-lunduke` |
| Headers | `linux-headers-7.3.10-lunduke` |

LCOS 1.0.1 ships **7.2.15-lcos33** (`configs/lunduke-7.2.15-lcos33.config`); that config is frozen.

## What this repo contains

- `configs/lunduke-7.3.10-lcos40.config` — current Kconfig for LCOS 1.1 (in development): Linux 7.3.10 LTS, lcos39 carried forward (opt-in `CONFIG_ZSWAP=y` LCOS#218, `CONFIG_VIRTIO_VSOCKETS=m` LCOS#92) plus 12 controller rumble force-feedback flags (`PLAYSTATION_FF`, `NINTENDO_FF`, `SONY_FF`, `STEAM_FF`, `THRUSTMASTER_FF`, `LOGIG940_FF`, `NVIDIA_SHIELD_FF`, `DRAGONRISE_FF`, `HOLTEK_FF`, `GREENASIA_FF`, `SMARTJOYPLUS_FF`, `ZEROPLUS_FF`), `CONFIG_NTFS3_LZX_XPRESS=y`, `CONFIG_SND_VIRTIO=m`, `CONFIG_HFSPLUS_FS=m`, and `CONFIG_HW_RANDOM_VIRTIO=m`; see `docs/lcos40-build.md` and `docs/config-lcos39-to-lcos40.diff`
- `configs/lunduke-7.3.8-lcos39.config` — previous (unbuilt) Kconfig for LCOS 1.1 (in development): the lcos38 config plus `CONFIG_ZSWAP=y` (compressed cache for swap pages, LCOS#218), off by default (`ZSWAP_DEFAULT_ON` not set, opt in with `zswap.enabled=1`), with the upstream default compressor lzo and `CONFIG_ZSMALLOC` moved from m to y because built-in zswap selects it, plus `CONFIG_VIRTIO_VSOCKETS=m` (virtio transport for Virtual Sockets, module `vmw_vsock_virtio_transport`, for Parallels Tools shared folders and clipboard, LCOS#92); see `docs/lcos39-build.md` and `docs/config-lcos38-to-lcos39.diff`
- `configs/lunduke-7.3.8-lcos38.config` — previous Kconfig for LCOS 1.1 (in development): the lcos37 config plus a 391-line hardware enablement fragment (`docs/lcos38-candidates.config`): Cirrus CS42L43 pinctrl/SPI and CS35L56 I2C (Dell XPS 13 audio), SDCA class, Intel IPU7 and AMD ISP4 cameras, AMD XDNA NPU, laptop platform/HID/sensor drivers, EXTCON/PWM/GPIO keys, PCIe AER/DPC, i2c-dev, NTSYNC, USB-C, Wi-Fi and Ethernet drivers; see `docs/lcos38-build.md` and `docs/config-lcos37-to-lcos38.diff`
- `configs/lunduke-7.3.8-lcos37.config` — previous Kconfig for LCOS 1.1 (in development): the lcos36 config plus `CONFIG_CRYPTO_RMD160=m` (RIPEMD-160, so VeraCrypt/TrueCrypt containers open through tcplay and cryptsetup tcrypt) and nothing else; see `docs/lcos37-build.md` and `docs/config-lcos36-to-lcos37.diff`
- `configs/lunduke-7.3.8-lcos36.config` — previous Kconfig for LCOS 1.1 (in development): Linux 7.3.8 stable update, lcos35 carried forward with `make olddefconfig` and no option changes (only `PHY_GOOGLE_USB`, which was off, left the tree, plus toolchain probe lines); see `docs/lcos36-build.md` and `docs/config-lcos35-to-lcos36.diff`
- `configs/lunduke-7.3.7-lcos35.config` — previous Kconfig for LCOS 1.1 (in development): Linux 7.3.7, lcos34 carried forward with `make olddefconfig` (no functional Kconfig change in the point release), plus F2FS (LCOS#162), AMD SPI / CS35L41 serial-multi-instantiate, HID_UCLOGIC, the ChromeOS EC set, Senary Tech HDA, NVIDIA WMI EC backlight, Silead, and CAN (LCOS#204); see `docs/lcos35-build.md` and `docs/config-lcos34-to-lcos35.diff`
- `configs/lunduke-7.3.6-lcos34.config` — previous Kconfig for LCOS 1.1: Linux 7.3.6, lcos33 carried forward with `make olddefconfig`, every lcos30–lcos33 option kept, new 7.3 options at upstream defaults plus the editor's twelve 7.3 new-hardware picks; see `docs/lcos34-build.md` and `docs/config-lcos33-to-lcos34.diff`
- `configs/lunduke-7.2.15-lcos33.config` — frozen Kconfig shipped on LCOS 1.0.1: lcos32 + in-kernel WireGuard, IPv6 policy routing (MULTIPLE_TABLES + SUBTREES), OpenVPN Data Channel Offload, IPv4 IPsec ESP/AH, FQ and CAKE, Ralink rt2x00 including RT73USB (LCOS#194) plus RT2800/RT2500/RT2400 USB and PCI, ATH5K, Atheros L1C/L1E, VMware balloon, Corsair/Razer/Glorious/Plantronics HID, VLAN/macvlan/ipvlan, Samsung Galaxy Book, MSI WMI platform, and TUXEDO/Uniwill; see `docs/lcos33-build.md`
- `configs/lunduke-7.2.15-lcos32.config` — previous Kconfig for LCOS 1.0.1: lcos31 + ACPI Smart Battery System `ACPI_SBS=m` (sbs, sbshc) for LCOS#191 (MacBook Air 2014 battery); see `docs/lcos32-build.md`
- `configs/lunduke-7.2.15-lcos31.config` — previous Kconfig for LCOS 1.0.1: lcos30 + driver modules for LCOS#182 (HID_RMI, RMI4_I2C), #183 (IXGBE, IXGBEVF), #184 (tc qdiscs/classifiers/actions for libvirt), #187 (B44, IWLEGACY, IWL3945, IWL4965); see `docs/lcos31-build.md`
- `configs/lunduke-7.2.15-lcos30.config` — previous Kconfig for LCOS 1.0.1 (Linux 7.2.15, final 7.2.y; lcos28 + `SND_ENS1371=m` + Intel THC touchscreens `INTEL_THC_HID`/`INTEL_QUICKI2C`/`INTEL_QUICKSPI=m` + `HID_HAPTIC=y` + `ZRAM=m` with zstd; new `7.2.15-lunduke` kernel release installs beside 7.2.6; No Forced Rust; see `docs/lcos30-build.md`)
- `configs/lunduke-7.2.6-lcos29.config` — lcos28 + `SND_ENS1371=m` (PR #25); never built, folded into lcos30
- `configs/lunduke-7.2.6-lcos28.config` — frozen lcos28, shipped on LCOS 1.0.0 (lcos27 + Apple SPI keyboard/trackpad `CONFIG_KEYBOARD_APPLESPI=m` for the 12-inch MacBook8,1 and SPI MacBook/MacBook Pro models; same `7.2.6-lunduke` kernel release; No Forced Rust)
- `configs/lunduke-7.2.6-lcos27.config` — frozen lcos27 (lcos25 + ExpressCard/eSATA: `SATA_SIL24=m`, `SATA_MV=m`, `HOTPLUG_PCI_ACPI=y`, `USB_XHCI_PCI_RENESAS=m`; same `7.2.6-lunduke` kernel release; No Forced Rust)
- `configs/lunduke-7.2.6-lcos25.config` — frozen lcos25 (lcos24 + UDF `CONFIG_UDF_FS=m` LCOS#149, `CONFIG_LEDS_CLASS_FLASH=m` and `CONFIG_LEDS_BRIGHTNESS_HW_CHANGED=y` for tuxedo-drivers kernel#14; No Forced Rust)
- `configs/lunduke-7.2.6-lcos24.config` — frozen lcos24 (lcos23 + Ubuntu 26.10 HW gap: IPU3/IPU6 cameras, Logitech/gamepad, PMC thermal, AMD_HSMP/TAC5XX2, ACPI_ALS; No Forced Rust)
- `configs/lunduke-7.2.6-lcos23.config` — frozen lcos23 (lcos22 + Acer C720/Haswell Chromebook touchpads: `CONFIG_CHROMEOS_LAPTOP=m`, `CONFIG_MOUSE_CYAPA=m`, LCOS#141; No Forced Rust)
- `configs/lunduke-7.2.6-lcos22.config` — frozen lcos22 (lcos21 + Realtek USB Wi-Fi rtw89 8852CU/8852BU/8851BU/8922AU and rtw88 8814AE, all =m, LCOS#138; No Forced Rust)
- `configs/lunduke-7.2.6-lcos21.config` — frozen lcos21 (lcos20 + Intel VMD `CONFIG_VMD=m` for NVMe behind Dell "RAID On", PCIe native hotplug `CONFIG_HOTPLUG_PCI_PCIE=y`; No Forced Rust)
- `configs/lunduke-7.2.6-lcos20.config` — frozen lcos20 (lcos19 + exFAT `CONFIG_EXFAT_FS=m`, iocharset utf8, LCOS#131; No Forced Rust)
- `configs/lunduke-7.2.6-lcos19.config` — frozen lcos19 (AMD GPU audit, LCOS#115/#118)
- `configs/lunduke-7.2.6-lcos18.config` — frozen Kconfig (lcos17 + dm-crypt/LUKS LCOS#123, UHID LCOS#120, RMI4 F11/F3A LCOS#121; No Forced Rust)
- `configs/lunduke-7.2.6-lcos17.config` — frozen lcos17 (lcos16 + SMB2/SMB3 client `CONFIG_CIFS=m`, LCOS#111; No Forced Rust)
- `configs/lunduke-7.2.6-lcos16.config` — frozen lcos16 (LCOS 0.9 hardware gap pick-list; shipped on lcos-live-09-02/09-03 test ISOs)
- `configs/lunduke-7.2.6-lcos15.config` — frozen lcos15 (ASIX USB Ethernet, TUN, and KVM host)
- `configs/lunduke-7.2.6-lcos14.config` — frozen lcos14 (snd-intel8x0 and mt76x0e)
- `configs/lunduke-7.2.6-lcos13.config` — frozen lcos13 (laptop buses, SOF/ACP machines, USB Ethernet, hwmon/idle, in-tree Surface, vendor hotkeys)
- `configs/lunduke-7.2.6-lcos12.config` — frozen lcos12 (shipped on LCOS 0.8; container basics)
- `configs/lunduke-7.2.6-lcos11.config` — prior lcos11 (12 HW gaps)
- `configs/lunduke-7.2.6-lcos10.config` — prior lcos10 (VMMOUSE)
- `configs/lunduke-7.2.6-lcos7.config` — prior lcos7 (high-impact HW modules)
- `configs/lunduke-7.2.6-lcos5.config` — shipped 7.2.6-lcos5 (Distro-like netfilter; fixes iptables)
- `configs/lunduke-7.2.6-lcos4.config` — prior lcos4 Kconfig (incomplete netfilter)
- `packaging/lunduke-linux-kernel/` — Debian metapackage sources
- `scripts/build-lunduke-kernel.sh` — rebuild image/headers debs from an upstream tarball
- `scripts/build-metapackage.sh` — rebuild the metapackage deb
- `docs/` — graphics notes and config deltas

**Not** vendored here: the full upstream kernel source. Download from kernel.org (see build script).

## Build

```bash
# From a machine with kernel build deps (flex, bison, libelf-dev, libdw-dev, libssl-dev, bc, dwarves, deb-pkg tooling, …)
wget https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.8.tar.xz
tar -xf linux-7.3.8.tar.xz
./scripts/build-lunduke-kernel.sh
```

On a 16G RAM builder, keep `JOBS=3` (default) to avoid OOM.

## Design notes (lcos5)

- Rust-in-kernel left **off** (LCOS: no forced Rust)
- Netfilter/iptables: `NETFILTER_ADVANCED`, `NF_TABLES`, `IP_NF_FILTER`/`NAT`/`MANGLE`/`RAW`, and legacy xtables (Distro-like; fixes Doug Burks iptables bug)
- Desktop/VM DRM enabled: Intel i915/xe, AMDGPU (+ SI/CIK), Nouveau, vmwgfx, vboxvideo, QXL, bochs, simpledrm
- Proven in VirtualBox with **VMSVGA** (KernelTest4)

## Relation to LCOS releases

- **LCOS 0.7+:** default (and only) ISO kernel
- **LCOS 0.6 and earlier:** Distro/Devuan kernel on the ISO; LLK optional via apt overlay
- Config history: lcos4 (DRM) → lcos5 (netfilter/iptables) → lcos6 (uinput) → lcos7 (audio/Wi-Fi/BT/UVC/HID/2.5GbE) → lcos8 (RTL8187/RTL8187B, LCOS#81) → lcos9 (ISO-only: quieter boot, VMware SCSI, B43 SoftMAC) → lcos10 (VMMOUSE) → lcos11 (12 HW gaps: USB4/Type-C, Hyper-V, UAS, laptop WMI, Apple HID, virtio extras, TPM, BRCMSMAC, MWIFIEX) → lcos12 (user namespaces, veth, bridge, BPF, memcg, CFS bandwidth, blk throttle) → lcos13 (laptop buses, SOF/ACP machines, USB Ethernet, hwmon/idle, in-tree Surface, vendor hotkeys) → lcos14 (snd-intel8x0 for 8086:2415, LCOS#94; mt76x0e for 14c3:7630, LCOS#95) → lcos15 (ASIX AX88179/AX88178A, AX8817X, and CDC NCM, LCOS#100; TUN for rootless podman, LCOS#87; KVM Intel/AMD host, LCOS#103) → lcos16 (LCOS 0.9 hardware gap pick-list: USB net/WWAN/serial, AMD audio, Type-C, input, sensors, Wi-Fi/BT tail, Apple, NPU, VFIO, vhost-net) → lcos17 (SMB2/SMB3 client: CIFS=m, CIFS_XATTR=y, LCOS#111; SMB1 legacy and ksmbd off) → lcos18 (dm-crypt/LUKS LCOS#123, UHID LCOS#120, RMI4 F11/F3A LCOS#121)

## License

Linux kernel: GPL-2.0 (see upstream).  
Packaging/scripts in this repository: GPL-2.0.


## Build status

**7.2.6-lcos19** — lcos17 + LUKS disk encryption (`CONFIG_DM_CRYPT=m`, `CRYPTO_XTS=m`, `CRYPTO_ESSIV=m`, `CRYPTO_AES_NI_INTEL=m`, `CRYPTO_USER_API_SKCIPHER=m`, `CRYPTO_USER_API_HASH=m`; LCOS#123), `CONFIG_UHID=m` for Bluetooth LE mice/keyboards (LCOS#120), and `CONFIG_RMI4_F11=y` + `CONFIG_RMI4_F3A=y` for Synaptics RMI4 touchpads such as the ThinkPad X1 Carbon (LCOS#121). `DM_SNAPSHOT` stays off. `# CONFIG_RUST is not set`. `CONFIG_LOCALVERSION="-lunduke"`. lcos12 through lcos17 stay frozen. See `docs/NEXT-BUILD.md`, `docs/config-lcos17-to-lcos18.diff`, and `docs/lcos18-module-verify.txt`. ISO seeding and apt publish are separate editor greenlights.

**7.2.6-lcos17** — lcos16 + the SMB2/SMB3 network file system client (`CONFIG_CIFS=m`, `CONFIG_CIFS_XATTR=y`, LCOS#111) so NAS/Windows/Samba shares mount with `cifs-utils`. `CIFS_ALLOW_INSECURE_LEGACY` (SMB1/SMB2.0), `CIFS_POSIX` (depends on it), `CIFS_SMB_DIRECT`, and `SMB_SERVER` (ksmbd) stay off. `# CONFIG_RUST is not set`. `CONFIG_LOCALVERSION="-lunduke"`. lcos12 through lcos16 stay frozen. Debs built on the LCOS builder from this branch (not committed). See `docs/NEXT-BUILD.md`, `docs/config-lcos16-to-lcos17.diff`, and `docs/lcos17-module-verify.txt`. ISO seeding and apt publish are separate editor greenlights.
