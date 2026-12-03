# 7.3.7-lcos35 build, for LCOS 1.1 (development)

Editor direction: move the LCOS 1.1 kernel from Linux 7.3.6 (lcos34) to Linux 7.3.7 (lcos35). Same config as lcos34, plus the additions below. Dev/test only: no ISO seeding, apt publish, tag or release from this build. The frozen LCOS 1.0.1 config (`configs/lunduke-7.2.15-lcos33.config`) is not touched.

**Upstream:** Linux 7.3.7 (kernel.org, released 2026-11-30; tag commit `c75c928bb4af`). Tarball sha256
`c4cbb90c12f90d59e49320b9ab0b5e7b7de0c15dd56ede5bc0c81ba16b30e59d` (matches kernel.org `sha256sums.asc`).
No source patches. Kernel release `7.3.7-lunduke`. `CONFIG_LOCALVERSION="-lunduke"`.
No Forced Rust (`CONFIG_RUST` stays unset; the build script still runs `scripts/config --disable RUST`).

**Versioning:** `7.3.7-lcos35`. The lcos number is the repo's running config revision. It kept counting from lcos33 to lcos34 when 7.2.15 moved to 7.3.6, and it continues here.

**Config:** `configs/lunduke-7.3.7-lcos35.config` = `configs/lunduke-7.3.6-lcos34.config` copied onto a 7.3.7 tree, `make olddefconfig`, then the additions below, then `olddefconfig` again. Full delta: `docs/config-lcos34-to-lcos35.diff`.

## Why 7.3.7, and the four fixes

A hardware review found 7.3.6 regressions that 7.3.7 reverts. All four changes are in the 7.3.7 changelog. None was cherry-picked.

- Nouveau GM108/GP108 hang. `003b27b62bc4169b656d976f813013b83f1a527f` is in 7.3.7 as its own commit (Sasha Levin, 2026-11-21): `Revert "drm/nouveau/devinit/gf100-: try to avoid double-running vbios scripts"` (reverts `992f7f5f34f8`). That change hangs GM108/GP108 laptops (GeForce MX110–MX250) at boot. Debian #1155040.
- CS4208 quirk. `e391625fc71c6bd859eba48bc969010e62bc2dca` is in 7.3.7 (Takashi Iwai). It is the stable backport of upstream `d1a1f361e083`: `Revert "ALSA: hda/cs420x: Add CS4208 fixup for MacBookAir 7,2"`. The quirk matched unrelated machines.
- Legacy VGA text. Upstream `3b4c98b47ba7c3c57bcf54fb85f54a854622041c` is backported as `636fbdbd837cb444ea7324bba97b0d7c0e0018c6`, `x86/video: Preserve the default VGA fallback for legacy modes`.
- NVIDIA Fermi copy engine. Upstream `a2b7b707d75e605d31fb3d85a6b27f8bb2a01413` is backported as `bf9bfea87df7119ef5966d928645df42798dab83`, `drm/nouveau: Fix CE channel creation on pre-Kepler GPUs`.

## What olddefconfig changed before the additions

Symbol-state comparison lcos34 → 7.3.7 plain `olddefconfig`: 6 value changes, 1 symbol removed, 0 symbols added. `listnewconfig` was empty. No lcos34 feature option changed.

The six value changes are toolchain probes from this builder (Ubuntu GCC 14.2.0, binutils 2.42, pahole 1.25, rustc 1.83.0), not options:

- `CC_VERSION_TEXT` Debian `gcc (Debian 14.2.0-19) 14.2.0` → `gcc (Ubuntu 14.2.0-4ubuntu2~24.04.1) 14.2.0`. `GCC_VERSION` stays `140200`.
- `AS_VERSION` / `LD_VERSION` 24400 → 24200 (binutils 2.44 → 2.42).
- `PAHOLE_VERSION` 130 → 125. `DEBUG_INFO_NONE=y`, so BTF is off and pahole is not on the compile path.
- `RUSTC_VERSION` 108501 → 108300 and `RUSTC_LLVM_VERSION` 190107 → 190101. `CONFIG_RUST` stays unset.

