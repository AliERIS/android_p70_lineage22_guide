# Lenovo P70-A (`p70` / MT6752) — LineageOS 22.2 (Android 15 QPR2)

Lenovo P70-A (`p70` / `pisety` / MediaTek MT6752 64-bit) için **LineageOS 22.2 (Android 15 QPR2 / `BP1A.250505.005`)** kurulum, yama ve derleme rehberi.

> [!IMPORTANT]
> Bu port `lineage-22.2` (`lineage_p70-bp1a-userdebug`, `ro.adb.secure=1`) tabanlıdır. Linux `3.10.108` çekirdeği modern eBPF, `IFA_FLAGS` netlink ve AIDL HAL gereksinimlerini doğrudan sağlamadığı için ağ yığını (`Connectivity`, `DnsResolver`, `NetworkStack`, `netd`), RIL (`IRadio 1.0..1.3` & `UiccSlot`), `ccci`/`nvram` erken açılış sıralaması, `health@2.1-service` bağlayıcı iş parçacığı havuzu, Audio/Camera1, `Settings` ve grafik katmanına ait platform yamalarının [`patches/`](patches/) üzerinden uygulanması gerekir.

## Ekran Görüntüleri

<table>
  <tr>
    <td align="center"><img src="screenshots/01-home.png" width="180" alt="Ana Ekran"/><br/><sub><b>Ana Ekran</b></sub></td>
    <td align="center"><img src="screenshots/02-quick-settings.png" width="180" alt="Hızlı Ayarlar"/><br/><sub><b>Hızlı Ayarlar</b></sub></td>
    <td align="center"><img src="screenshots/03-settings.png" width="180" alt="Ayarlar"/><br/><sub><b>Ayarlar</b></sub></td>
    <td align="center"><img src="screenshots/04-about-phone.png" width="180" alt="Telefon Hakkında"/><br/><sub><b>Telefon Hakkında</b></sub></td>
    <td align="center"><img src="screenshots/05-android-version.png" width="180" alt="Android 15"/><br/><sub><b>Android 15 / LineageOS 22.2</b></sub></td>
  </tr>
</table>

## Hazır Derlenmiş Dosyalar (Releases)

Kendi derlemenizi almak istemiyorsanız [**Releases**](../../releases) sayfasından hazır derlenmiş dosyaları indirebilirsiniz (`v20261227`):

| Dosya | Açıklama |
|---|---|
| `lineage-22.2-20261227-UNOFFICIAL-p70.zip` | TWRP üzerinden kurulabilir LineageOS 22.2 ROM paketi (`804 MB`) |
| `boot.img` | Çekirdek ve ramdisk içeren `boot` imajı (`8.6 MB`) |
| `lineage-22.2-20261227-UNOFFICIAL-p70.zip.sha256sum` | SHA-256 doğrulama özeti |

### TWRP Üzerinden Kurulum

1. İndirdiğiniz ZIP dosyasının bütünlüğünü doğrulayın:
   ```bash
   sha256sum -c lineage-22.2-20261227-UNOFFICIAL-p70.zip.sha256sum
   ```
2. Cihazda TWRP açın ve temiz kurulum için **Wipe > Format Data** (veya Wipe: `Dalvik / ART Cache`, `Cache`, `System`, `Data`) yapın.
3. ZIP paketini cihaza atıp kurun veya ADB Sideload kullanın:
   ```bash
   adb sideload lineage-22.2-20261227-UNOFFICIAL-p70.zip
   ```
4. İsteğe bağlı olarak Android 15 uyumlu GApps paketini flaslayın, ardından **Reboot System** seçin (ilk açılış birkaç dakika sürebilir).

## Durum ve Özellikler

