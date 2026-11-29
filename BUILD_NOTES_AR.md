# ملاحظات بناء OrangeFox لجهاز Redmi 12 4G (`fire`)

هذه نسخة مرشحة مبنية على شجرة HyperOS 2.0.208.0.VMXMIXM وملفي الجهاز الأصليين. لم يُنفذ build ولم تُكتب أي صورة إلى الهاتف.

## بيانات الصور التي بُني عليها الإعداد

- `boot_b.img`: ‏128 MiB، header v3. استُخرجت منه نواة gzip إلى `prebuilt/kernel`؛ الملف نواة وليس صورة boot جاهزة للتفليش.
- `vendor_boot_b.img`: ‏64 MiB، header v4، صفحة 4096 بايت، ويحتوي fragment باسم `recovery` من النوع recovery.
- الـDTB في `prebuilt/dtb.img` مطابق بايتًا ببايت للـDTB داخل صورة الجهاز. نُسخت نسخة باسم `prebuilt/dtb/fire.dtb` لأن AOSP يبحث عن ملفات `*.dtb` في `BOARD_PREBUILT_DTBIMAGE_DIR`.
- الـplatform fragment الأصلي طوله 4 بايت وبدايته `02 21 4c 18`، وهي علامة LZ4. الشجرة تضبط `BOARD_RAMDISK_USE_LZ4 := true`، لكن workflow المختار يحذف هذا السطر أثناء تجهيز الشجرة. لذلك يجب أن تعيد قيمة LZ4 عبر مدخل `EXTRA_CMD` الموضح أدناه، ثم يُتحقق من fragment الناتج يدويًا.

## مدخلات workflow المقترحة

- `FOX_BRANCH`: `12.1`؛ سيستخدم workflow فرع `fox_12.1`.
- `DT_REPO_URL`: رابط مستودعك بعد رفع النسخة.
- `DT_BRANCH`: اسم الفرع الذي يحتوي هذه الملفات.
- `BUILD_TARGET`: `vendorbootimage` فقط؛ لا تستخدم `bootimage` بهذا الإعداد.
- `EXTRA_CMD`: `export BOARD_RAMDISK_USE_LZ4=true` لأن workflow يمسح هذا المتغير من `BoardConfig.mk`.
- ابدأ مع `USE_LATEST_MAGISK=false` و`UPLOAD_RESULTS=false` لتجنب إدخال Magisk أو نشر Release أثناء أول build.
- اترك إصلاحات MTK الاختيارية متوقفة ما لم يُظهر سجل البناء خطأً واضحًا متعلقًا بها.

## مجلد أدوات أداة البناء

- أُدرج workflow الكامل في `.github/workflows/OrangeFox-OFRP.yml`، ونُسخ `tools/ldcheck` و`tools/libneeds` إلى جذر الشجرة لتجميع مكونات البناء في مستودع واحد. الرابط المصدر: `https://github.com/akro7/MKVenomPro_recovery_builder`.
- ملف workflow مضبوط افتراضيًا على مستودع `akro7/android_device_xiaomi_fire_` والفرع `orangefox-fox12.1-vendorboot`، و`vendorbootimage`، مع Magisk ورفع Release معطلين، وإعادة تفعيل LZ4 عبر `EXTRA_CMD`.
- وجود الأدوات لا يشغّل LDCheck؛ خيار `LDCHECK` يبقى `false` افتراضيًا. ويمكن تفعيله لاحقًا من مدخلات workflow إذا لزم.

## فحوص مطلوبة على الناتج قبل التفكير بالاختبار

يجب تحليل `vendor_boot.img` الناتج بأداة تفهم header v4 وجدول fragments والتأكد من أن حجمه لا يتجاوز 64 MiB، وأن fragment اسمه `recovery` ونوعه recovery، وأن DTB مطابق لبصمة الملف الأصلي، وأن platform fragment موجود بالشكل المتوقع. فشل أي شرط يعني عدم استخدام الصورة.

الصورة الأصلية تحتوي AVB footer. أُوقف AVB signing في هذه النسخة كي لا يُنشأ footer بمفتاح توقيع غير معروف. الجهاز أُكد أنه unlocked، لكن ذلك وحده لا يثبت أن الصورة الناتجة ستُقلع. لا تكتبها إلى `vendor_boot_a` أو `vendor_boot_b` قبل فحص الصورة كاملة، والاحتفاظ بنسخ الاستعادة، ووضع خطة رجوع مناسبة.

## حدود هذه النسخة

هذه نسخة إعداد أولية للبناء فقط. لا تتضمن اختبارًا فعليًا لمخرجات OrangeFox، ولا تثبت عمل اللمس أو فك تشفير `/data` أو جميع خدمات MediaTek. كما أن `device.mk` الأصلي يحتوي إشارات إلى حزم boot-control يجب مراجعتها إذا ظهرت تحذيرات/أخطاء حزم مفقودة في سجل البناء. لا يُعد نجاح CI أو ظهور الملف دليلًا على قابلية التفليش.

## المراجع الفنية

- [AOSP: vendor boot partitions](https://source.android.com/docs/core/architecture/partitions/vendor-boot-partitions)
- [AOSP build: core/Makefile](https://github.com/aosp-mirror/platform_build/blob/master/core/Makefile)
- [AOSP build: core/board_config.mk](https://github.com/aosp-mirror/platform_build/blob/master/core/board_config.mk)
- [OrangeFox build guide](https://wiki.orangefox.tech/dev/building)
- [MKVenomPro OrangeFox workflow](https://github.com/akro7/MKVenomPro_recovery_builder/blob/main/.github/workflows/OrangeFox-OFRP.yml)
