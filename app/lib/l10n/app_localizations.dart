class AppLocale {
  AppLocale._();

  static const supported = <String, String>{
    'fa': 'فارسی', 'en': 'English', 'ar': 'العربية', 'tr': 'Türkçe',
    'az': 'Azərbaycan', 'ur': 'اردو', 'hi': 'हिन्दी', 'bn': 'বাংলা',
    'zh': '中文', 'ja': '日本語', 'ko': '한국어', 'id': 'Bahasa Indonesia',
    'ms': 'Bahasa Melayu', 'th': 'ไทย', 'vi': 'Tiếng Việt', 'tl': 'Filipino',
    'ru': 'Русский', 'uk': 'Українська', 'de': 'Deutsch', 'fr': 'Français',
    'es': 'Español', 'pt': 'Português', 'it': 'Italiano', 'nl': 'Nederlands',
    'pl': 'Polski', 'sv': 'Svenska', 'no': 'Norsk', 'da': 'Dansk',
    'fi': 'Suomi', 'el': 'Ελληνικά', 'he': 'עברית', 'fa-AF': 'دری',
    'sw': 'Kiswahili', 'ro': 'Română', 'cs': 'Čeština', 'hu': 'Magyar', 'sr': 'Српски',
  };

  static bool isPersian(String code) => code == 'fa' || code == 'fa-AF';
  static bool isRtl(String code) => const {'fa', 'fa-AF', 'ar', 'ur', 'he'}.contains(code);

  static String text(String code, String key) {
    final table = _tables[code] ?? _tables[code.split('-').first] ?? _tables['en']!;
    return table[key] ?? _tables['en']![key] ?? key;
  }

  static const _en = <String, String>{
    'settings': 'Settings', 'account': 'Account', 'join': 'Join', 'joinDesc': 'Account creation and management coming soon',
    'network': 'Network', 'perApp': 'Per-app VPN', 'perAppDesc': 'Choose which phone apps use the VPN',
    'appearance': 'Appearance', 'lightTheme': 'Light theme', 'lightThemeDesc': 'Turn off to use the dark theme',
    'application': 'Application', 'language': 'Language', 'soon': 'Soon', 'close': 'Close',
    'contact': 'Contact us', 'contactDesc': 'An official contact channel has not been configured',
    'faq': 'Frequently asked questions', 'faqDesc': 'The app guide is being prepared',
    'privacy': 'Privacy policy', 'privacyDesc': 'Must be completed before public release',
    'terms': 'Terms of service', 'termsDesc': 'Must be completed before public release', 'version': 'App version',
    'connecting': 'Connecting', 'cancelConnection': 'Cancel connection', 'preparing': 'Preparing connection…',
    'verifying': 'Verifying VPN traffic…', 'cancelled': 'Cancelling connection…', 'stayPage': 'Please stay on this page while connecting',
    'attempt': 'Attempt', 'of': 'of', 'connected': 'Connected', 'disconnected': 'Disconnected',
    'disconnecting': 'Disconnecting', 'error': 'Error', 'privateFastSecure': 'PRIVATE  •  FAST  •  SECURE',
    'adPlacement': 'NOVA ad placement', 'selectServer': 'Select server', 'favorite': 'Favorite', 'download': 'Download',
    'upload': 'Upload', 'ping': 'Ping', 'downloaded': 'Downloaded', 'uploaded': 'Uploaded', 'autoLocation': 'Auto Location',
    'selectLocation': 'Select Location', 'automatic': 'Automatic', 'automaticDesc': 'Choose an available server from any country or city',
    'noLocations': 'No active locations are available yet.', 'loadError': 'Could not load locations. Check your internet connection.',
    'retry': 'Retry', 'activeConfigs': 'active configurations', 'serversAtLocation': 'servers in this location',
    'unknownLocation': 'Unknown location', 'otherLocations': 'Other locations', 'loadingServers': 'Loading available servers…',
    'noServers': 'No active servers are currently available.', 'noLocationServers': 'No active servers are available for this location.',
    'connectingEllipsis': 'Connecting…', 'nextServer': 'Trying the next server…', 'permissionDenied': 'VPN permission was denied.',
    'disconnectFailed': 'Could not disconnect.', 'profileUnavailable': 'Secure profile delivery is unavailable from the service.',
    'approvalWait': 'This device is registered and awaiting administrator approval. Try connecting again after approval.',
    'vpnFailed': 'VPN connection failed.', 'allServersFailed': 'Could not connect to any of the servers.',
    'trafficVerified': 'VPN traffic could not be verified; connection was stopped.', 'engineFailed': 'VPN engine failed to connect.',
    'smartSecure': 'Smart, fast and secure connection',
  };

  static const _fa = <String, String>{
    'settings':'تنظیمات','account':'حساب کاربری','join':'عضو شدن','joinDesc':'ساخت و مدیریت حساب کاربری به‌زودی','network':'شبکه','perApp':'تونل برنامه‌های گوشی','perAppDesc':'انتخاب برنامه‌هایی که از VPN استفاده می‌کنند','appearance':'نمایش','lightTheme':'حالت روشن','lightThemeDesc':'با خاموش کردن، حالت تیره فعال می‌شود','application':'برنامه','language':'زبان','soon':'به‌زودی','close':'بستن','contact':'تماس با ما','contactDesc':'راه ارتباطی رسمی هنوز ثبت نشده است','faq':'سؤالات متداول','faqDesc':'راهنمای برنامه در حال آماده‌سازی است','privacy':'سیاست حفظ حریم خصوصی','privacyDesc':'پیش از انتشار عمومی باید تکمیل شود','terms':'شرایط استفاده از خدمات','termsDesc':'پیش از انتشار عمومی باید تکمیل شود','version':'نسخه برنامه','connecting':'در حال اتصال','cancelConnection':'لغو اتصال','preparing':'در حال آماده‌سازی اتصال…','verifying':'در حال بررسی عبور ترافیک…','cancelled':'در حال لغو اتصال…','stayPage':'لطفاً تا پایان اتصال در این صفحه بمانید','attempt':'تلاش','of':'از','connected':'متصل','disconnected':'قطع','disconnecting':'در حال قطع','error':'خطا','privateFastSecure':'خصوصی  •  سریع  •  امن','adPlacement':'جایگاه تبلیغات NOVA','selectServer':'انتخاب سرور','favorite':'علاقه‌مندی','download':'دریافت','upload':'ارسال','ping':'پینگ','downloaded':'دریافت کل','uploaded':'ارسال کل','autoLocation':'موقعیت خودکار','selectLocation':'انتخاب کشور و موقعیت','automatic':'اتصال خودکار','automaticDesc':'انتخاب سرور از تمام کشورها و شهرها','noLocations':'هنوز موقعیت فعالی ثبت نشده است.','loadError':'دریافت موقعیت‌ها ممکن نیست. اتصال اینترنت را بررسی کنید.','retry':'تلاش دوباره','activeConfigs':'کانفیگ فعال','serversAtLocation':'سرور در این موقعیت','unknownLocation':'موقعیت نامشخص','otherLocations':'سایر موقعیت‌ها','loadingServers':'در حال دریافت فهرست سرورها…','noServers':'در حال حاضر سرور فعالی وجود ندارد.','noLocationServers':'برای این کشور در حال حاضر سرور فعالی وجود ندارد.','connectingEllipsis':'در حال اتصال…','nextServer':'تلاش با سرور بعدی…','permissionDenied':'مجوز VPN داده نشد.','disconnectFailed':'قطع اتصال انجام نشد.','profileUnavailable':'دریافت امن پروفایل از سمت سرویس در دسترس نیست.','approvalWait':'این دستگاه ثبت شده و منتظر تأیید مدیر است. پس از تأیید دوباره اتصال را بزنید.','vpnFailed':'اتصال VPN برقرار نشد.','allServersFailed':'اتصال به هیچ‌یک از سرورها برقرار نشد.','trafficVerified':'ترافیک تونل تأیید نشد؛ اتصال قطع شد.','engineFailed':'موتور VPN اتصال را برقرار نکرد.','smartSecure':'اتصال هوشمند، سریع و امن',
  };

  static const _ar = {'settings':'الإعدادات','account':'الحساب','join':'انضمام','joinDesc':'إنشاء الحساب وإدارته قريبًا','network':'الشبكة','perApp':'VPN لكل تطبيق','perAppDesc':'اختر التطبيقات التي تستخدم VPN','appearance':'المظهر','lightTheme':'المظهر الفاتح','lightThemeDesc':'أوقفه لتفعيل المظهر الداكن','application':'التطبيق','language':'اللغة','soon':'قريبًا','close':'إغلاق','contact':'اتصل بنا','contactDesc':'لم يتم إعداد قناة اتصال رسمية','faq':'الأسئلة الشائعة','faqDesc':'دليل التطبيق قيد التحضير','privacy':'سياسة الخصوصية','privacyDesc':'يجب إكمالها قبل الإصدار العام','terms':'شروط الخدمة','termsDesc':'يجب إكمالها قبل الإصدار العام','version':'إصدار التطبيق','connecting':'جارٍ الاتصال','cancelConnection':'إلغاء الاتصال','preparing':'جارٍ إعداد الاتصال…','verifying':'جارٍ التحقق من عبور البيانات…','cancelled':'جارٍ إلغاء الاتصال…','stayPage':'يرجى البقاء في هذه الصفحة أثناء الاتصال','attempt':'محاولة','of':'من','connected':'متصل','disconnected':'غير متصل','disconnecting':'جارٍ قطع الاتصال','error':'خطأ','privateFastSecure':'خاص  •  سريع  •  آمن','adPlacement':'مساحة إعلان NOVA','selectServer':'اختيار الخادم','favorite':'المفضلة','download':'تنزيل','upload':'رفع','ping':'الزمن','downloaded':'تم التنزيل','uploaded':'تم الرفع','autoLocation':'الموقع التلقائي','selectLocation':'اختيار الموقع','automatic':'اتصال تلقائي','automaticDesc':'اختيار خادم من أي بلد أو مدينة','noLocations':'لا توجد مواقع نشطة حاليًا','loadError':'تعذر تحميل المواقع. تحقق من اتصال الإنترنت','retry':'إعادة المحاولة','activeConfigs':'تهيئات نشطة','serversAtLocation':'خوادم في هذا الموقع','unknownLocation':'موقع غير معروف','otherLocations':'مواقع أخرى','loadingServers':'جارٍ تحميل الخوادم…','noServers':'لا توجد خوادم نشطة حاليًا','noLocationServers':'لا توجد خوادم نشطة لهذا الموقع','connectingEllipsis':'جارٍ الاتصال…','nextServer':'محاولة الخادم التالي…','permissionDenied':'تم رفض إذن VPN','disconnectFailed':'تعذر قطع الاتصال','profileUnavailable':'خدمة توفير الملف الشخصي غير متاحة','approvalWait':'الجهاز بانتظار موافقة المدير','vpnFailed':'تعذر اتصال VPN','allServersFailed':'تعذر الاتصال بأي خادم','trafficVerified':'تعذر التحقق من عبور البيانات؛ تم قطع الاتصال','engineFailed':'تعذر محرك VPN على الاتصال','smartSecure':'اتصال ذكي وسريع وآمن'};

  static const _tr = {'settings':'Ayarlar','account':'Hesap','join':'Katıl','joinDesc':'Hesap oluşturma ve yönetimi yakında','network':'Ağ','perApp':'Uygulama başına VPN','perAppDesc':'VPN kullanan uygulamaları seçin','appearance':'Görünüm','lightTheme':'Açık tema','lightThemeDesc':'Karanlık temayı kullanmak için kapatın','application':'Uygulama','language':'Dil','soon':'Yakında','close':'Kapat','contact':'Bize ulaşın','faq':'Sık sorulan sorular','privacy':'Gizlilik politikası','terms':'Hizmet şartları','version':'Uygulama sürümü','connecting':'Bağlanıyor','cancelConnection':'Bağlantıyı iptal et','preparing':'Bağlantı hazırlanıyor…','verifying':'VPN trafiği doğrulanıyor…','cancelled':'Bağlantı iptal ediliyor…','stayPage':'Bağlanırken bu sayfada kalın','attempt':'Deneme','of':'/','connected':'Bağlı','disconnected':'Bağlantı kesildi','disconnecting':'Bağlantı kesiliyor','error':'Hata','privateFastSecure':'ÖZEL  •  HIZLI  •  GÜVENLI','adPlacement':'NOVA reklam alanı','selectServer':'Sunucu seç','favorite':'Favori','download':'İndirme','upload':'Yükleme','ping':'Gecikme','downloaded':'İndirilen','uploaded':'Yüklenen','autoLocation':'Otomatik konum','selectLocation':'Konum seç','automatic':'Otomatik','automaticDesc':'Herhangi bir ülkeden veya şehirden sunucu seç','noLocations':'Etkin konum bulunmuyor','loadError':'Konumlar yüklenemedi. İnternet bağlantınızı kontrol edin','retry':'Tekrar dene','activeConfigs':'aktif yapılandırma','serversAtLocation':'bu konumda sunucu','unknownLocation':'Bilinmeyen konum','otherLocations':'Diğer konumlar','loadingServers':'Sunucular yükleniyor…','noServers':'Şu anda etkin sunucu yok','noLocationServers':'Bu konum için etkin sunucu yok','connectingEllipsis':'Bağlanıyor…','nextServer':'Sonraki sunucu deneniyor…','permissionDenied':'VPN izni reddedildi','disconnectFailed':'Bağlantı kesilemedi','profileUnavailable':'Güvenli profil hizmeti kullanılamıyor','approvalWait':'Bu cihaz kayıtlı ve yönetici onayı bekliyor','vpnFailed':'VPN bağlantısı kurulamadı','allServersFailed':'Hiçbir sunucuya bağlanılamadı','trafficVerified':'VPN trafiği doğrulanamadı; bağlantı kesildi','engineFailed':'VPN motoru bağlantı kuramadı','smartSecure':'Akıllı, hızlı ve güvenli bağlantı'};

  static final _tables = <String, Map<String, String>>{
    'fa': _fa, 'fa-AF': _fa, 'en': _en, 'ar': _ar, 'tr': _tr,
  };
}
