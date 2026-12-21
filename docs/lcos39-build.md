# 7.3.8-lcos39 config, for LCOS 1.1 (development)

Why (LCOS#218): zswap support requested for low-RAM systems, where the compressed swap cache works together with a swap file or partition (zram is a separate compressed swap device). Editor picked #218 as a low-hanging fix on 2026-12-21, with zswap opt-in (off by default). Dev/test only: no ISO seeding, apt publish, tag or release from this change. The frozen LCOS 1.0.1 config (`configs/lunduke-7.2.15-lcos33.config`) is not touched.

**Upstream:** Linux 7.3.8, the same tarball as lcos36/lcos37/lcos38 (sha256 `92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec`). No source patches. Kernel release `7.3.8-lunduke`, so package names are unchanged. No Forced Rust.

**Config:** `configs/lunduke-7.3.8-lcos39.config` = lcos38 config with `CONFIG_ZSWAP=y` (was not set) and `CONFIG_ZSWAP_DEFAULT_ON` left off, then `make olddefconfig` on 7.3.8. Full delta: `docs/config-lcos38-to-lcos39.diff`. Before the change, olddefconfig on the lcos38 config reproduced it except for `CONFIG_PAHOLE_VERSION` (130 -> 0, because pahole is not installed on the checking box); after it, olddefconfig changed nothing beyond the zswap lines and that same pahole probe line. The committed config keeps `CONFIG_PAHOLE_VERSION=130` as in lcos38. `listnewconfig` is empty.

Delta from lcos38:

```diff
-# CONFIG_ZSWAP is not set
-CONFIG_ZSMALLOC=m
+CONFIG_ZSWAP=y
+# CONFIG_ZSWAP_DEFAULT_ON is not set
+# CONFIG_ZSWAP_SHRINKER_DEFAULT_ON is not set
+# CONFIG_ZSWAP_COMPRESSOR_DEFAULT_DEFLATE is not set
+CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZO=y
+# CONFIG_ZSWAP_COMPRESSOR_DEFAULT_842 is not set
+# CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4 is not set
+# CONFIG_ZSWAP_COMPRESSOR_DEFAULT_LZ4HC is not set
+# CONFIG_ZSWAP_COMPRESSOR_DEFAULT_ZSTD is not set
+CONFIG_ZSWAP_COMPRESSOR_DEFAULT="lzo"
+CONFIG_ZSMALLOC=y
```

- `CONFIG_ZSWAP=y`: zswap is built in (it is a bool, so it cannot be a module) but disabled at boot because `CONFIG_ZSWAP_DEFAULT_ON` is not set. Turn it on with `zswap.enabled=1` on the kernel command line, or at runtime with `echo 1 > /sys/module/zswap/parameters/enabled`.
- The ZSWAP sub-options appear at their upstream defaults: shrinker off, default compressor LZO (`CRYPTO_LZO=y` was already set). Linux 7.3 has no zswap zpool choice any more; zsmalloc is the only pool backend.
- `CONFIG_ZSMALLOC` moves from m to y because built-in zswap selects it. `CONFIG_ZRAM=m` (zstd) is unchanged and uses the built-in zsmalloc, so one fewer module (`zsmalloc.ko`) is expected in the image deb.

## Build

Not built yet. No kernel debs were built for this PR; build results, module counts and SHA256s go here after the build.

Not tested: boot, zswap behaviour, real hardware, LCOS install/upgrade, ISO.

## virtio-vsock for Parallels Tools (LCOS#92)

Why (LCOS#92): Parallels Tools shared folders and clipboard fail with "Failed to connect to VSOCK". Parallels Desktop 26.1 and later uses the kernel's virtio-vsock transport, `vmw_vsock_virtio_transport.ko`, which is built by `CONFIG_VIRTIO_VSOCKETS`. It was not set in lcos37, lcos38 or lcos39, even though `CONFIG_VSOCKETS=m` and `CONFIG_VIRTIO_VSOCKETS_COMMON=m` were already enabled. Dev/test only, like the rest of lcos39.

Change: in `configs/lunduke-7.3.8-lcos39.config`,

```diff
-# CONFIG_VIRTIO_VSOCKETS is not set
+CONFIG_VIRTIO_VSOCKETS=m
```

Check: `make olddefconfig` on the upstream Linux 7.3.8 tree (tarball sha256 `92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec`) keeps `CONFIG_VIRTIO_VSOCKETS=m`. The only other difference from the committed config is `CONFIG_PAHOLE_VERSION` (130 -> 0, because pahole is not installed on the checking box), the same probe line seen for the zswap change. Comparing olddefconfig output before and after the edit shows only the `VIRTIO_VSOCKETS` line. `listnewconfig` is empty. `docs/config-lcos38-to-lcos39.diff` now includes this line. The version strings stay `7.3.8-lcos39`, because lcos39 is not built yet.

Not built yet. Not tested: the module loading, Parallels shared folders or clipboard, boot.
