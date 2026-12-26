# Privacy Policy: Manara Player for IPTV

Last updated: 26 December 2026 · Developer: Ayman Ali · [العربية](#سياسة-الخصوصية)

Manara is a player for your own IPTV subscription. It needs no account with us, shows no ads, and has no analytics. The developer runs no server that collects your data and cannot see your subscriptions or what you watch.

## Stored on your device
- Subscription details: server addresses, usernames, passwords, playlist links and MAC addresses
- Favourites, follows, reminders, watch history and positions, settings, and the PIN
- Watching statistics (hours watched and your most-watched titles), and your choices for hiding adult content and merging channel copies
- Service keys you choose to add, such as a subtitle, speech-to-text or AI key
- Built-in AI models you choose to download, and their settings
- Recordings and downloads, in the folder you choose

On Windows and Android, the app encrypts your subscriptions, PIN, linked-device details, watch history and reminders with your system's protected storage (Windows data protection or the Android Keystore). On LG TVs these details are stored without extra encryption, so protect access to your TV. A backup file you export is encrypted with a password you choose (AES-256). Keep the password safe; without it the file cannot be opened.

## Sent over the internet
Any service the app contacts can see your IP address, as with any website.

| When | What is sent | To |
|---|---|---|
| You use your subscription | Your subscription login and the channel or film requested | Your own provider |
| You run a subscription quality check | Your subscription login and short requests for a few channels | Your own provider |
| You use voice search (Android) | What you say, handled by your device's speech service, not by Manara | The speech service on your device, such as Google |
| Matches, teams and series | Names of sports, teams, series or people you look up or follow | ESPN, TVmaze, Wikidata, Wikimedia Commons |
| Public TV schedules | A schedule file is downloaded | epgshare01.online |
| The interface or subtitles are translated | The text to translate | Google Translate, MyMemory, or the engine you choose |
| You search for subtitles | The title and language, plus your key or login for that site | OpenSubtitles, SubDL, Wyzie |
| You turn on speech-to-text with Groq | Short audio clips from what is playing, plus your key | Groq |
| You use Manara AI or AI translation with a service you set up | Your question, or the title, description or subtitle text to process, plus your key if the service needs one | The AI you choose, such as Groq or Ollama on your own computer |
| You use the built-in AI (Windows and Android) | Nothing: questions, translation and speech-to-text are processed on your device. Only the model file is downloaded, once | Hugging Face (hf-mirror.com if it fails) |
| You open "About the title and cast" | The title or name you asked about | Wikipedia |
| Sports broadcast rights | A file request | GitHub |
| You choose the demo playlist | A request for the demo videos | Mux, Apple, Internet Archive |
| You open the connection status page | A request that returns your IP address, country and provider | ipwho.is |
| The app checks for updates (editions outside the Microsoft Store) | A file request | GitHub |

We do not sell your data. Each service handles what it receives under its own policy. Your subscription login is sent only to your provider and, if you turn on device linking, to your own devices.

## Linked devices
Linking and Manara Sync are off until you turn them on. They copy subscriptions, favourites, watch lists, follows and watch positions between your devices over your home network. Nothing passes through a server of ours. Devices linked with the current 24-digit code encrypt the transfer (AES-256); devices linked with an older short code use the old unencrypted transfer, so link them again with a new code.

## Your choices
You can delete a subscription, turn off translation, speech-to-text, AI features, subtitle search and linking, remove downloaded AI models, or uninstall the app. On Windows editions installed outside the Store, uninstalling keeps settings in your user folder until you delete them. Recordings and downloads stay until you delete them.

## Children
Manara is not directed at children. Content comes from your provider, and you can lock groups with a PIN.

## Changes and contact
We will update this page if the app's behaviour changes. Questions: [open an issue](https://github.com/alsrssai/manara-player-for-iptv/issues). Issues are public, so never post subscription details.

---

<div dir="rtl">

# سياسة الخصوصية

آخر تحديث: 26 ديسمبر 2026 · المطوّر: Ayman Ali

منارة مشغّل لاشتراكك الخاص. لا يحتاج إلى حساب لدينا، ولا يعرض إعلانات، ولا يحتوي على أدوات تتبّع. ليس للمطوّر خادم يجمع بياناتك، ولا يستطيع رؤية اشتراكاتك أو ما تشاهده.

## ما يُحفظ على جهازك
- بيانات الاشتراك: عناوين الخوادم وأسماء المستخدمين وكلمات المرور وروابط القوائم وعناوين MAC
- المفضلة والمتابعات والتذكيرات وسجل المشاهدة ومواضعها والإعدادات والرقم السري
- إحصائيات المشاهدة (ساعات المشاهدة وأكثر ما تشاهده)، واختياراتك لإخفاء محتوى البالغين ودمج نسخ القنوات
- مفاتيح الخدمات التي تضيفها بنفسك، مثل مفتاح الترجمات أو تحويل الكلام إلى نص أو الذكاء الاصطناعي
- نماذج الذكاء الاصطناعي المدمج التي تختار تنزيلها، وإعداداتها
- التسجيلات والتنزيلات في المجلد الذي تختاره

في ويندوز وأندرويد يشفّر البرنامج اشتراكاتك والرقم السري وبيانات ربط الأجهزة وسجل المشاهدة والتذكيرات بالتخزين المحمي في نظامك (حماية بيانات ويندوز أو Android Keystore). وفي تلفاز LG تُحفظ دون تشفير إضافي، فاحمِ الوصول إلى تلفازك. وملف النسخة الاحتياطية مشفّر بكلمة مرور تختارها (AES-256)؛ احفظها جيداً، فلا يُفتح الملف بدونها.

## ما يُرسل عبر الإنترنت
أي خدمة يتصل بها البرنامج ترى عنوان IP الخاص بك، كأي موقع.

| متى | ما يُرسل | إلى |
|---|---|---|
| استخدام اشتراكك | بيانات الدخول والقناة أو الفيلم المطلوب | مزوّد اشتراكك |
| تشغيل فحص جودة الاشتراك | بيانات الدخول وطلبات قصيرة لبضع قنوات | مزوّد اشتراكك |
| البحث بالصوت (أندرويد) | ما تقوله، وتعالجه خدمة الكلام في جهازك وليس منارة | خدمة الكلام في جهازك، مثل Google |
| المباريات والفرق والمسلسلات | أسماء الرياضات والفرق والمسلسلات والأشخاص الذين تبحث عنهم أو تتابعهم | ESPN وTVmaze وWikidata وWikimedia Commons |
| الجداول العامة | تنزيل ملف الجدول | epgshare01.online |
| ترجمة الواجهة أو الأفلام | النص المطلوب ترجمته | ترجمة Google أو MyMemory أو المحرّك الذي تختاره |
| البحث عن ترجمة | العنوان واللغة، ومفتاحك أو بيانات دخولك لذلك الموقع | OpenSubtitles وSubDL وWyzie |
| تشغيل تحويل الكلام إلى نص عبر Groq | مقاطع صوت قصيرة مما يُعرض، ومفتاحك | Groq |
| استخدام Manara AI أو الترجمة بالذكاء الاصطناعي بخدمة تعدّها | سؤالك، أو العنوان أو الوصف أو نص الترجمة المطلوب معالجته، ومفتاحك إن احتاجته الخدمة | الذكاء الاصطناعي الذي تختاره، مثل Groq أو Ollama على كمبيوترك |
| استخدام الذكاء الاصطناعي المدمج (ويندوز وأندرويد) | لا شيء: الأسئلة والترجمة والتفريغ الصوتي تُعالج على جهازك. يُنزّل ملف النموذج فقط، مرة واحدة | Hugging Face (أو hf-mirror.com إن تعذّر) |
| فتح «عن العمل والممثلين» | العنوان أو الاسم الذي سألت عنه | ويكيبيديا |
| حقوق البث الرياضي | طلب ملف | GitHub |
| اختيار القائمة التجريبية | طلب مقاطع الفيديو التجريبية | Mux وApple وInternet Archive |
| فتح صفحة حالة الاتصال | طلب يعيد عنوان IP والدولة ومزوّد الإنترنت | ipwho.is |
| فحص التحديثات (خارج متجر مايكروسوفت) | طلب ملف | GitHub |

لا نبيع بياناتك. وتتعامل كل خدمة مع ما يصلها وفق سياستها. بيانات دخول اشتراكك تُرسل إلى مزوّدك فقط، وإلى أجهزتك إذا شغّلت ربط الأجهزة.

## ربط الأجهزة
الربط وManara Sync متوقفان حتى تشغّلهما. ينسخان الاشتراكات والمفضلة وقوائم المشاهدة والمتابعات ومواضع المشاهدة بين أجهزتك داخل شبكة منزلك، ولا يمر شيء عبر خادم لنا. الأجهزة المربوطة بالرمز الحالي (24 رقماً) تشفّر النقل (AES-256)، أما المربوطة برمز قصير قديم فتستخدم النقل القديم غير المشفّر، فأعد ربطها برمز جديد.

## خياراتك
يمكنك حذف أي اشتراك، وإيقاف الترجمة وتحويل الكلام ومزايا الذكاء الاصطناعي والبحث عن الترجمات والربط، وحذف نماذج الذكاء الاصطناعي المنزّلة، أو إزالة البرنامج. في نسخ ويندوز المثبّتة من خارج المتجر تبقى الإعدادات في مجلد المستخدم حتى تحذفها. وتبقى التسجيلات والتنزيلات حتى تحذفها.

## الأطفال
منارة غير موجّه للأطفال. المحتوى يأتي من مزوّدك، ويمكنك قفل المجموعات برقم سري.

## التغييرات والتواصل
نحدّث هذه الصفحة إذا تغيّر سلوك البرنامج. للأسئلة [افتح بلاغاً](https://github.com/alsrssai/manara-player-for-iptv/issues). البلاغات علنية، فلا تكتب فيها بيانات اشتراكك.

</div>