Removed: `OPENSSL_SUPPORTS_ML_DSA` (was y). The symbol is gone from 7.3.7; this host OpenSSL probe no longer exists. No `CC_HAS_*` / `AS_HAS_*` / `LD_HAS_*` probe flipped.

Every lcos34 `=y` / `=m` option is still the same value after the additions, except the symbols this order turns on (all were `n`).

## Config additions and the value each one landed on

All `=m` unless noted. Bools cannot be `m`.

### F2FS (LCOS#162)

Cheap: xattr, POSIX ACL, security labels and compression are bools inside `f2fs.ko`. LZO, LZ4 and ZSTD were already built in. The only new compressor library is `LZ4HC_COMPRESS=m`.

| Symbol | Result |
|--------|--------|
| `F2FS_FS` | m |
| `F2FS_FS_XATTR` | y (default once F2FS is on) |
| `F2FS_FS_POSIX_ACL` | y (default; `FS_POSIX_ACL` was already y) |
| `F2FS_FS_SECURITY` | y |
| `F2FS_FS_COMPRESSION` | y |
| `F2FS_FS_LZO`, `F2FS_FS_LZORLE`, `F2FS_FS_LZ4`, `F2FS_FS_LZ4HC`, `F2FS_FS_ZSTD` | y (defaults under compression) |
| `F2FS_STAT_FS`, `F2FS_IOSTAT` | y (defaults; status only, no extra module) |
| `LZ4HC_COMPRESS` | m (selected) |
| `F2FS_CHECK_FS`, `F2FS_FAULT_INJECTION`, `F2FS_UNFAIR_RWSEM` | n (no default) |

### AMD SPI speaker amps (CS35L41)

`SPI` and `SPI_MASTER` were already y. `SND_HDA_SCODEC_CS35L41`, `_I2C` and `_SPI` were already m. The SPI codec only `imply`s serial-multi-instantiate, so that driver had to be turned on by hand. `SPI_AMD` depends on `SPI_MEM`, which is why it was absent from the lcos34 config.

| Symbol | Result |
|--------|--------|
| `SPI_MEM` | y |
| `SPI_AMD` | m |
| `SERIAL_MULTI_INSTANTIATE` | m (module `serial-multi-instantiate`) |
| `SND_HDA_SCODEC_CS35L41_SPI` | m (unchanged) |

`SPI_INTEL_PCI`, `SPI_INTEL_PLATFORM` and `SPI_ZYNQMP_GQSPI` become visible because they depend on `SPI_MEM`, and stay off.

### Tablets, codec, backlight

| Symbol | Result |
|--------|--------|
| `HID_UCLOGIC` | m (depends on `USB_HID`, already y) |
| `TOUCHSCREEN_SILEAD` | m (depends on `I2C`, already y) |
| `SND_HDA_CODEC_SENARYTECH` | m (`SND_HDA_GENERIC` was already m, `SND_HDA_GENERIC_LEDS` already y) |
| `NVIDIA_WMI_EC_BACKLIGHT` | m (`ACPI_VIDEO`, `ACPI_WMI`, `BACKLIGHT_CLASS_DEVICE` already y) |

`TOUCHSCREEN_DMI` stays n. It is a bool with no default, and it selects `EFI_EMBEDDED_FIRMWARE`. The Silead driver itself is m. Turn `TOUCHSCREEN_DMI` on later if a tablet's ACPI tables are missing the touchscreen data.

### ChromeOS EC (Framework and Chromebooks)

`CHROME_PLATFORMS` was already y. `CROS_EC` and `CROS_EC_PROTO` were already m. `CHROMEOS_LAPTOP` was already m (lcos23). `IIO`, `TYPEC`, `USB_ROLE_SWITCH`, `LEDS_CLASS`, `HWMON`, `DEBUG_FS`, `ACPI_BATTERY` and `MFD_CORE` were already on, so the new modules did not pull a subsystem in.

Two names in the order are not Kconfig symbols in 7.3:

- `CROS_CHARGE_CONTROL` does not exist. The driver is `CHARGER_CROS_CONTROL` (module `cros_charge-control`). It is m.
- `CROS_EC_HWMON` does not exist. The hwmon driver is `SENSORS_CROS_EC` (module `cros_ec_hwmon`). It is m.

