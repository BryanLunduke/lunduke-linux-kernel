# 7.3.10-lcos40 build, for LCOS 1.1 (development)

Why: Linux 7.3 was declared LTS (projected EOL October 2028), so the editor approved moving LCOS 1.1 to upstream Linux 7.3.10 LTS (2026-12-22) while leaving LCOS 1.0.x (`configs/lunduke-7.2.15-lcos33.config`) untouched. The unbuilt `7.3.8-lcos39` config (`configs/lunduke-7.3.8-lcos39.config`) stays in place for history; `7.3.10-lcos40` carries forward all lcos39 additions (`CONFIG_ZSWAP=y` opt-in for LCOS#218 and `CONFIG_VIRTIO_VSOCKETS=m` for Parallels Tools LCOS#92) plus the editor's approved 7.3.10 hardware/VM/controller additions. Dev/test only: no ISO seeding, apt publish, tag, or release from this build.

**Upstream:** Linux 7.3.10 LTS (`linux-7.3.10.tar.xz`, 162,733,828 bytes, SHA256 `42d0e97a7573f377b98f372b69a71c4e7551c9694937917134f076d4961030a1`, matches kernel.org `sha256sums.asc`). No source patches. Kernel release `7.3.10-lunduke`, so package names change to `linux-image-7.3.10-lunduke` and `linux-headers-7.3.10-lunduke` (install beside `7.3.8-lunduke`). No Forced Rust.

**Config:** `configs/lunduke-7.3.10-lcos40.config` = `configs/lunduke-7.3.8-lcos39.config` + the 16 editor-approved options below, then `make LOCALVERSION= olddefconfig` on Linux 7.3.10. Full delta from lcos39: `docs/config-lcos39-to-lcos40.diff`. `listnewconfig` is empty, and `olddefconfig` changes nothing beyond the header version line and the 16 requested options (`CONFIG_PAHOLE_VERSION=130` preserved).

Additions on top of lcos39:
- **Controller rumble (force feedback)** (bools on existing HID modules; 0 new `.ko` files): `CONFIG_PLAYSTATION_FF=y`, `CONFIG_NINTENDO_FF=y`, `CONFIG_SONY_FF=y`, `CONFIG_STEAM_FF=y`, `CONFIG_THRUSTMASTER_FF=y`, `CONFIG_LOGIG940_FF=y`, `CONFIG_NVIDIA_SHIELD_FF=y`, `CONFIG_DRAGONRISE_FF=y`, `CONFIG_HOLTEK_FF=y`, `CONFIG_GREENASIA_FF=y`, `CONFIG_SMARTJOYPLUS_FF=y`, `CONFIG_ZEROPLUS_FF=y`.
- **Desktop/VM/Mac extras:**
  - `CONFIG_NTFS3_LZX_XPRESS=y` — read Windows `compact`-compressed NTFS files.
  - `CONFIG_SND_VIRTIO=m` — virtio sound (`virtio_snd.ko`) for QEMU/KVM/UTM guests.
  - `CONFIG_HFSPLUS_FS=m` — Mac HFS+ / Time Machine volumes (`hfsplus.ko`).
  - `CONFIG_HW_RANDOM_VIRTIO=m` — virtio hardware RNG (`virtio-rng.ko`) for VMs.

Carried forward from unbuilt lcos39 (first built here):
- `CONFIG_ZSWAP=y` with `CONFIG_ZSWAP_DEFAULT_ON` not set (opt-in via `zswap.enabled=1`, LCOS#218); `CONFIG_ZSMALLOC=y`.
- `CONFIG_VIRTIO_VSOCKETS=m` (`vmw_vsock_virtio_transport.ko`) for Parallels Tools shared folders and clipboard (LCOS#92).

## Build

`make LOCALVERSION= -j6 bindeb-pkg` with `KDEB_PKGVERSION=7.3.10-lcos40`, `DEBFULLNAME="Lunduke Journal"`, `DEBEMAIL=bryan@lunduke.com` on the LCOS box (Debian 13 trixie, Debian GCC 14.2.0-19, pahole 1.30). 19:54:45 to 20:10:29 CST on 2026-12-22 (15m 44s). Build log ends `EXIT 0`. `/boot/config-7.3.10-lunduke` inside the image deb is byte-identical to `configs/lunduke-7.3.10-lcos40.config`.

**1564 modules** (lcos38: 1561): +4 new `.ko` files (`vmw_vsock_virtio_transport.ko`, `virtio_snd.ko`, `hfsplus.ko`, `virtio-rng.ko`), -1 (`zsmalloc.ko`, built in as `CONFIG_ZSMALLOC=y` for zswap). Installed module tree size 176,884,704 bytes (~168.7 MiB / 174M); `vmlinuz-7.3.10-lunduke` 17,565,184 bytes (lcos38: 17,520,128).

Checked in the image deb: `net/vmw_vsock/vmw_vsock_virtio_transport.ko`, `sound/virtio/virtio_snd.ko`, `fs/hfsplus/hfsplus.ko`, and `drivers/char/hw_random/virtio-rng.ko` are present and listed in `modules.dep`, with vermagic `7.3.10-lunduke SMP preempt mod_unload`.

| Deb | Size (bytes) | SHA256 |
|-----|--------------|--------|
| `linux-image-7.3.10-lunduke_7.3.10-lcos40_amd64.deb` | 43,280,072 | `155dbeb7408560ea3a26ea0def0f8255c3d47e51eb6e43cd6960f1dea76546c1` |
| `linux-headers-7.3.10-lunduke_7.3.10-lcos40_amd64.deb` | 9,901,456 | `f7fa6e455e4e20279e0a79dcd6dc3c215ce825be34cd627c4f49fc4fbab38d10` |
| `linux-libc-dev_7.3.10-lcos40_amd64.deb` | 1,521,268 | `6898970e42ead9c1d3d6ccf2bfacb1708224f96cad5aca577c21d1ae1cbc6f09` |
| `lunduke-linux-kernel_7.3.10-lcos40_all.deb` | 8,004 | `8f9f1b07649767d70f20b46a6deefab2e6f4c93339f10ad8c6eaed0f83a61278` |

Not tested: boot, real hardware, Parallels Tools VSOCK, controller rumble, LCOS install/upgrade, ISO. Seeding into `lcos-live` and publishing to `lcos-beta` apt wait on editor approval.
