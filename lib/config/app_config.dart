/// إعدادات الربط الحقيقي لمنصة مقوتي (MAQWATI)
/// ضع روابط الخادم الحقيقي ومفاتيح واتساب API هنا عند النشر.
class AppConfig {
  static const String appName = 'مقوتي';
  static const String appBrand = 'MAQWATI';
  static const String defaultCountryCode = '+967';

  /// رابط الخادم (REST API - Laravel / Node.js / Supabase / Firebase Functions)
  /// اتركه فارغاً لحين ربط السيرفر لتظهر واجهات الانتظار النظيفة بدون بيانات وهمية.
  static String apiBaseUrl = '';

  /// رابط خدمة البث المباشر لمواقع المناديب (WebSocket / SSE)
  static String trackingWsUrl = '';

  /// مزود إرسال رمز التحقق عبر واتساب:
  /// 'meta_cloud' | 'ultramsg' | 'evolution_api' | 'custom_webhook'
  static String whatsappProvider = 'ultramsg';

  /// رابط API الخاص بمزود واتساب (مثال: https://api.ultramsg.com/instanceXXXX/messages/chat)
  static String whatsappApiUrl = '';

  /// مفتاح/توكن المصادقة الخاص بواتساب API
  static String whatsappApiToken = '';

  /// رقم دعم واتساب الرسمي
  static String supportWhatsapp = '+967770000000';

  static bool get isBackendConfigured => apiBaseUrl.trim().isNotEmpty;
  static bool get isWhatsappConfigured =>
      whatsappApiUrl.trim().isNotEmpty && whatsappApiToken.trim().isNotEmpty;
  static bool get isLiveTrackingConfigured => trackingWsUrl.trim().isNotEmpty;

  /// الأقسام الواقعية الافتراضية (تُحدّث تلقائياً من لوحة التحكم عند الربط)
  static const List<String> defaultCategories = [
    'الكل',
    'قات قطف اليوم',
    'قات فاخر',
    'قات ممتاز',
    'قات بلدي',
    'علاقات المناسبات',
    'مستلزمات الجلسة',
  ];

  /// المحافظات اليمنية المتاحة
  static const List<String> supportedCities = [
    'عدن',
    'صنعاء',
    'تعز',
    'حضرموت - سيئون',
    'حضرموت - المكلا',
    'لحج',
    'الضالع',
    'إب',
  ];
}