`MFD_CROS_EC_DEV` was explicitly off. The sysfs, debugfs, chardev, sensor hub, USB-PD and Type-C pieces depend on it, so it is now m. Several of those default to `MFD_CROS_EC_DEV`, so `olddefconfig` turns them on with it.

| Symbol | Result |
|--------|--------|
| `CHROME_PLATFORMS` | y (unchanged) |
| `CROS_EC` | m (unchanged) |
| `CHROMEOS_LAPTOP` | m (unchanged) |
| `CHROMEOS_ACPI` | m |
| `CHROMEOS_TBMC` | m |
| `MFD_CROS_EC_DEV` | m |
| `CROS_EC_LPC` | m |
| `CROS_KBD_LED_BACKLIGHT` | m |
| `CROS_EC_SENSORHUB` | m |
| `CROS_EC_SYSFS` | m |
| `CROS_EC_DEBUGFS` | m |
| `CROS_EC_CHARDEV` | m |
| `SENSORS_CROS_EC` | m |
| `CROS_USBPD_NOTIFY` | m |
| `CROS_USBPD_LOGGER` | m |
| `CHARGER_CROS_USBPD` | m |
| `CHARGER_CROS_CONTROL` | m |
| `CROS_EC_TYPEC` | m |
| `CROS_EC_TYPEC_ALTMODES` | y (selected; `TYPEC_DP_ALTMODE` and `TYPEC_TBT_ALTMODE` were already m) |
| `CROS_TYPEC_SWITCH` | m |
| `CROS_EC_UCSI` | m (default of `MFD_CROS_EC_DEV`) |
| `CROS_EC_LIGHTBAR` | m (default of `MFD_CROS_EC_DEV`) |
| `CHARGER_CROS_PCHG` | m (default of `MFD_CROS_EC_DEV`) |
| `LEDS_CROS_EC` | m (default of `MFD_CROS_EC_DEV`; `LEDS_CLASS_MULTICOLOR` was already m, `LEDS_TRIGGERS` already y) |

