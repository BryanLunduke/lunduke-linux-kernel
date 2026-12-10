# 7.3.8-lcos36 build, for LCOS 1.1 (development)

Editor direction (2026-12-09): move the LCOS 1.1 kernel from Linux 7.3.7 (lcos35) to Linux 7.3.8 (lcos36). Same config as lcos35. Dev/test only: no ISO seeding, apt publish, tag or release from this build. The frozen LCOS 1.0.1 config (`configs/lunduke-7.2.15-lcos33.config`) is not touched.

**Upstream:** Linux 7.3.8 (kernel.org, released 2026-12-06; tag commit `5c986616994475d0e5f56f22dfddd2fadcd2c07b`). Tarball sha256
`92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec` (matches kernel.org `sha256sums.asc`).
No source patches. Kernel release `7.3.8-lunduke`. `CONFIG_LOCALVERSION="-lunduke"`.
No Forced Rust (`CONFIG_RUST` stays unset; the build script still runs `scripts/config --disable RUST`).

**Versioning:** `7.3.8-lcos36`. The lcos number is the repo's running config revision.

**Config:** `configs/lunduke-7.3.8-lcos36.config` = `configs/lunduke-7.3.7-lcos35.config` copied onto a 7.3.8 tree, `make olddefconfig`. Full delta: `docs/config-lcos35-to-lcos36.diff`.

## What olddefconfig changed

`listnewconfig` was empty: 7.3.8 adds no new Kconfig symbols that this config can see. No `=y` / `=m` option changed.