- **Temel Sistem:** Android 15 QPR2 (`BP1A.250505.005`) / LineageOS `22.2-20261227-UNOFFICIAL-p70` (`ro.adb.secure=1`)
- **Çekirdek:** Linux `3.10.108` (`P70_pie_defconfig`, `/system` imajı `2101821440` bayt `< 2048 MiB`)
- **Doğrulanan Bileşenler:**
  - Ekran & HWUI (Mali-T760 GPU, `720x1280` 320dpi, `FB_NO_YWRAP`, passthrough HWC2)
  - Wi-Fi (AIDL `wpa_supplicant`, Linux 3.10 için eBPF / `ADnsHelper_init` / `IFA_FLAGS` ve `NetworkStatsFactory` `-EOPNOTSUPP` uyumluluğu ile DHCP ve internet bağlantısı)
  - Bluetooth (`enabled: true`, `state: ON`, `Lenovo P70-A`)
  - Ses (`48000 Hz` çıkış ve kayıt akışları)
  - Kamera (ön/arka 2 kamera cihazı, `libshim_camera`, `libshim_sensor`)
  - Sensörler (6 donanım sensörü: ivmeölçer, manyetometre, yönelim, jiroskop, ışık, yakınlık + AOSP sanal sensörler) ve Konum (`gps provider enabled`)
  - Modem & RIL (`ccci_mdinit`/`ccci_fsd`/`gsm0710muxd`/`rild`, `md1:3/2/0 READY`, `/system/bin/md_ctrl` için `libshim_logwrap.so`, `IRadio 1.0..1.3` ve `UiccSlot` uyumluluğu, ana bant `MOLY.LR9.W1423.MD.LWTG.MP.V39.P10`)
  - Pil, USB/AC Şarj (`bq24296`), ZRAM (`512 MiB` swap), ADB RSA güvenli kimlik doğrulama ve MTP

## Depo Yapısı (`lineage-22.2`)

