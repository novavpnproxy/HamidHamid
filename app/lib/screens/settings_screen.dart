import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/app_localizations.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _storage = StorageService();
  String _language = 'fa';
  bool _lightTheme = false;
  String _appVersion = '—';

  static const _supportEmail = 'novavpn.contact@proton.me';

  bool get _fa => _language == 'fa' || _language == 'fa-AF';
  bool get _rtl => NovaLocalizations.isRtl(_language);
  String _t(String key) => NovaLocalizations.text(_language, key);

  @override
  void initState() {
    super.initState();
    PackageInfo.fromPlatform().then((info) {
      if (mounted) {
        setState(() => _appVersion = '${info.version}+${info.buildNumber}');
      }
    });
    _storage.readLanguage().then((value) {
      if (mounted) setState(() => _language = value);
    });
    _storage.readLightTheme().then((value) {
      if (mounted) setState(() => _lightTheme = value);
    });
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(5, 18, 5, 8),
        child: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF8E8C98),
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      );

  Widget _settingsCard(List<Widget> children) => Container(
        decoration: BoxDecoration(
          color: _lightTheme ? const Color(0xFFFFFFFF) : const Color(0xFF191820),
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: _lightTheme
                ? const Color(0xFFD8E3F0)
                : const Color(0xFF2B2933),
          ),
        ),
        child: Column(children: children),
      );

  Widget _comingSoonRow({
    required IconData icon,
    required String title,
    required String subtitle,
  }) =>
      ListTile(
        enabled: false,
        leading: Icon(icon, color: const Color(0xFF777580), size: 20),
        title: Text(
          title,
          style: TextStyle(
            color: _lightTheme
                ? const Color(0xFF314762)
                : const Color(0xFFB4B2BD),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: _lightTheme
                ? const Color(0xFF71839B)
                : const Color(0xFF777580),
            fontSize: 10,
          ),
        ),
        trailing: Text(
          _t('soon'),
          style: TextStyle(
            color: _lightTheme
                ? const Color(0xFF8192A8)
                : const Color(0xFF66646F),
            fontSize: 9,
          ),
        ),
        dense: true,
      );

  Future<void> _changeTheme(bool value) async {
    await _storage.writeLightTheme(value);
    if (mounted) setState(() => _lightTheme = value);
  }

  Future<void> _changeLanguage(String? value) async {
    if (value == null) return;
    await _storage.writeLanguage(value);
    if (mounted) setState(() => _language = value);
  }

  Future<void> _showDocument({
    required String title,
    required String persianText,
    required String englishText,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: _rtl ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          backgroundColor:
              _lightTheme ? const Color(0xFFFFFFFF) : const Color(0xFF191820),
          title: Text(
            title,
            style: TextStyle(
              color: _lightTheme
                  ? const Color(0xFF263B59)
                  : const Color(0xFFE8E7EE),
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: SelectableText(
                _fa ? persianText : englishText,
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: _lightTheme
                      ? const Color(0xFF34445B)
                      : const Color(0xFFD0CFD8),
                  height: 1.65,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(_t('close')),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openTerms() => _showDocument(
        title: _t('terms'),
        persianText: _termsFa,
        englishText: _termsEn,
      );

  Future<void> _openPrivacy() => _showDocument(
        title: _t('privacy'),
        persianText: _privacyFa,
        englishText: _privacyEn,
      );

  Future<void> _openAbout() => _showDocument(
        title: _fa ? 'درباره NOVA VPN' : 'About NOVA VPN',
        persianText: _aboutFa,
        englishText: _aboutEn,
      );

  Future<void> _contactSupport() async {
    final uri = Uri(
      scheme: 'mailto',
      path: _supportEmail,
      queryParameters: {
        'subject': _fa ? 'پشتیبانی NOVA VPN' : 'NOVA VPN Support',
      },
    );
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _fa
                ? 'برنامه ایمیل در دسترس نیست. آدرس را کپی کنید: $_supportEmail'
                : 'No email app is available. Copy this address: $_supportEmail',
          ),
        ),
      );
    }
  }

  static const String _termsFa = '''
شرایط استفاده از خدمات NOVA VPN
آخرین به‌روزرسانی: ۴ دسامبر ۲۰۲۶

۱. پذیرش شرایط
با نصب یا استفاده از NOVA VPN، موافقت می‌کنید از برنامه مطابق این شرایط و قوانین قابل‌اعمال استفاده کنید. اگر این شرایط را نمی‌پذیرید، از برنامه استفاده نکنید.

۲. ماهیت خدمات
NOVA VPN ابزاری برای ایجاد اتصال VPN از طریق سرورها و پروفایل‌های ارائه‌شده در برنامه است. دسترس‌پذیری، سرعت، کیفیت و امکان اتصال به مقصدهای اینترنتی به شبکه شما، اپراتور اینترنت، پروتکل، سرور انتخاب‌شده و ارائه‌دهنده زیرساخت وابسته است. دسترسی بدون وقفه یا سرعت مشخص تضمین نمی‌شود.

۳. ثبت دستگاه و دسترسی
برای دریافت برخی پروفایل‌ها، برنامه یک شناسه تصادفی نصب/دستگاه را به سرویس NOVA ارسال می‌کند. طبق پیاده‌سازی فعلی سرویس، دستگاه جدید ممکن است تا زمان تأیید مدیر امکان دریافت پروفایل‌های محافظت‌شده را نداشته باشد. توکن دسترسی کوتاه‌مدت برای درخواست‌های مجاز استفاده می‌شود.

۴. مسئولیت کاربر
شما مسئول فعالیت‌های خود و رعایت قوانین قابل‌اعمال هستید. استفاده از سرویس برای فعالیت غیرقانونی، کلاهبرداری، نفوذ بدون مجوز، انتشار بدافزار، نقض حقوق دیگران یا مختل‌کردن سرویس‌ها ممنوع است. از تلاش برای دسترسی غیرمجاز به سامانه‌ها یا زیرساخت NOVA خودداری کنید.

۵. سرورها و ارائه‌دهندگان ثالث
بخشی از زیرساخت یا پروفایل‌های اتصال ممکن است توسط ارائه‌دهندگان مستقل، از جمله سرویس Vox، تأمین شود. این ارائه‌دهندگان ممکن است اطلاعات اتصال و ترافیک عبوری را مطابق سیاست‌های خود پردازش کنند. NOVA کنترل کامل بر سیاست‌ها یا عملکرد سرورهای مستقل ندارد. پیش از ارسال اطلاعات حساس، به اپراتور سرور و مقصد اینترنتی اعتماد کنید.

۶. امنیت و محدودیت‌ها
VPN به‌تنهایی ناشناس‌بودن مطلق، امنیت همه برنامه‌ها یا محافظت در برابر همه تهدیدها را تضمین نمی‌کند. امنیت داده‌ها تا حدی به پروتکل اتصال و رمزنگاری برنامه یا وب‌سایت مقصد، از جمله HTTPS، وابسته است. از ارسال رمز عبور، کلید خصوصی یا لینک اشتراک کانفیگ برای افراد دیگر خودداری کنید.

۷. تغییر یا توقف خدمات
ممکن است برای نگهداری، امنیت، تغییر زیرساخت یا رعایت الزامات قانونی، سرورها، پروفایل‌ها یا قابلیت‌ها تغییر کنند یا موقتاً در دسترس نباشند. در صورت سوءاستفاده یا تهدید امنیتی، دسترسی می‌تواند محدود یا متوقف شود.

۸. سلب تضمین و مسئولیت
خدمات در حد دسترس و بدون تضمین ارائه می‌شوند. تا حدی که قانون اجازه می‌دهد، NOVA VPN مسئول خسارت‌های ناشی از اختلال شبکه‌های ثالث، عملکرد سرورهای مستقل، استفاده نادرست یا اتکای کاربر به دسترسی دائمی و بدون خطا نیست. هیچ‌یک از این بندها حقوقی را که طبق قانون قابل اسقاط نیستند، محدود نمی‌کند.

۹. تغییر شرایط
نسخه به‌روزشده شرایط در برنامه نمایش داده می‌شود. ادامه استفاده پس از انتشار تغییرات به معنی پذیرش شرایط اصلاح‌شده است، مگر آنکه قانون رضایت جداگانه‌ای را لازم بداند.

۱۰. تماس
برای پرسش‌ها و درخواست‌های مرتبط با خدمات، با این نشانی مکاتبه کنید:
$_supportEmail
''';

  static const String _termsEn = '''
NOVA VPN Terms of Service
Last updated: December 4, 2026

1. Acceptance
By installing or using NOVA VPN, you agree to use the app in accordance with these terms and applicable laws. Do not use the app if you do not accept these terms.

2. Service description
NOVA VPN is a tool for establishing VPN connections through server locations and profiles made available in the app. Availability, speed, quality, and access to internet destinations depend on your network, internet provider, selected protocol and server, and infrastructure providers. Continuous availability or a particular speed is not guaranteed.

3. Device registration and access
To obtain certain profiles, the app sends a random installation/device identifier to NOVA's service. Under the current service implementation, a new device may need administrator approval before it can retrieve protected profiles. A short-lived access token is used for authorized requests.

4. User responsibilities
You are responsible for your activities and compliance with applicable laws. You must not use the service for unlawful activity, fraud, unauthorized intrusion, malware distribution, infringement of others' rights, or disruption of services. Do not attempt unauthorized access to NOVA systems or infrastructure.

5. Third-party servers and providers
Some infrastructure or connection profiles may be supplied by independent providers, including Vox. Those providers may process connection information and forwarded traffic under their own policies. NOVA does not fully control the policies or operation of independent servers. Use sensitive services only when you trust the server operator and destination.

6. Security limitations
A VPN alone does not guarantee complete anonymity, security for every app, or protection against every threat. Data security also depends on the connection protocol and encryption used by the destination app or website, including HTTPS. Do not share passwords, private keys, or configuration subscription links.

7. Changes or suspension
Servers, profiles, and features may change or become temporarily unavailable for maintenance, security, infrastructure changes, or legal requirements. Access may be restricted or suspended in response to misuse or security threats.

8. Disclaimer and limitation
The service is provided on an as-available basis without a guarantee of uninterrupted or error-free operation. To the extent permitted by law, NOVA VPN is not responsible for disruption caused by third-party networks, independent server operators, misuse, or reliance on permanent availability. Nothing here excludes rights that cannot legally be excluded.

9. Changes to these terms
Updated terms will be displayed in the app. Continued use after changes are published indicates acceptance unless applicable law requires separate consent.

10. Contact
For service questions and requests, contact:
$_supportEmail
''';

  static const String _privacyFa = '''
سیاست حفظ حریم خصوصی NOVA VPN
آخرین به‌روزرسانی: ۴ دسامبر ۲۰۲۶

این متن بر اساس رفتار فعلی برنامه و کد backend نوشته شده است. شیوه‌های پردازش ارائه‌دهندگان ثالث تابع سیاست‌های خود آن‌هاست.

۱. اطلاعاتی که برنامه روی دستگاه نگه می‌دارد
برنامه تنظیماتی مانند زبان، حالت نمایش، سرور انتخاب‌شده، سرورهای محبوب و سرورهای اخیر را در حافظه محلی نگه می‌دارد. همچنین یک شناسه تصادفی مخصوص نصب ایجاد می‌کند و آن را همراه با توکن دسترسی کوتاه‌مدت در فضای ذخیره‌سازی امن اندروید نگه می‌دارد.

۲. اطلاعاتی که به سرویس NOVA ارسال می‌شود
برای ثبت دستگاه، یک شناسه تصادفی ۶۴ کاراکتری به backend ارسال می‌شود. backend فعلی شناسه دستگاه و زمان اولین و آخرین مشاهده و وضعیت فعال/غیرفعال بودن آن را در پایگاه داده نگه می‌دارد. این شناسه به‌تنهایی نام یا ایمیل شما نیست، اما برای تشخیص همان نصب قابل استفاده است. درخواست‌های مجاز از توکن دسترسی کوتاه‌مدت استفاده می‌کنند.

۳. پروفایل‌ها و سرویس Vox
برای نمایش موقعیت‌های Vox، برنامه درخواست دریافت فهرست موقعیت‌ها را به backend می‌فرستد. هنگام دریافت پروفایل VLESS، backend شناسه مشتق‌شده از شناسه نصب را برای ایجاد/شناسایی حساب متناظر به Vox ارسال می‌کند و پروفایل اتصال را از آن سرویس دریافت می‌کند. بنابراین Vox در این فرایند یک ارائه‌دهنده ثالث است و پردازش اطلاعات توسط آن تابع سیاست‌های خودش خواهد بود.

۴. ترافیک VPN
ترافیک اینترنت از مسیر سرور انتخاب‌شده عبور می‌کند. اپراتور سرور یا ارائه‌دهنده مستقل ممکن است نشانی IP مبدأ، زمان اتصال و داده‌های لازم برای انتقال ترافیک را پردازش کند. کد فعلی NOVA در این برنامه ادعای قابل‌اثباتی درباره سیاست «بدون ثبت گزارش» یا مدت نگهداری گزارش‌های اپراتورهای مستقل ارائه نمی‌کند. رمزنگاری HTTPS در برنامه مقصد همچنان اهمیت دارد.

۵. تبلیغات و تحلیل‌گرها
در نسخه فعلی بررسی‌شده، SDK تبلیغاتی یا سرویس تحلیل‌گر در وابستگی‌های مستقیم Flutter پیکربندی نشده است. اگر در نسخه‌ای بعداً تبلیغات یا ابزار تحلیل‌گر اضافه شود، این سیاست باید پیش از انتشار آن نسخه به‌روزرسانی شود و ارائه‌دهنده مربوطه معرفی گردد.

۶. نگهداری و امنیت
شناسه دستگاه و زمان‌های مرتبط در پایگاه داده سرویس نگهداری می‌شوند؛ کد فعلی مدت نگهداری ثابت یا حذف خودکار عمومی برای این رکوردها تعریف نکرده است. توکن دسترسی در ذخیره‌سازی امن اندروید نگهداری می‌شود و اعتبار آن کوتاه‌مدت است. NOVA برای محافظت از سامانه‌ها کنترل‌های فنی به‌کار می‌برد، اما هیچ روش انتقال یا ذخیره‌سازی را نمی‌توان کاملاً بدون خطر دانست.

۷. ارائه‌دهندگان ثالث
میزبانی backend، پایگاه داده و سرویس پروفایل ممکن است توسط ارائه‌دهندگان زیرساخت انجام شود. این شرکت‌ها ممکن است داده‌های فنی درخواست‌ها را مطابق قراردادها و سیاست‌های خود پردازش کنند. برای اطلاعات دقیق درباره گزارش‌های زیرساختی و مدت نگهداری آن‌ها باید به سیاست همان ارائه‌دهنده مراجعه شود.

۸. درخواست‌ها و تماس
برای پرسش درباره حریم خصوصی یا درخواست بررسی اطلاعات مرتبط با دستگاه خود، به این نشانی ایمیل بزنید:
$_supportEmail
درخواست حذف ممکن است نیازمند بررسی دستی باشد؛ برنامه در حال حاضر ابزار خودکار حذف حساب/شناسه دستگاه درون‌برنامه‌ای ندارد.

۹. تغییرات سیاست
در صورت تغییر در جمع‌آوری داده‌ها، تبلیغات، تحلیل‌گرها یا ارائه‌دهندگان زیرساخت، این متن به‌روزرسانی خواهد شد. تاریخ آخرین تغییر در بالای متن درج می‌شود.
''';

  static const String _privacyEn = '''
NOVA VPN Privacy Policy
Last updated: December 4, 2026

This notice is based on the current app and backend implementation. Independent providers process information under their own policies.

1. Information stored on your device
The app stores settings such as language, theme, selected server, favorites, and recently used servers locally. It also creates a random installation-specific identifier and stores it, together with a short-lived access token, in Android secure storage.

2. Information sent to NOVA
For device registration, the app sends a random 64-character device identifier to the backend. The current backend stores the device identifier, first-seen and last-seen timestamps, and whether the device is enabled or disabled. The identifier is not your name or email address, but it can be used to recognize the same installation. Authorized requests use a short-lived access token.

3. Profiles and Vox
To display Vox locations, the app requests location metadata from the backend. When a VLESS profile is requested, the backend sends an identifier derived from the installation ID to Vox to create or identify the corresponding account, then retrieves the connection profile from that service. Vox is therefore a third-party provider in this process and handles information under its own policies.

4. VPN traffic
Internet traffic is routed through the selected server. The server operator or independent provider may process your source IP address, connection timing, and information needed to forward traffic. The current NOVA code does not establish a verifiable no-logs promise or a retention period for logs held by independent operators. HTTPS encryption in destination apps and websites remains important.

5. Advertising and analytics
In the current version reviewed, no advertising SDK or analytics service is configured among the direct Flutter dependencies. If advertising or analytics tools are added in a later version, this policy must be updated before that version is released and the relevant provider identified.

6. Retention and security
The device identifier and related timestamps are stored in the service database; the current code does not define a fixed retention period or automatic general deletion for these records. The access token is stored in Android secure storage and is short-lived. NOVA uses technical controls to protect its systems, but no method of transmission or storage can be guaranteed to be completely risk-free.

7. Third-party providers
Backend hosting, database, and profile services may be operated by infrastructure providers. Those companies may process technical request data under their own agreements and policies. Consult each provider's policy for details about infrastructure logs and retention periods.

8. Requests and contact
For privacy questions or to request a review of information associated with your device, email:
$_supportEmail
A deletion request may require manual review; the app currently has no in-app automated account/device-ID deletion feature.

9. Policy changes
This notice will be updated if data collection, advertising, analytics, or infrastructure providers change. The latest revision date appears at the top.
''';

  static const String _aboutFa = '''
NOVA VPN
محصول نرم‌افزاری پروژه JEYRAN GROUP

NOVA VPN یک برنامه اندرویدی برای برقراری اتصال VPN از طریق موقعیت‌ها و پروفایل‌های پشتیبانی‌شده است. هدف پروژه ارائه رابطی ساده برای انتخاب سرور و مدیریت اتصال است.

عملکرد و دسترس‌پذیری اتصال به شبکه اینترنت، سرور انتخاب‌شده و ارائه‌دهندگان زیرساخت وابسته است. همه موقعیت‌ها یا پروفایل‌ها لزوماً در تمام شبکه‌ها قابل استفاده نیستند.

پشتیبانی:
$_supportEmail
''';

  static const String _aboutEn = '''
NOVA VPN
A software project by JEYRAN GROUP

NOVA VPN is an Android application for establishing VPN connections through supported locations and profiles. The project aims to provide a straightforward interface for selecting a server and managing a connection.

Connection performance and availability depend on the internet network, selected server, and infrastructure providers. Not every location or profile is guaranteed to work on every network.

Support:
$_supportEmail
''';

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: _rtl ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          backgroundColor:
              _lightTheme ? const Color(0xFFF2F6FC) : const Color(0xFF100F15),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(17, 10, 17, 24),
              children: [
                Row(
                  children: [
                    IconButton(
                      tooltip: _t('close'),
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Color(0xFFB8B6C1),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _t('settings'),
                      style: const TextStyle(
                        color: Color(0xFFF0EFF4),
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Icon(
                      Icons.tune_rounded,
                      color: _lightTheme
                          ? const Color(0xFF49688F)
                          : const Color(0xFFE0DFE6),
                      size: 20,
                    ),
                  ],
                ),
                _sectionTitle(_t('network')),
                _settingsCard([
                  _comingSoonRow(
                    icon: Icons.call_split_rounded,
                    title: _t('split'),
                    subtitle: _fa
                        ? 'انتخاب برنامه‌هایی که از VPN استفاده می‌کنند'
                        : 'Choose which phone apps use the VPN',
                  ),
                ]),
                _sectionTitle(_t('appearance')),
                _settingsCard([
                  SwitchListTile(
                    secondary: Icon(
                      _lightTheme
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                      color: const Color(0xFF4D91FF),
                      size: 20,
                    ),
                    title: Text(
                      _t('light'),
                      style: TextStyle(
                        color: _lightTheme
                            ? const Color(0xFF263B59)
                            : const Color(0xFFE0DFE7),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: Text(
                      _fa
                          ? 'با خاموش کردن، حالت تیره فعال می‌شود'
                          : 'Turn off to use the dark theme',
                      style: TextStyle(
                        color: _lightTheme
                            ? const Color(0xFF71839B)
                            : const Color(0xFF9A98A5),
                        fontSize: 10,
                      ),
                    ),
                    value: _lightTheme,
                    activeColor: const Color(0xFF2878E8),
                    onChanged: _changeTheme,
                    dense: true,
                  ),
                ]),
                _sectionTitle(_t('application')),
                _settingsCard([
                  ListTile(
                    leading: const Icon(
                      Icons.language_rounded,
                      color: Color(0xFF7EA6FF),
                      size: 20,
                    ),
                    title: Text(
                      _t('language'),
                      style: TextStyle(
                        color: _lightTheme
                            ? const Color(0xFF263B59)
                            : const Color(0xFFE0DFE7),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: DropdownButton<String>(
                      value: _language,
                      dropdownColor: _lightTheme
                          ? const Color(0xFFFFFFFF)
                          : const Color(0xFF24222B),
                      underline: const SizedBox.shrink(),
                      style: TextStyle(
                        color: _lightTheme
                            ? const Color(0xFF263B59)
                            : const Color(0xFFE0DFE7),
                        fontSize: 12,
                      ),
                      items: const [
                        DropdownMenuItem(value: 'fa', child: Text('فارسی')),
                        DropdownMenuItem(value: 'en', child: Text('English')),
                        DropdownMenuItem(value: 'ar', child: Text('العربية')),
                        DropdownMenuItem(value: 'tr', child: Text('Türkçe')),
                        DropdownMenuItem(value: 'az', child: Text('Azərbaycan')),
                        DropdownMenuItem(value: 'ur', child: Text('اردو')),
                        DropdownMenuItem(value: 'hi', child: Text('हिन्दी')),
                        DropdownMenuItem(value: 'bn', child: Text('বাংলা')),
                        DropdownMenuItem(value: 'zh', child: Text('中文')),
                        DropdownMenuItem(value: 'ja', child: Text('日本語')),
                        DropdownMenuItem(value: 'ko', child: Text('한국어')),
                        DropdownMenuItem(value: 'id', child: Text('Bahasa Indonesia')),
                        DropdownMenuItem(value: 'ms', child: Text('Bahasa Melayu')),
                        DropdownMenuItem(value: 'th', child: Text('ไทย')),
                        DropdownMenuItem(value: 'vi', child: Text('Tiếng Việt')),
                        DropdownMenuItem(value: 'tl', child: Text('Filipino')),
                        DropdownMenuItem(value: 'ru', child: Text('Русский')),
                        DropdownMenuItem(value: 'uk', child: Text('Українська')),
                        DropdownMenuItem(value: 'de', child: Text('Deutsch')),
                        DropdownMenuItem(value: 'fr', child: Text('Français')),
                        DropdownMenuItem(value: 'es', child: Text('Español')),
                        DropdownMenuItem(value: 'pt', child: Text('Português')),
                        DropdownMenuItem(value: 'it', child: Text('Italiano')),
                        DropdownMenuItem(value: 'nl', child: Text('Nederlands')),
                        DropdownMenuItem(value: 'pl', child: Text('Polski')),
                        DropdownMenuItem(value: 'sv', child: Text('Svenska')),
                        DropdownMenuItem(value: 'no', child: Text('Norsk')),
                        DropdownMenuItem(value: 'da', child: Text('Dansk')),
                        DropdownMenuItem(value: 'fi', child: Text('Suomi')),
                        DropdownMenuItem(value: 'el', child: Text('Ελληνικά')),
                        DropdownMenuItem(value: 'he', child: Text('עברית')),
                        DropdownMenuItem(value: 'fa-AF', child: Text('دری')),
                        DropdownMenuItem(value: 'sw', child: Text('Kiswahili')),
                        DropdownMenuItem(value: 'ro', child: Text('Română')),
                        DropdownMenuItem(value: 'cs', child: Text('Čeština')),
                        DropdownMenuItem(value: 'hu', child: Text('Magyar')),
                        DropdownMenuItem(value: 'sr', child: Text('Српски')),
                      ],
                      onChanged: _changeLanguage,
                    ),
                    dense: true,
                  ),
                  Divider(
                    height: 1,
                    color: _lightTheme
                        ? const Color(0xFFD8E3F0)
                        : const Color(0xFF2B2933),
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.mail_outline_rounded,
                      color: Color(0xFF7EA6FF),
                      size: 20,
                    ),
                    title: Text(
                      _t('contact'),
                      style: TextStyle(
                        color: _lightTheme
                            ? const Color(0xFF263B59)
                            : const Color(0xFFE0DFE7),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    subtitle: const Text(
                      _supportEmail,
                      style: TextStyle(
                        color: Color(0xFF7EA6FF),
                        fontSize: 10,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.open_in_new_rounded,
                      color: Color(0xFF777580),
                      size: 17,
                    ),
                    onTap: _contactSupport,
                    dense: true,
                  ),
                  Divider(
                    height: 1,
                    color: _lightTheme
                        ? const Color(0xFFD8E3F0)
                        : const Color(0xFF2B2933),
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.privacy_tip_outlined,
                      color: Color(0xFF7EA6FF),
                      size: 20,
                    ),
                    title: Text(
                      _t('privacy'),
                      style: TextStyle(
                        color: _lightTheme
                            ? const Color(0xFF263B59)
                            : const Color(0xFFE0DFE7),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right_rounded,
                      color: Color(0xFF777580),
                    ),
                    onTap: _openPrivacy,
                    dense: true,
                  ),
                  Divider(
                    height: 1,
                    color: _lightTheme
                        ? const Color(0xFFD8E3F0)
                        : const Color(0xFF2B2933),
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.description_outlined,
                      color: Color(0xFF7EA6FF),
                      size: 20,
                    ),
                    title: Text(
                      _t('terms'),
                      style: TextStyle(
                        color: _lightTheme
                            ? const Color(0xFF263B59)
                            : const Color(0xFFE0DFE7),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right_rounded,
                      color: Color(0xFF777580),
                    ),
                    onTap: _openTerms,
                    dense: true,
                  ),
                  Divider(
                    height: 1,
                    color: _lightTheme
                        ? const Color(0xFFD8E3F0)
                        : const Color(0xFF2B2933),
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.info_outline_rounded,
                      color: Color(0xFF7EA6FF),
                      size: 20,
                    ),
                    title: Text(
                      _fa ? 'درباره ما' : 'About NOVA VPN',
                      style: TextStyle(
                        color: _lightTheme
                            ? const Color(0xFF263B59)
                            : const Color(0xFFE0DFE7),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right_rounded,
                      color: Color(0xFF777580),
                    ),
                    onTap: _openAbout,
                    dense: true,
                  ),
                  Divider(
                    height: 1,
                    color: _lightTheme
                        ? const Color(0xFFD8E3F0)
                        : const Color(0xFF2B2933),
                  ),
                  ListTile(
                    enabled: false,
                    leading: const Icon(
                      Icons.info_outline_rounded,
                      color: Color(0xFF777580),
                      size: 20,
                    ),
                    title: Text(
                      _t('version'),
                      style: const TextStyle(
                        color: Color(0xFFB4B2BD),
                        fontSize: 13,
                      ),
                    ),
                    trailing: Text(
                      _appVersion,
                      style: const TextStyle(
                        color: Color(0xFF777580),
                        fontSize: 11,
                      ),
                    ),
                    dense: true,
                  ),
                ]),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'NOVA VPN',
                    style: TextStyle(
                      color: (_lightTheme
                              ? const Color(0xFF617B9D)
                              : const Color(0xFF777580))
                          .withValues(alpha: .8),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
