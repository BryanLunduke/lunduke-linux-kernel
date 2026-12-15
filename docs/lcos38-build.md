# 7.3.8-lcos38 build, for LCOS 1.1 (development)

Why: hardware enablement round, editor approved 2026-12-15 ("Recommended set as-is"). It starts from the editor's ask to turn on `CONFIG_PINCTRL_CS42L43=m` and `CONFIG_SPI_CS42L43=m` for the Dell XPS 13 DX13260 (CS42L43 codec on SoundWire; its two CS35L56 woofer amps sit on the CS42L43 SPI bridge, so without the SPI controller no sound card registers). A config audit against Ubuntu 7.3, Fedora 7.3.9 and Debian 7.3.9 then picked the consumer-hardware gaps worth shipping, so all of it lands in one build. Dev/test only: no ISO seeding, apt publish, tag or release from this build. The frozen LCOS 1.0.1 config (`configs/lunduke-7.2.15-lcos33.config`) is not touched.

**Upstream:** Linux 7.3.8, the same tarball as lcos36/lcos37 (sha256 `92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec`). No source patches. Kernel release `7.3.8-lunduke`, so package names are unchanged. No Forced Rust.

**Config:** `configs/lunduke-7.3.8-lcos38.config` = lcos37 config + `docs/lcos38-candidates.config` (391 lines) applied with `scripts/kconfig/merge_config.sh -m`, then `make olddefconfig` on 7.3.8. All 391 fragment lines survive olddefconfig unchanged; no lcos37 y/m option is lost; 30 helper symbols change as selects/defaults (listed below). Full delta: `docs/config-lcos37-to-lcos38.diff`. The build script's own steps (set LOCALVERSION, disable RUST, olddefconfig) reproduce the committed config byte for byte, and `listnewconfig` is empty.

Highlights:
- Audio: PINCTRL_CS42L43, SPI_CS42L43, SND_SOC_CS35L56_I2C, SND_SOC_SDCA_CLASS(+_FUNCTION), MFD_CS42L43_I2C, AMD SoundWire/ACP7x, Realtek SDCA codecs, HDA patch loader/reconfig/beep, MIDI 2.0, USB audio interfaces.
- Subsystems that were off in lcos37 but on in all three distros: EXTCON, PWM, KEYBOARD_GPIO, LEDS_GPIO, PMIC_OPREGION, MEDIA_PLATFORM_SUPPORT, PCIEAER/PCIE_DPC, EFI_EMBEDDED_FIRMWARE, TOUCHSCREEN_DMI, I2C_CHARDEV.
- Cameras: Intel IPU7 (staging), LJCA/USBIO bridges, AMD ISP4 capture.
- GPU/NPU: AMD XDNA NPU, i915 PXP, MEI GSC proxy and late binding, Touch Bar DRM, UDL.
- Laptop platform: Lenovo WMI set, TUXEDO, Huawei/Redmi WMI, Surface extras, ChromeOS EC family, handhelds (OneXPlayer, Ayaneo, GPD), x86 Android tablets, NTSYNC.
- Power/thermal: DPTF, powerclamp, ITMT, AMD 3D V-Cache, AMD HFI/WBRF, enthusiast hwmon sensors.
- Input: about 70 hid-* vendor quirk drivers, HID sensor hub sensors, ST IIO sensors, touchscreens, LED triggers.
- Wi-Fi/BT/NIC, storage, USB-C: RTL8188EE, RTL8XXXU_UNTESTED, BT_MSFTEXT, USB Ethernet dongles, TYPEC_MUX_INTEL_PMC, DWC3 (host only), BLK_SED_OPAL, card readers; Bay/Cherry Trail tablet PMIC and charger set.

Left out on purpose: the retro/legacy set (PATA, old SATA, FireWire, PCI sound cards, GMA500, gspca), ZONE_DEVICE and the SVM options, HID_BPF, DVB, NFC, UFS, server options, and the non-hardware block (PSI, ZSWAP, PPP...).

Collateral helpers set by olddefconfig: ADC_BATTERY_HELPER, GPIO_SWNODE_UNDEFINED, I2C_SLAVE, IDLE_INJECT, IIO_ST_*_SPI and IIO_ST_SENSORS_*, INPUT_MATRIXKMAP, INPUT_MOUSEDEV_SCREEN_X/Y, INTEL_ATOMISP2_PDX86, INTEL_WMI, MEDIA_PLATFORM_DRIVERS, MFD_AXP20X, MFD_CORE, OPTEE_STATIC_PROTMEM_POOL, RAS, REALTEK_AUTOPM, REGMAP_I2C, SND_HDA_INPUT_BEEP_MODE, SND_SEQ_UMP_CLIENT, TEE_DMABUF_HEAPS, THERMAL_GOV_BANG_BANG, USB_DWC3_HAPS, USB_XHCI_PLATFORM.

Firmware note: the Ryzen AI NPU revision 17f0_20 needs `amdnpu/17f0_20/npu.sbin`, which is not on the LCOS 1.1 ISO yet (1502_00 and 17f0_10 are). IPU7 and IPU7.5 firmware, CS42L43/CS35L56 firmware and AMD ISP4 firmware are on the ISO.

## Build

(results added after the build)
