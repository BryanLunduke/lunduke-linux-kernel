# 7.3.8-lcos37 build, for LCOS 1.1 (development)

Why (LCOS#217): VeraCrypt and TrueCrypt containers that use the RIPEMD-160 hash fail to open through tcplay and cryptsetup tcrypt, because the kernel had no RIPEMD-160. Editor approved 2026-12-12. Dev/test only: no ISO seeding, apt publish, tag or release from this build. The frozen LCOS 1.0.1 config (`configs/lunduke-7.2.15-lcos33.config`) is not touched.

**Upstream:** Linux 7.3.8, the same tarball as lcos36 (sha256 `92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec`). No source patches. Kernel release `7.3.8-lunduke`, so package names are the same as lcos36. No Forced Rust.

**Config:** `configs/lunduke-7.3.8-lcos37.config` = lcos36 config with `CONFIG_CRYPTO_RMD160=m` (was not set), then `make olddefconfig` on 7.3.8. Full delta: `docs/config-lcos36-to-lcos37.diff`, one line. Before the change, olddefconfig on the lcos36 config reproduced it byte for byte. After it, `CRYPTO_RMD160=m` stuck (its only dependency is the selected CRYPTO_HASH) and olddefconfig changed nothing else. `listnewconfig` is empty.

## Build

`scripts/build-lunduke-kernel.sh` (`bindeb-pkg`) on the LCOS box (Debian trixie, Debian GCC 14.2.0-19, binutils 2.44, pahole 1.30), `JOBS=5`. 16:00 to 16:18 CT on 2026-12-12 (18 minutes, with another build running on the box). Build log ends `EXIT 0`. The kernel's .config printed "No change to .config" after olddefconfig, and `/boot/config-7.3.8-lunduke` in the image deb is byte-identical to the committed config.

**1195 modules** (lcos36: 1194). The only difference in the module file list is the new `lib/modules/7.3.8-lunduke/kernel/crypto/rmd160.ko`, which is in the image deb and in `modules.dep`.

| Deb | SHA256 |
|-----|--------|
| `linux-image-7.3.8-lunduke_7.3.8-lcos37_amd64.deb` | `049861ce899d49103e3eda074dae1e0d0fc4caf4e70b1d3b13d6fac85609fd2c` |
| `linux-headers-7.3.8-lunduke_7.3.8-lcos37_amd64.deb` | `79d1696dd52665ca81eacd314fa14157e92bba4ba4e4fb2a6fb0bb38f1fab7f1` |
| `linux-libc-dev_7.3.8-lcos37_amd64.deb` | `e6251aff89530be24ca05379b1a4d44a2240a36c25caceb3efc50eecc7db9cd9` |
| `lunduke-linux-kernel_7.3.8-lcos37_all.deb` | `e46470ff8ad995ea8c51b0bacfd8b9775e381d980fc402e888134d0181b97676` |

Not tested: boot, a VeraCrypt/TrueCrypt container, real hardware, LCOS install/upgrade, ISO. Seeding these debs into lcos-live is a follow-up after the editor approves the merge.