Left off, on purpose: `CHROMEOS_PSTORE` (claims the legacy VGA window at `0xf00000`), `CROS_EC_I2C` / `SPI` / `UART` / `ISHTP` (Framework's bus is LPC, which is on), `CROS_EC_VBC` (depends on `OF`, which is off), `KEYBOARD_CROS_EC`, `GPIO_CROS_EC`, `RTC_DRV_CROS_EC`, `CROS_EC_WATCHDOG`, `CHROMEOS_PRIVACY_SCREEN`. The IIO front-ends (`IIO_CROS_EC_SENSORS_CORE` and accel/baro/light/lid/activity) have no default and stay n; `CROS_EC_SENSORHUB` itself is m.

### CAN (LCOS#204)

`CAN` was off, so the whole menu was hidden. `SPI` is y, so `CAN_MCP251X` is included. `CAN_NETLINK` and `CAN_CALC_BITTIMING` are bools inside `can-dev` (the hardware drivers require netlink). `CAN_GS_USB` selects `CAN_RX_OFFLOAD=y`. `NET_DEVLINK` and `SKB_EXTENSIONS` were already y, so Kvaser and the CAN core did not flip them. Other CAN drivers stay n.

| Symbol | Result |
|--------|--------|
| `CAN`, `CAN_RAW`, `CAN_BCM`, `CAN_GW`, `CAN_DEV` | m |
| `CAN_VCAN`, `CAN_SLCAN` | m |
| `CAN_GS_USB`, `CAN_PEAK_USB`, `CAN_KVASER_USB`, `CAN_8DEV_USB` | m |
| `CAN_MCP251X` | m |
| `CAN_NETLINK`, `CAN_CALC_BITTIMING`, `CAN_RX_OFFLOAD` | y |

## Config diff summary against lcos34

`docs/config-lcos34-to-lcos35.diff`.

- Header: `Linux/x86 7.3.6` → `Linux/x86 7.3.7`.
- Toolchain probes only, as listed above, plus removal of `OPENSSL_SUPPORTS_ML_DSA`.
- 13 existing symbols change value, all `n` → `m` or `n` → `y`: `CAN`, `CHROMEOS_ACPI`, `CHROMEOS_TBMC`, `CROS_EC_LPC`, `CROS_KBD_LED_BACKLIGHT`, `F2FS_FS`, `HID_UCLOGIC`, `MFD_CROS_EC_DEV`, `NVIDIA_WMI_EC_BACKLIGHT`, `SERIAL_MULTI_INSTANTIATE`, `SND_HDA_CODEC_SENARYTECH`, `SPI_MEM`, `TOUCHSCREEN_SILEAD`.
- 78 new symbols. The enabled ones are the F2FS bools, the CAN family (requested drivers m, the rest of the menu n), the ChromeOS EC children, `SENSORS_CROS_EC`, `SPI_AMD`, `LEDS_CROS_EC`, `LZ4HC_COMPRESS`. Newly visible drivers that were not requested (`SPI_INTEL_*`, `TOUCHSCREEN_DMI`, `IIO_CROS_EC_SENSORS_CORE`, `WILCO_EC`, the other CAN controllers) are n.
- No previously enabled lcos34 option was turned off or switched between y and m.

`listnewconfig` is empty after the second `olddefconfig`.

## Build

Built with `scripts/build-lunduke-kernel.sh` (`bindeb-pkg`) from the kernel.org 7.3.7 tarball. `JOBS=3`, about 25 minutes, on this 4-core / 15 GiB VM (Ubuntu GCC 14.2.0 invoked as `gcc`, binutils 2.42, pahole 1.25). The builder also needed `debhelper` (provides `debhelper-compat (= 12)`) and `kmod`, plus the usual `libdw-dev`. No OOM.

**1194 modules** (lcos34: 1153). Modules are uncompressed, as before. `uname` is `7.3.7-lunduke #lcos35`. `/boot/config-7.3.7-lunduke` in the image deb is byte-identical to `configs/lunduke-7.3.7-lcos35.config`.

| Deb | SHA256 |
|-----|--------|
| `linux-image-7.3.7-lunduke_7.3.7-lcos35_amd64.deb` | `6b0dadd483c57dc891d9a8f3a08e9cb06aef54d8ac15b35142a24b6f27f93c64` |
| `linux-headers-7.3.7-lunduke_7.3.7-lcos35_amd64.deb` | `056c626fc3ffc148ca73ba8f34ccecbc4c8c5e33b7af013ab84d2711b6e1d0b5` |
| `linux-libc-dev_7.3.7-lcos35_amd64.deb` | `d979994f4688a38af58a9ce9c43f59ed4a363c2d81ff168b55136674845269d5` |
| `lunduke-linux-kernel_7.3.7-lcos35_all.deb` | `4c72dd12a78735b3c5b1461eb03a2e490e39245d7f19332aa2c20600d28687c2` |

The image deb contains, among the new modules: `f2fs`, `spi-amd`, `serial-multi-instantiate`, `snd-hda-scodec-cs35l41-spi`, `hid-uclogic`, `silead`, `snd-hda-codec-senarytech`, `nvidia-wmi-ec-backlight`, `cros_ec_lpcs`, `cros_kbd_led_backlight`, `cros_ec_dev`, `cros_ec_sysfs`, `cros_ec_debugfs`, `cros_ec_chardev`, `cros-ec-sensorhub`, `cros_ec_hwmon`, `cros_usbpd_notify`, `cros_usbpd_logger`, `cros_usbpd-charger`, `cros_charge-control`, `cros-ec-typec`, `cros_typec_switch`, `cros_ec_ucsi`, `chromeos_acpi`, `chromeos_tbmc`, `can`, `can-raw`, `can-bcm`, `can-gw`, `can-dev`, `vcan`, `slcan`, `gs_usb`, `peak_usb`, `kvaser_usb`, `usb_8dev`, `mcp251x`.

Not done here: QEMU smoke boot, real hardware, LCOS install/upgrade, ISO. lcos-live (seeding these debs, and adding `f2fs-tools` to the package lists) is a follow-up.