- Removed: `PHY_GOOGLE_USB` (was `n`). 7.3.8 makes it depend on `ARCH_GOOGLE` ("phy: PHY_GOOGLE_USB should depend on ARCH_GOOGLE"; the Tensor G5 USB PHY is ARM-only), so it is no longer visible on x86.
- Toolchain probe lines differ because this builder is now Debian trixie (lcos35 was built on Ubuntu): `CC_VERSION_TEXT` `gcc (Ubuntu 14.2.0-4ubuntu2~24.04.1) 14.2.0` → `gcc (Debian 14.2.0-19) 14.2.0` (`GCC_VERSION` stays `140200`), `AS_VERSION` / `LD_VERSION` 24200 → 24400 (binutils 2.42 → 2.44), `PAHOLE_VERSION` 125 → 130, `RUSTC_VERSION` 108300 → 108501, `RUSTC_LLVM_VERSION` 190101 → 190107. `CONFIG_RUST` stays unset; `DEBUG_INFO_NONE=y`.
- Added: `OPENSSL_SUPPORTS_ML_DSA=y`. This is a host OpenSSL probe (Debian OpenSSL 3.5.9 has ML-DSA; Ubuntu's 3.0 did not). It only gates the ML-DSA module-signing key choices, and `MODULE_SIG` is off in this config, so nothing else changes.

## 7.3.8 stable changelog highlights

742 commits (`ChangeLog-7.3.8`). kernel.org changelogs carry no CVE IDs; the kernel CNA usually assigns CVEs to fixes like these after release. Security-relevant fixes for x86 desktops and laptops:

- **KEYS:** userspace buffer overflow in `keyctl_pkey_e_d_s()`, asym key overflow in `keyctl_pkey_verify()`, crash on `big_key` read, key instantiation vs `keyctl_chown_key()` race, `kfree_sensitive()` for key data. Reachable by local users.
- **BPF:** `nospec` after calls and atomics that write the stack (Spectre v4), several CAP_PERFMON checks added (socket storage dumps, xlated insn dumps, pinned maps with special fields, insn_array values), limits on reading kernel variables, uprobe ctx writes restricted to ptrace-settable registers, XDP slice and arena mmap fixes, verifier fixes.
- **Bluetooth:** `read_index_list()` buffer overflow (MGMT), use-after-free in `mgmt_powering_down()`, advertising-instance UAFs in `hci_sync`, uninitialized EFS in L2CAP config parsing.
- **Filesystems:** ext4 out-of-bounds memmove in `ext4_xattr_set_entry`; btrfs zstd workspace UAF; fuse UAF in `fuse_direntplus_link()`; virtiofs UAF on device removal; xfs statfs underflow and extent-swap fixes.
- **SMB:** the client now fails SMB2 responses with a bad signature and no longer uses read data that failed signature verification, and stops a server from growing a write subrequest; ksmbd refuses reads on handles not opened for reading and fixes several ACL/sharing checks.
- **Memory management:** PTE table overruns in `UFFDIO_MOVE` and batched rmap paths, pagecache folio refcount limits (GUP, splice, mapping), memfd write-seal vs GUP pins, page-table destructor fix.
- **Networking:** receive header offset overflow during decapsulation, ipvs stack overflow from recursive expiration, tg3 heap overflow in the NVRAM write path, uninitialized bytes in IPv6 multicast, xsk checksum offset overflow, smsc75xx short-frame check, bridge skb leak.
- **GPU:** i915 VMAs freed after an RCU grace period (UAF), amdgpu waits for the TLB flush before freeing a BO, amdkfd CRIU bounds check, amdgpu VCE buffer size checks.

Hardware fixes that matter for LCOS: i915 Panther Lake Type-C/eDP and PSR fixes; nouveau GSP interrupt and BAR2 fixes; amdgpu gfxoff quirk for Lenovo Picasso, GC 11.0.2 clock gating; Realtek HDA quirks (HP Spectre x360 16, HP Envy x360 15, ASUS Zenbook S 13, Lenovo Legion 16IRX9H regression); xpad support for Hyperkin Xenon, Hori, 8BitDo M30 and GameSir G7 Pro; a new TrackPoint variant; dell-smm hwmon range checks; iwlwifi API version check; rtw89 6 GHz scan; a revert of an ath10k temperature-read change; x86 MCE and MSI affinity fixes.

## Build

Built with `scripts/build-lunduke-kernel.sh` (`bindeb-pkg`) from the kernel.org 7.3.8 tarball on the LCOS box (Debian trixie, Debian GCC 14.2.0-19, binutils 2.44, pahole 1.30). Build deps added on this builder: flex, bison, libelf-dev, libdw-dev, debhelper, rsync, cpio, dwarves.

`JOBS=5`, about 16 minutes (22:52–23:08 CT, 2026-12-09) on this 8-core / 15 GiB VM. No OOM. Build log ends `EXIT 0`.

**1194 modules** (lcos35: 1194). The module file list is identical to lcos35's. Modules are uncompressed, as before. `uname -r` is `7.3.8-lunduke`, `uname -v` starts `#lcos36`. `/boot/config-7.3.8-lunduke` in the image deb is byte-identical to `configs/lunduke-7.3.8-lcos36.config`.

| Deb | SHA256 |
|-----|--------|
| `linux-image-7.3.8-lunduke_7.3.8-lcos36_amd64.deb` | `1279c750d8da19e88498e832fd8e77db6ff4fb3b2db8c31005cd1264a69a8c2e` |
| `linux-headers-7.3.8-lunduke_7.3.8-lcos36_amd64.deb` | `19942165fa9600418f3fe6536847f9507efe7672d0cb1e9d99edf05065edbcb3` |
| `linux-libc-dev_7.3.8-lcos36_amd64.deb` | `c876bc084fb2ca452fdadb55ede6ace8b43ec66f84db7c8ba130b3defe655325` |
| `lunduke-linux-kernel_7.3.8-lcos36_all.deb` | `4f835e09e839532b80b48a1e782f56a86a7c06af2d577b119742543479c2d3cb` |

## Smoke test

QEMU q35, TCG only (no KVM), SeaBIOS, 1 GiB, `vmlinuz-7.3.8-lunduke` from the image deb with a busybox initramfs. Booted to the initramfs shell in about 2 seconds and printed `uname -r` = `7.3.8-lunduke`, `#lcos36 SMP PREEMPT_DYNAMIC`, then powered off cleanly.

Not done here: real hardware, LCOS install/upgrade, ISO. Seeding these debs into lcos-live is a follow-up.
