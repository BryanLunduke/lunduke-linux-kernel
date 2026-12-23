# Next LLK build

| Item | Value |
|------|--------|
| Version | `7.3.10-lcos40` (LCOS 1.1, in development); metapackage `7.3.10-lcos40` |
| Upstream | Linux 7.3.10 LTS |
| Config | `configs/lunduke-7.3.10-lcos40.config` |
| Why | Move LCOS 1.1 to Linux 7.3.10 LTS (editor 2026-12-22), carrying forward unbuilt lcos39 (`CONFIG_ZSWAP=y` opt-in LCOS#218, `CONFIG_VIRTIO_VSOCKETS=m` LCOS#92) plus 12 controller rumble FF flags, `CONFIG_NTFS3_LZX_XPRESS=y`, `CONFIG_SND_VIRTIO=m`, `CONFIG_HFSPLUS_FS=m`, and `CONFIG_HW_RANDOM_VIRTIO=m` |
| Delta | `docs/config-lcos39-to-lcos40.diff` |
| Build notes | `docs/lcos40-build.md` |
| Base | lcos39 (`configs/lunduke-7.3.8-lcos39.config`, unbuilt, LCOS 1.1) |

**lcos40 on lcos39.** New kernel release `7.3.10-lunduke`, so package names change to `linux-image-7.3.10-lunduke` and `linux-headers-7.3.10-lunduke` (install beside `7.3.8-lunduke`). All 16 new options plus lcos39's `CONFIG_ZSWAP=y` (off by default) and `CONFIG_VIRTIO_VSOCKETS=m` stick cleanly after `make olddefconfig` on Linux 7.3.10. Built and verified (1564 modules, `EXIT 0`, `/boot/config-7.3.10-lunduke` byte-identical). No source patches. No Forced Rust. LCOS 1.0.x (`7.2.15-lcos33`) untouched.

## Previous: 7.3.8-lcos39 (unbuilt)

| Item | Value |
|------|--------|
| Version | `7.3.8-lcos39` (LCOS 1.1, in development); metapackage `7.3.8-lcos39` |
| Upstream | Linux 7.3.8 (same as lcos36/lcos37/lcos38) |
| Config | `configs/lunduke-7.3.8-lcos39.config` |
| Why | LCOS#218: zswap support requested for low-RAM systems, where it works together with a swap file or partition. LCOS#92: Parallels Tools shared folders and clipboard need the virtio-vsock transport (`CONFIG_VIRTIO_VSOCKETS=m`) |
| Delta | `docs/config-lcos38-to-lcos39.diff` |
| Build notes | `docs/lcos39-build.md` |
| Base | lcos38 (`configs/lunduke-7.3.8-lcos38.config`, LCOS 1.1) |

**lcos39 on lcos38.** Same kernel release `7.3.8-lunduke`, so package names are unchanged and version `7.3.8-lcos39` replaces `7.3.8-lcos38`. The requested changes are `CONFIG_ZSWAP=y` and `CONFIG_VIRTIO_VSOCKETS=m` (LCOS#92). `ZSWAP_DEFAULT_ON` stays off, so zswap is opt-in with `zswap.enabled=1`. `make olddefconfig` keeps it and adds the ZSWAP sub-options at their upstream defaults (`ZSWAP_SHRINKER_DEFAULT_ON` off, default compressor LZO) and moves `CONFIG_ZSMALLOC` from m to y, because built-in zswap selects it. `CONFIG_VIRTIO_VSOCKETS=m` adds the module `vmw_vsock_virtio_transport`; its dependencies (`VSOCKETS=m`, `VIRTIO=y`) and `VIRTIO_VSOCKETS_COMMON=m` were already set, so olddefconfig adds nothing else. No source patches. No Forced Rust.

## Previous: 7.3.8-lcos38

| Item | Value |
|------|--------|
| Version | `7.3.8-lcos38` (LCOS 1.1, in development); metapackage `7.3.8-lcos38.1` |
| Upstream | Linux 7.3.8 (same as lcos36/lcos37) |
| Config | `configs/lunduke-7.3.8-lcos38.config` |
| Why | Hardware enablement round (editor 2026-12-15): CS42L43 pinctrl/SPI for the XPS 13 plus the consumer-hardware gaps found against Ubuntu, Fedora and Debian |
| Delta | `docs/config-lcos37-to-lcos38.diff`; fragment `docs/lcos38-candidates.config` (391 lines) |
| Build notes | `docs/lcos38-build.md` |
| Base | lcos37 (`configs/lunduke-7.3.8-lcos37.config`, LCOS 1.1) |

**lcos38 on lcos37.** Same kernel release `7.3.8-lunduke`, so package names are unchanged and version `7.3.8-lcos38` replaces `7.3.8-lcos37`. All 391 fragment lines stick after `make olddefconfig`; 30 helper symbols follow as selects/defaults. No source patches. No Forced Rust.

## Previous: 7.3.8-lcos37

| Item | Value |
|------|--------|
| Version | `7.3.8-lcos37` (LCOS 1.1, in development) |
| Upstream | Linux 7.3.8 (same as lcos36) |
| Config | `configs/lunduke-7.3.8-lcos37.config` |
| Why | LCOS#217: VeraCrypt/TrueCrypt containers that use RIPEMD-160 fail through tcplay and cryptsetup tcrypt because the hash was not built |
| Delta | `docs/config-lcos36-to-lcos37.diff` (one line) |
| Build notes | `docs/lcos37-build.md` |
| Base | lcos36 (`configs/lunduke-7.3.8-lcos36.config`, LCOS 1.1) |

**lcos37 on lcos36.** Same kernel release `7.3.8-lunduke`, so package names are unchanged and version `7.3.8-lcos37` replaces `7.3.8-lcos36`. The only change is `CONFIG_CRYPTO_RMD160=m` (module `rmd160`); it sticks after `make olddefconfig`, which changes nothing else. No source patches. No Forced Rust.

## Previous: 7.3.8-lcos36

| Item | Value |
|------|--------|
| Version | `7.3.8-lcos36` (LCOS 1.1, in development) |
| Upstream | Linux 7.3.8 (7.3.y stable update, released 2026-12-06) |
| Config | `configs/lunduke-7.3.8-lcos36.config` |
| Why | Editor 2026-12-09: move LCOS 1.1 to the latest 7.3.y stable. 742 upstream fixes, including KEYS, Bluetooth, ext4, smb, BPF and mm memory-safety fixes. Same lcos35 options |
| Delta | `docs/config-lcos35-to-lcos36.diff` |
| Build notes | `docs/lcos36-build.md` |
| Base | lcos35 (`configs/lunduke-7.3.7-lcos35.config`, LCOS 1.1) |

**lcos36 on lcos35.** New kernel release `7.3.8-lunduke` (package names change, installs beside 7.3.7-lunduke). No source patches. No Forced Rust. `CONFIG_LOCALVERSION="-lunduke"`. Plain `olddefconfig` onto 7.3.8: `listnewconfig` empty, no `=y`/`=m` option changed, `PHY_GOOGLE_USB` (off) left the tree, and the toolchain probe lines moved to this Debian builder. SHA256s and the module count are in `docs/lcos36-build.md`.

## Previous: 7.3.7-lcos35

| Item | Value |
|------|--------|
| Version | `7.3.7-lcos35` (LCOS 1.1, in development) |
| Upstream | Linux 7.3.7 (7.3.6 regressions reverted; 7.3 expected to be the next LTS) |
| Config | `configs/lunduke-7.3.7-lcos35.config` |
| Why | Move LCOS 1.1 off 7.3.6. 7.3.7 reverts the nouveau GM108/GP108 vbios hang and the over-broad CS4208 quirk, and carries the VGA text and NVIDIA Fermi fixes. Same lcos34 config, plus the editor's additions below |
| Delta | `docs/config-lcos34-to-lcos35.diff` |
| Build notes | `docs/lcos35-build.md` |
| Base | lcos34 (`configs/lunduke-7.3.6-lcos34.config`, LCOS 1.1) |

**lcos35 on lcos34.** New kernel release `7.3.7-lunduke` (package names change, installs beside 7.3.6-lunduke). No source patches: the nouveau vbios revert, the CS4208 quirk revert, the legacy VGA text fix and the NVIDIA Fermi fix are already in the 7.3.7 tarball. No Forced Rust. `CONFIG_LOCALVERSION="-lunduke"`. Every lcos34 option is kept. Plain `olddefconfig` onto 7.3.7 changes no feature symbol (toolchain probe lines differ on this builder; `OPENSSL_SUPPORTS_ML_DSA` was removed upstream). Then the additions, and `olddefconfig` again:

- `F2FS_FS=m` with `F2FS_FS_XATTR`, `F2FS_FS_POSIX_ACL`, `F2FS_FS_SECURITY`, `F2FS_FS_COMPRESSION` (all y; LCOS#162). Compression algorithms LZO, LZ4, LZ4HC and ZSTD default y. `LZ4HC_COMPRESS=m` is the only new compressor; LZO, LZ4 and ZSTD were already built in.
- `SPI_MEM=y`, `SPI_AMD=m`, `SERIAL_MULTI_INSTANTIATE=m`. `SND_HDA_SCODEC_CS35L41_SPI` was already m.
- `HID_UCLOGIC=m`, `TOUCHSCREEN_SILEAD=m`, `SND_HDA_CODEC_SENARYTECH=m`, `NVIDIA_WMI_EC_BACKLIGHT=m`.
- ChromeOS EC: `CROS_EC_LPC`, `CROS_KBD_LED_BACKLIGHT`, `MFD_CROS_EC_DEV`, `CROS_EC_SYSFS`, `CROS_EC_DEBUGFS`, `CROS_EC_CHARDEV`, `CROS_EC_SENSORHUB`, `SENSORS_CROS_EC` (there is no `CROS_EC_HWMON` symbol; the module is `cros_ec_hwmon`), `CROS_USBPD_NOTIFY`, `CROS_USBPD_LOGGER`, `CHARGER_CROS_USBPD`, `CHARGER_CROS_CONTROL` (there is no `CROS_CHARGE_CONTROL` symbol; the module is `cros_charge-control`), `CROS_EC_TYPEC`, `CROS_TYPEC_SWITCH`, `CHROMEOS_ACPI`, `CHROMEOS_TBMC`, all m. `CHROME_PLATFORMS` was already y, `CROS_EC` and `CHROMEOS_LAPTOP` were already m. `olddefconfig` also turns on the `MFD_CROS_EC_DEV` defaults `CROS_EC_LIGHTBAR`, `CHARGER_CROS_PCHG`, `CROS_EC_UCSI` and `LEDS_CROS_EC` (m) and selects `CROS_EC_TYPEC_ALTMODES=y`. F2FS defaults `F2FS_STAT_FS` and `F2FS_IOSTAT` come on too.
- CAN (LCOS#204): `CAN`, `CAN_RAW`, `CAN_BCM`, `CAN_GW`, `CAN_DEV`, `CAN_VCAN`, `CAN_SLCAN`, `CAN_GS_USB`, `CAN_PEAK_USB`, `CAN_KVASER_USB`, `CAN_8DEV_USB`, `CAN_MCP251X` all m. SPI is already y, so MCP251X is included. `CAN_NETLINK` and `CAN_CALC_BITTIMING` are bools and are y.

lcos-live still has to seed these debs and add `f2fs-tools` to the package lists. That is a follow-up, not this tree. This VM's `bindeb-pkg` (`JOBS=3`, about 25 minutes) produced 1194 modules; `/boot/config` matches the committed config. SHA256s are in `docs/lcos35-build.md`.

## Previous: 7.3.6-lcos34

| Item | Value |
|------|--------|
| Version | `7.3.6-lcos34` (LCOS 1.1, in development) |
| Upstream | Linux 7.3.6 (latest 7.3.y at the time; 7.3 expected to be the next LTS) |
| Config | `configs/lunduke-7.3.6-lcos34.config` |
| Why | Move LCOS 1.1 to the 7.3 series (editor 2026-11-27). Config-only: lcos33 carried forward with `make olddefconfig`, plus the editor's 7.3 new-hardware picks |
| Delta | `docs/config-lcos33-to-lcos34.diff` |
| Build notes | `docs/lcos34-build.md` |
| Base | lcos33 (`configs/lunduke-7.2.15-lcos33.config`, LCOS 1.0.1) |

**lcos34 on lcos33.** New kernel release `7.3.6-lunduke` (package names change, installs beside 7.2.15-lunduke). No source patches. No Forced Rust. `CONFIG_LOCALVERSION="-lunduke"`. Every lcos30–lcos33 option is kept; new 7.3 options take upstream defaults (`DRM_AMD_DC_DCE=y` keeps legacy Radeon display), plus the editor's twelve 7.3 new-hardware picks (RTL8922DE Wi-Fi 7, AW88399 Legion speakers, SOF AMD ACP7X, AMD SFH tablet mode, Yoga Book 9 dock, AMD PMF util, MSI Claw, HyperX, SteelSeries, LeapRAID, NXP IW61x, Morse Micro HaLow). `PROC_SYSCTL` is folded into `SYSCTL` upstream. Box compile (2026-11-27): 1153 modules, QEMU q35 TCG SeaBIOS and OVMF boot `7.3.6-lunduke` `#lcos34`. 7.3 `bindeb-pkg` needs `libdw-dev` on the builder. SHA256s are in `docs/lcos34-build.md`. This lcos34 option set was carried into `configs/lunduke-7.3.7-lcos35.config`.

## Previous: 7.2.15-lcos33

| Item | Value |
|------|--------|
| Version | `7.2.15-lcos33` (LCOS 1.0.1) |
| Upstream | Linux 7.2.15 (same as lcos32; final 7.2.y) |
| Config | `configs/lunduke-7.2.15-lcos33.config` |
| Why | LCOS 1.0.1: in-kernel WireGuard, IPv6 policy routing, OpenVPN DCO, IPv4 IPsec ESP/AH, FQ and CAKE, Ralink rt2x00 (LCOS#194), ATH5K, Atheros L1C/L1E, VLAN/macvlan/ipvlan, VMware balloon, Corsair/Razer/Glorious/Plantronics HID, Samsung Galaxy Book, MSI WMI platform, TUXEDO/Uniwill |
| Delta | `docs/config-lcos32-to-lcos33.diff` |
| Build notes | `docs/lcos33-build.md` |
| Base | lcos32 (`configs/lunduke-7.2.15-lcos32.config`, `ACPI_SBS=m`, LCOS#191) |

**lcos33 on lcos32.** Same kernel release `7.2.15-lunduke`. No source patches. No Forced Rust. `CONFIG_LOCALVERSION="-lunduke"`. Box compile (2026-11-06): 1133 modules (lcos32: 1090), QEMU q35 TCG SeaBIOS and OVMF boot `7.2.15-lunduke` `#lcos33`. SHA256s are in `docs/lcos33-build.md`.

Turned on, plus the dependencies, `select`s, and `default y` options `olddefconfig` on 7.2.15 enables:

- `WIREGUARD=m` (selects `NET_UDP_TUNNEL=m`, `CRYPTO_LIB_CURVE25519=m` with the x86_64 arch and generic code, `CRYPTO_LIB_CHACHA20POLY1305=m` and lib ChaCha/Poly1305).
- `IPV6_MULTIPLE_TABLES=y` and `IPV6_SUBTREES=y` (`FIB_RULES` was already y).
- `OVPN=m` (selects `STREAM_PARSER=y` and `CRYPTO_CHACHA20POLY1305=m`, which selects `CRYPTO_CHACHA20=m`).
- `INET_ESP=m` and `INET_AH=m`. IPv6 IPsec is already on, so `XFRM_ESP`/`XFRM_AH` were already y. ESP offload and ESP-in-TCP stay off.
- `NET_SCH_FQ=m`, `NET_SCH_CAKE=m`.
- `VLAN_8021Q=m` with `VLAN_8021Q_GVRP=y` and `VLAN_8021Q_MVRP=y` (the Ubuntu/Fedora companions; they select `GARP=m` and `MRP=m`). `MACVLAN=m`, `IPVLAN=m` (`IPVLAN_L3S=y` selects `NET_L3_MASTER_DEV=y`; `NET_VRF` stays off).
- rt2x00: `RT73USB`, `RT2800USB`, `RT2800PCI`, `RT2500USB`, `RT2500PCI`, `RT2400PCI` =m, plus the rt2x00/rt2800 library modules, `RT2X00_LIB_LEDS=y`, and the RT2800 chipset bools that default y. `RT61PCI` and the RT2800USB chipsets without `default y` stay off.
- `ATH5K=m` (selects `ATH5K_PCI=y`). `ATL1C=m`, `ATL1E=m`.
- `HID_CORSAIR`, `HID_RAZER`, `HID_GLORIOUS`, `HID_PLANTRONICS` =m. No force-feedback or LED sub-options on these drivers.
- `VMWARE_BALLOON=m`. `SAMSUNG_GALAXYBOOK=m`, `MSI_WMI_PLATFORM=m`, `X86_PLATFORM_DRIVERS_UNIWILL=y`, `UNIWILL_LAPTOP=m`.

Left off: `MAC80211_MESH`, `ZSWAP` / `ZSWAP_DEFAULT_ON`, `PPP`, `PPPOE`, `IPW2100`, `IPW2200`. No resolvconf or other userspace packaging.

This lcos33 option set was carried into `configs/lunduke-7.3.6-lcos34.config` for LCOS 1.1.

## Previous: 7.2.15-lcos32

| Item | Value |
|------|--------|
| Version | `7.2.15-lcos32` |
| Config | `configs/lunduke-7.2.15-lcos32.config` |
| Why | ACPI Smart Battery System (`sbs`, `sbshc`) for the 2014 MacBook Air battery, LCOS#191 |
| Delta | `docs/config-lcos31-to-lcos32.diff` |
| Build notes | `docs/lcos32-build.md` |
| Base | lcos31 |

**lcos32 on lcos31.** `CONFIG_ACPI_SBS=m` only. `ACPI_EC` and `POWER_SUPPLY` were already y, so olddefconfig changed nothing else. Same `7.2.15-lunduke` kernel release. Add `ACPI_SBS=m` to the 7.3/7.4 configs for LCOS 1.1 along with the lcos33 set.