| Yol (`los22/` içinde) | GitHub Deposu | Dal |
|---|---|---|
| `device/lenovo/p70` | [`AliERIS/android_device_lenovo_p70`](https://github.com/AliERIS/android_device_lenovo_p70/tree/lineage-22.2) | `lineage-22.2` |
| `vendor/lenovo/p70` | [`AliERIS/proprietary_vendor_lenovo_p70`](https://github.com/AliERIS/proprietary_vendor_lenovo_p70/tree/lineage-22.2) | `lineage-22.2` |
| `hardware/lenovo/p70` | [`AliERIS/android_hardware_lenovo_p70`](https://github.com/AliERIS/android_hardware_lenovo_p70/tree/lineage-22.2) | `lineage-22.2` |
| `kernel/lenovo/p70` | [`AliERIS/android_kernel_lenovo_pisety`](https://github.com/AliERIS/android_kernel_lenovo_pisety/tree/lineage-22.2) | `lineage-22.2` |

## Kaynaktan Derleme

### 1. Derleme Konteyneri (Opsiyonel)

Modern dağıtımlarda LineageOS 22.2 araç zinciri gereksinimleri için [`Containerfile`](Containerfile) ve [`run-in-builder.sh`](run-in-builder.sh) kullanılabilir:

```bash
podman build -t los22-builder -f Containerfile .
```

### 2. LineageOS 22.2 Kaynağını ve P70 Depolarını Eşitleme

```bash
mkdir -p los22 && cd los22
repo init -u https://github.com/LineageOS/android.git -b lineage-22.2 --git-lfs
mkdir -p .repo/local_manifests
cp ../local_manifests/p70.xml .repo/local_manifests/
repo sync -c --no-clone-bundle --no-tags -j$(nproc)
cd ..
```

### 3. Platform Yamalarını Uygulama

[`patches/apply.sh`](patches/apply.sh) betiği [`patches/`](patches/) altındaki LineageOS platform yamalarını (32 adet) ve opsiyonel çekirdek yamasını (`kernel.patch`) sırayla uygular:

```bash
./patches/apply.sh los22
```

Yamaları geri almak için:

```bash
./patches/apply.sh los22 --reverse
```

### 4. ROM Derleme

Konteyner kabuğunda (`./run-in-builder.sh` içinde) veya doğrudan derleme ortamında:

```bash
cd los22
source build/envsetup.sh
breakfast p70
m bacon
```

Derleme çıktıları `los22/out/target/product/p70/` dizininde (`lineage-22.2-*-UNOFFICIAL-p70.zip` ve `boot.img`) oluşacaktır.

## Öne Çıkan Platform ve Uyumluluk Yamaları

- **Modem / RIL ve `ccci` Başlatma Sıralaması (`device/lenovo/p70`, `frameworks/opt/telephony`):** `nvram` dizini henüz hazırlanmadan `ccci_fsd`/`ccci_mdinit` servislerinin başlayıp çökmesini önlemek için `init.modem.rc` ve `init.mt6752.rc` üzerinde `service.nvram_init=Ready` tetiklemesi kullanıldı; `/system/bin/md_ctrl` için `libshim_logwrap.so` (`android_fork_execvp_ext`) eklendi. `frameworks/opt/telephony` içinde `IRadio 1.0..1.3` HIDL çağrı yolları, `IccSlotPortMapping` varsayılanı, `UiccSlot.getPrintableIccIds()` `null`-güvenli dönüşümü ve `RILUtils` `SignalStrength` dönüştürücülerinde boş `CellSignalStrength*` nesne koruması sağlandı.
- **Health HAL, Grafik ve `Settings` Düzeltmeleri (`hardware/interfaces`, `packages/apps/Settings`, `frameworks/native`, `kernel`):** `health@2.1-service` HwBinder iş parçacığı havuzu (`BinderHealth.cpp`/`Health.h`/`Health.cpp`) açılış kilitlenmesi önlendi; `NetworkProviderSettings.getDataEnabled()` için ayrılmış fragment `null` koruması eklendi; Mali-T760 HWComposer 2.1 passthrough geçişi sağlandı, `mali-r7p0_v2` MMU sayfa boşaltma (`requested_vpfn`) hatası ve `JOB_READ_FAULT` sonrası GPU kilitlenmesi (`kbase_prepare_to_reset_gpu_locked`) düzeltildi ve `power_policy always_on` `on boot` aşamasına alınarak `surfaceflinger` açılış sayfa hataları engellendi.
- **Medya Çözücüleri ve HAL Yükleme Düzeltmeleri (`hardware/libhardware`, `frameworks/av`, `device/lenovo/p70/seccomp`):** `media.swcodec` (`Codec2`) içinde `ro.treble.enabled=false` için `HAL_LIBRARY_PATH1` açılarak `gralloc.mt6752.so` yüklenmesi sağlandı; `ACodec` içinde `OMX.MTK.` bileşenleri için arabellek sayısı geri düşüşü (`origDef.nBufferCountActual`) eklendi; `mediacodec.policy` içine `sched_getaffinity`/`sched_setaffinity` izni eklenerek `OMX.MTK.VIDEO.DECODER.VP9` `libminijail` çökmesi giderildi.
- **Linux 3.10 eBPF & Netlink Uyumluluğu (`packages/modules/Connectivity`, `packages/modules/DnsResolver`, `packages/modules/NetworkStack`, `system/bpf`, `system/netd`, `hardware/lenovo/p70`):** eBPF/netlink desteklemeyen eski çekirdekte `system_server` (`NetworkStatsFactory` `-EOPNOTSUPP`) ve `netd`/`DnsResolver` (`ADnsHelper_init`) çökmeleri önlendi; `RTM_NEWADDR`/`RTM_DELADDR` mesajlarında eksik `IFA_FLAGS` özniteliği ve `SETSUSPENDMODE` Wi-Fi sürücü komutu tolere edildi.
- **Eski Kamera, Ses & İkili Uyumluluğu (`system/core`, `frameworks/av`, `bionic`, `system/sepolicy`):** `libshim_camera`, `libshim_sensor`, `system/core` (`strdup16to8`/`cutils`) ve `system/sepolicy` uyumlulukları korundu; `usb.vid 17EF` erken başlatma (`early-init`) ayarıyla USB/ADB tanıtımı kararlı hale getirildi.

## Credits

- **LineageOS Project** (Android 15 QPR2 / `lineage-22.2` platformu)
- **ccsysadmin** (`android_kernel_lenovo_pisety` çekirdek kaynağı)
- MediaTek `MT6752` ve Lenovo P70 / K3-Note (`aio_otfp`) açık kaynak topluluğu katkıcıları
