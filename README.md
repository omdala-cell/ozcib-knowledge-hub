# OZCIB Knowledge Hub (Mobile App)

ແອັບພລິເຄຊັນມືຖື **OZCIB Knowledge Hub** (ຄວາມຮູ້ວິຊາການ ດ້ານວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ) ເຊື່ອມຕໍ່ໂດຍກົງໄປຍັງ https://sites.google.com/view/ozcib-la/home ໃນໂທນສີແດງ-ຂາວ.

## ໂຄງສ້າງໄຟລ໌
- `pubspec.yaml` - ຕັ້ງຄ່າ Flutter dependencies
- `lib/main.dart` - ໂຄດຫຼັກຂອງແອັບ (Splash Screen, WebView, Navigation Bar)
- `.github/workflows/build-apk.yml` - ລະບົບ Build ໄຟລ໌ `.apk` ອັດຕະໂນມັດຜ່ານ GitHub Actions

## ວິທີດາວໂຫຼດໄຟລ໌ APK
1. ອັບໂຫຼດໄຟລ໌ທັງໝົດນີ້ຂຶ້ນ Repository ໃນ GitHub.
2. ເຂົ້າໄປທີ່ແຖບ **Actions** -> ເລືອກ **Build OZCIB Knowledge Hub APK**.
3. ເມື່ອ Build ສຳເລັດ (✅), ໃຫ້ເລື່ອນລົງລຸ່ມສຸດໃນສ່ວນ **Artifacts** ເພື່ອດາວໂຫຼດ `OZCIB-Knowledge-Hub-v1.0.0`.
