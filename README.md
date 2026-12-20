# Nearbo Recovery（TWRP）· BALMUDA Phone A101BM 源码

近连OS（Nearbo OS）在 BALMUDA Phone（A101BM / X01A）上自带的恢复模式「Nearbo Recovery」，基于 TWRP 3.7.1（twrp-14.1）。
这里放的是它的全部改动，按 GPL-3.0 公开。

**对应的发布文件：** `twrp-A101BM-nearbo-20261119-1355.img`
sha256 `0ce31c2822a0bfd15e9d366911bfcd518050cc2ca8cd6b5f8ad040631645055a`
（随近连OS 24.0-20261217、20261218、20261219 一起发布，系统包里的 `recovery-twrp.img` 就是它）。

## 内容

| 路径 | 是什么 | 基于 |
|---|---|---|
| `patches/bootable_recovery/` | TWRP 主程序的改动：Nearbo 主题（标志、开机画面、54 帧安装动画、简繁中文）、OTA 安装、解密、备份等 | TeamWin `android_bootable_recovery` android-14.1 @ `426b747` |
| `patches/system_vold/` | 解密（vold）的改动 | TeamWin `android_system_vold` android-14.1 @ `8e2fb25` |
| `patches/device_balmuda_A101BM/` | 设备树的改动：移植到 twrp-14.1、Android 17 下开机并解密 /data | [glebn2/twrp_device_balmuda_A101BM](https://github.com/glebn2/twrp_device_balmuda_A101BM) @ `148d181` |
| `manifest/` | 编译用的 repo 清单（原样取自 minimal-manifest-twrp twrp-14.1 @ `cb31dde`）和设备树的本地清单 | |

同一棵 TWRP 源码树也用来编 Xperia XZ1 Compact（lilac）和 XZ2 Compact（xz2c）的 Nearbo Recovery，所以补丁里也带着这两台的改动。

其他 650 多个项目都是原版，没有改。设备树里的原厂内核、dtb 和闭源驱动库来自 glebn2 的仓库，这里不重复存放。
那个原厂内核（4.19.157-perf，2023-09）是京瓷的版本，它的源码请向京瓷获取或看京瓷公开的源码。

## 编译

```bash
mkdir twrp && cd twrp
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-14.1
mkdir -p .repo/local_manifests
cp /path/to/this/repo/manifest/local_manifests/nearbo-a101bm.xml .repo/local_manifests/
repo sync -j8
git -C bootable/recovery checkout 426b747737e7ce9e9e17da5b4d2ba883f296aec7
git -C system/vold checkout 8e2fb25
/path/to/this/repo/apply.sh
export ALLOW_MISSING_DEPENDENCIES=true
source build/envsetup.sh
lunch twrp_A101BM-ap2a-eng
mka recoveryimage
```

不要再运行设备树里的 `patches/apply.sh`（glebn2 原来那份）：需要的改动已经包含在这里的补丁里。

## 许可

- TWRP（bootable/recovery）：GPL-3.0
- vold、设备树：Apache-2.0
- 主题图片和文字：随 TWRP 主题一起按 GPL-3.0 提供

---

# Nearbo Recovery (TWRP) for BALMUDA Phone A101BM: source

Nearbo Recovery is the recovery that ships with Nearbo OS on the BALMUDA Phone (A101BM / X01A). It is based on TWRP 3.7.1 (twrp-14.1).
This repository holds all of its changes, published under GPL-3.0.

**Matching binary:** `twrp-A101BM-nearbo-20261119-1355.img`, sha256
`0ce31c2822a0bfd15e9d366911bfcd518050cc2ca8cd6b5f8ad040631645055a`. It is shipped as `recovery-twrp.img` with Nearbo OS 24.0-20261217, 20261218 and 20261219.

- `patches/bootable_recovery/`: TWRP changes on top of TeamWin android-14.1 @ 426b747. They cover the Nearbo theme (logo, splash, 54-frame install animation, zh_CN/zh_TW), OTA install, decryption and backup.
- `patches/system_vold/`: vold changes on top of TeamWin android-14.1 @ 8e2fb25.
- `patches/device_balmuda_A101BM/`: device tree changes on top of glebn2/twrp_device_balmuda_A101BM @ 148d181. They port it to twrp-14.1, and add booting and /data decryption on Android 17.
- `manifest/`: the repo manifests, unchanged from minimal-manifest-twrp twrp-14.1 @ cb31dde, plus a local manifest for the device tree.

The same source tree also builds Nearbo Recovery for the Xperia XZ1 Compact (lilac) and XZ2 Compact (xz2c), so the patches include their changes as well. Every other project is unmodified upstream.

The stock kernel, dtb and proprietary libraries come from glebn2's device tree and are not duplicated here. The stock kernel is Kyocera's 4.19.157-perf from 2023-09; its source is available from Kyocera.

Build steps are in the Chinese section above. Do not also run glebn2's `patches/apply.sh`: those changes are already in these patches.

Licenses: TWRP is GPL-3.0. vold and the device tree are Apache-2.0.
