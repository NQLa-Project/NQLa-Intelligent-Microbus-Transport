/* ==========================================================================
   NQLa (نقلة) — Interactive Web Application Script
   Modern Web Guidance compliant: native <dialog> drawer & modals,
   :user-invalid ARIA sync, 3-state color-scheme, accessible tabs,
   and authentic Alexandria bilingual (EN + Egyptian AR) route explorer.
   ========================================================================== */

(() => {
  'use strict';

  /* ------------------------------------------------------------------------
     1. Bilingual Copy Dictionary (EN & Egyptian Colloquial Arabic)
     ------------------------------------------------------------------------ */
  const I18N = {
    en: {
      pageTitle: 'NQLa | نقلة — Intelligent Microbus Platform for Alexandria',
      pageDesc:
        'AI-powered intelligent microbus transportation for Alexandria, Egypt. Live route planning, real-time ride matching, cabin QR pay, and zero in-vehicle hardware.',
      skipLink: 'Skip to main content',
      navServices: 'Services',
      navRoutes: 'Live Routes',
      navAudience: 'Riders & Drivers',
      navEngine: 'AI & Tech',
      navTeam: 'Team',
      ctaGetApp: 'Get Early Access',
      menuLabel: 'Menu',
      closeMenu: 'Close menu',
      langPill: 'En',
      langSwitchAria: 'Switch language to Arabic',
      heroBadge: 'Alexandria, Egypt · Graduation Project 2026–2027',
      heroSecondaryCta: 'Explore Alexandria routes',
      heroStampTop: 'MOVE',
      heroStampAccent: 'SMARTER',
      pauseSlides: 'Pause hero stories',
      playSlides: 'Play hero stories',
      tabRiders: 'Passengers',
      tabDrivers: 'Drivers',
      tabCorridors: 'AI & Routes',
      tabSafety: 'Safety',

      servicesEyebrow: 'Alexandria Mobility Ecosystem',
      servicesTitle: 'One platform, every Alexandria journey',
      servicesLead:
        'Built specifically for how Alexandria actually moves — organizing existing microbus corridors with zero in-vehicle hardware and upfront official fares.',
      s1Title: 'City Corridors',
      s1Desc:
        'Track live microbuses along the Corniche, Abu Qir, El-Mahmoudia, and El-Agami with upfront official tariffs.',
      s1Link1: 'For Passengers',
      s1Link2: 'Explore live corridors',
      s2Title: 'Smart Multi-Transfers',
      s2Desc:
        'Search in Arabic, English, or Franco-Arabic and get clear step-by-step transfer plans with windshield cues.',
      s2Link1: 'Try Route Planner',
      s2Link2: 'See walking transfers',
      s3Title: 'Cabin QR & Voice Pay',
      s3Desc:
        'Scan the cabin QR or enter the 4-digit vehicle code. Drivers hear an instant Egyptian Arabic voice receipt hands-free.',
      s3Link1: 'Try QR Pay Demo',
      s3Link2: 'For Drivers',
      s4Title: 'AI Forecasting & Safety',
      s4Desc:
        'Egyptian Arabic NLP complaint analysis, driver safety scoring, and spatiotemporal demand incentives for dispatchers.',
      s4Link1: 'Explore AI Engine',
      s4Link2: 'For Dispatchers',

      explorerEyebrow: 'Interactive Alexandria Preview',
      explorerTitle: 'Search routes like a local — Arabic, English, or Franco',
      explorerLead:
        'Try typing "ma7atet masr", "sidi gaber", "المنشية", or pick a landmark below to inspect official Increment I corridors, transfer walks, and cabin QR codes.',
      searchLabel: 'Search Alexandria destination or corridor',
      searchPlaceholder: 'Try: ma7atet masr, Sidi Gaber, المنشية, C1...',
      searchClear: 'Clear search',
      mapHeaderTitle: 'Alexandria Live Corridor Topology',
      mapHeaderSub: '4 Core Corridors · OpenStreetMap & PostGIS Architecture',
      mapHint: 'Select any corridor to highlight its path',
      noResultsTitle: 'No matching corridors in the demo dataset',
      noResultsDesc:
        'Try searching Mahatet Masr, Sidi Gaber, El-Mansheya, El-Mandara, Victoria, or El-Agami.',
      resetSearch: 'Show all corridors',
      perRider: 'official fare',
      tryQrBtn: 'Try Cabin QR Pay',
      directBadge: 'Direct line',
      transferBadge: '1 transfer · 5 min walk',
      seatsAvail: 'seats open',
      etaMin: 'min away',

      audienceEyebrow: 'Designed for the Street',
      audienceTitle: 'One system, tailored to every seat on the road',
      audienceLead:
        'From bright Mediterranean sunlight on a driver dashboard to quick one-handed search at a crowded stop.',
      audTabRider: 'For Passengers',
      audTabDriver: 'For Drivers',
      audTabAdmin: 'For Dispatchers',
      riderHeading: 'Stop guessing hand signals and wait times',
      riderCopy:
        'Stand at any Alexandria corridor knowing exactly which microbus reaches your stop, what windshield cue to watch for, and the exact official fare before boarding.',
      riderP1Title: 'Bilingual & Franco-Arabic Search',
      riderP1Desc:
        'Type naturally — "ma7atet masr", "سيدي جابر", or "Mansheya" — and get direct or 1-transfer walking journeys.',
      riderP2Title: '"Waiting at Stop" Proximity Signal',
      riderP2Desc:
        'Tap once to let approaching NQLa drivers on your corridor know a rider is waiting ahead.',
      riderP3Title: 'Zero Change Disputes with Cabin QR',
      riderP3Desc:
        'Pay exact official tariffs via cabin QR or 4-digit vehicle code with automatic cash fallback if signal drops.',
      riderGlassLbl: 'Corniche Line C1 · Live',
      riderGlassVal: 'Arriving in 3 min · 8.00 EGP',

      driverHeading: 'Hands-free shifts with zero hardware installed',
      driverCopy:
        'Mounted on the driver’s own Android phone in high-contrast daylight dark mode, NQLa speaks payments and waiting riders aloud in Egyptian Arabic — eyes stay on the road.',
      driverP1Title: '0 EGP Vehicle Hardware (BR-08)',
      driverP1Desc:
        'No OBD-II boxes, dash terminals, or installation fees — only a smartphone and a printed cabin QR sticker.',
      driverP2Title: 'Spoken Egyptian Arabic Alerts (TTS)',
      driverP2Desc:
        'Queued voice confirmations announce paid fares and nearby waiting riders without touching or reading the screen.',
      driverP3Title: 'Smart Demand Heatmaps & Incentives',
      driverP3Desc:
        'Forecasting highlights underserved Alexandria zones so drivers spend less time idling and earn more steadily.',
      driverGlassLbl: 'Driver Shift · Hands-Free TTS',
      driverGlassVal: '"اتدفع 8 جنيه — كود 0123"',

      adminHeading: 'Real-time visibility for Alexandria transit hubs',
      adminCopy:
        'Built for transit dispatchers and academic evaluators to monitor live GPS telemetry, demand surges, safety scores, and NLP-triaged passenger complaints from one command center.',
      adminP1Title: 'Sub-3s Operations Alerts (BR-07)',
      adminP1Desc:
        'Instant alerts for corridor bottlenecks, wait-time spikes, and driver safety threshold dips.',
      adminP2Title: 'Egyptian & Franco-Arabic NLP Triage (BR-06)',
      adminP2Desc:
        'Automatically classifies colloquial commuter feedback into sentiment, service issues, and urgent safety reports.',
      adminP3Title: 'Simulation & Held-Out Benchmarks',
      adminP3Desc:
        'Replay Alexandria mobility simulations to validate ride-matching wait reductions and incentive efficiency.',

      impactEyebrow: 'Built on Measurable Engineering',
      impactTitle: 'Designed for real Egyptian roads, verified by academic rigor',
      m1Val: '0 EGP',
      m1Lbl: 'Hardware cost per microbus (Smartphone GPS only · BR-08)',
      m2Val: '4 Tracks',
      m2Lbl: 'Parallel Mobile, Geospatial, ML, and Arabic NLP streams',
      m3Val: '100%',
      m3Lbl: 'Open-source stack — zero commercial map or routing fees',
      m4Val: '8 BRs',
      m4Lbl: 'Traceable Business Requirements validated end-to-end',

      safe1Tag: 'BR-05 · SAFETY SCORING',
      safe1Title: 'Continuous Driver Safety Scores',
      safe1Desc:
        'Combines trip telemetry, complaint classification, and driving behavior into transparent safety metrics.',
      safe2Tag: 'BR-06 · LOCAL NLP',
      safe2Title: 'Understands Real Egyptian Speech',
      safe2Desc:
        'Preprocesses Egyptian Arabic and Franco-Arabic passenger feedback so safety issues never slip through.',
      safe3Tag: 'GUARDRAILED AI AGENT',
      safe3Title: 'Verified Retrieval, Never Hallucinated Routes',
      safe3Desc:
        'Our Transportation AI Agent queries verified PostGIS corridors and approved system tools under strict safety guardrails.',
      safe4Tag: 'UPFRONT TARIFFS',
      safe4Title: 'Official Fares Before You Board',
      safe4Desc:
        'Clear official Alexandria tariffs per corridor eliminate negotiation friction and missing coin change.',

      engineEyebrow: 'Platform Architecture',
      engineTitle: 'Six intelligent pillars, zero licensing lock-in',
      engineLead:
        'Every capability from geospatial routing to Arabic NLP runs on battle-tested open-source infrastructure.',
      cap1Title: 'Route & Multi-Transfer Planning',
      cap1Desc:
        'Graph routing over PostGIS spatial topologies combines direct lines and short walks across Alexandria stops.',
      cap2Title: 'Real-Time Ride Matching',
      cap2Desc:
        'Fresh smartphone GPS telemetry ranks nearby corridor microbuses to cut waiting time without vehicle trackers.',
      cap3Title: 'Egyptian & Franco-Arabic NLP',
      cap3Desc:
        'Transformer-based sentiment and complaint classifiers tuned for Alexandrian colloquial text and Arabizi.',
      cap4Title: 'Demand Forecasting & Incentives',
      cap4Desc:
        'Spatiotemporal ML forecasts zone surges by hour and recommends dynamic incentives to rebalance driver supply.',
      cap5Title: 'Driver Safety Scoring',
      cap5Desc:
        'Computes stable per-driver safety scores from operational trips, feedback signals, and anomaly patterns.',
      cap6Title: 'Transportation AI Agent',
      cap6Desc:
        'Tool-calling LLM assistant uniting verified route lookup, demand forecasts, and admin alert summaries.',
      stackTitle: '100% Open-Source Technology Stack',

      teamEyebrow: 'Graduation Project · 2026–2027',
      teamTitle: 'Two coordinated streams, four increments',
      teamLead:
        'Supervised by Prof. Saleh Mesbah in Alexandria, Egypt — executed in 2-week Scrum sprints with strict requirements traceability.',
      streamABadge: 'Stream A — Application & Geospatial Core',
      track1Name: 'Track 1 · Mobile, Website & Admin UI',
      track1Desc:
        'Flutter Passenger & Driver apps, OpenStreetMap rendering, cabin QR & Arabic TTS, Admin Dashboard, and public web portal (nq8la.tech).',
      track2Name: 'Track 2 · Backend, PostGIS & Ride Matching',
      track2Desc:
        'FastAPI gateway, PostgreSQL + PostGIS spatial queries, multi-transfer graph routing, GPS ingestion, and real-time ride matching.',
      streamBBadge: 'Stream B — AI, NLP & Predictive Models',
      track3Name: 'Track 3 · Spatiotemporal ML, Safety & Simulation',
      track3Desc:
        'Demand forecasting models, dynamic driver incentive optimization, driver safety scoring, and synthetic Alexandria mobility simulation.',
      track4Name: 'Track 4 · Egyptian Arabic NLP & AI Agent',
      track4Desc:
        'Colloquial Arabic & Franco-Arabic preprocessing, sentiment/safety classifiers, and guardrailed tool-calling Transportation AI Agent.',

      roadmapHeading: '4-Increment Scrum Roadmap',
      inc1Title: 'Increment I — Alexandria Route & Stop Foundation',
      inc1Status: 'Active Foundation',
      inc2Title: 'Increment II — Live Ride Matching & Egyptian Arabic NLP',
      inc2Status: 'Milestone 2',
      inc3Title: 'Increment III — Demand Forecasting, Incentives & Admin Hub',
      inc3Status: 'Milestone 3',
      inc4Title: 'Increment IV — Transportation AI Agent & Thesis Evaluation',
      inc4Status: 'Milestone 4',

      ctaBadge: 'Launching in Alexandria',
      ctaTitle: 'Be first on board when NQLa launches in Alexandria',
      ctaLead:
        'We are building NQLa openly across 4 engineering increments. Join early access for beta APK builds, driver pilots, or academic demo invites.',
      ctaGithub: 'View on GitHub',
      ctaRoutes: 'Preview Corridors',
      waitlistTitle: 'Request Early Access',
      waitlistSub: 'No spam — just launch milestones and Alexandria beta builds.',
      emailLabel: 'Email address',
      emailHint: 'Example: commuter@alexandria.edu.eg',
      emailPlaceholder: 'you@example.com',
      emailError: 'Enter a valid email address in the format you@example.com.',
      roleLabel: 'I am joining as',
      roleRider: 'Alexandria Passenger / Commuter',
      roleDriver: 'Microbus Driver',
      roleEvaluator: 'Academic Evaluator / Researcher',
      submitBtn: 'Join Early Access',
      formSuccess:
        'You are on the Alexandria early-access list. We will reach out as soon as beta builds open.',

      drawerTitle: 'Navigation',
      drawerThemeLbl: 'Appearance',
      themeSystem: 'System',
      themeLight: 'Light',
      themeDark: 'Dark',
      drawerLangLbl: 'Language',

      modalQrTitle: 'Cabin QR & Voice Receipt Preview',
      modalQrHint: 'Printed on front & back rows inside the microbus',
      modalSeatsLabel: 'Seats',
      modalTotalLabel: 'Official Total',
      modalTtsTitle: 'Driver Phone Speaks Automatically (Hands-Free)',
      modalSpeakBtn: 'Play Arabic Voice Preview',
      modalCloseBtn: 'Done',
      modalPayNote:
        'In Increment I this runs on simulated Test Credits with a 5-second timeout cash fallback (no double-charging).',

      footerDesc:
        'AI-powered intelligent microbus transportation platform built for Alexandria commuters, drivers, and transit operators.',
      footerColPlatform: 'Platform',
      footerColAudiences: 'Built For',
      footerColProject: 'Project',
      footerCopyright: '© 2026–2027 NQLa Team · Alexandria, Egypt',
      footerSupervisor: 'Supervised by Prof. Saleh Mesbah'
    },

    ar: {
      pageTitle: 'نقلة | NQLa — شبكة الميكروباص الذكية في الإسكندرية',
      pageDesc:
        'منصة ميكروباص ذكية بالذكاء الاصطناعي في الإسكندرية. تخطيط خطوط وتحويلات، تتبع لحظي، دفع بكود العربية وتنبيهات صوتية للسواق من غير أي أجهزة إضافية.',
      skipLink: 'انتقل إلى المحتوى الرئيسي',
      navServices: 'الخدمات',
      navRoutes: 'الخطوط المباشرة',
      navAudience: 'الركاب والسواقين',
      navEngine: 'الذكاء والتقنية',
      navTeam: 'الفريق',
      ctaGetApp: 'سجّل للوصول المبكر',
      menuLabel: 'القائمة',
      closeMenu: 'إغلاق القائمة',
      langPill: 'عربي',
      langSwitchAria: 'Switch language to English',
      heroBadge: 'الإسكندرية، مصر · مشروع تخرج 2026–2027',
      heroSecondaryCta: 'استكشف خطوط إسكندرية',
      heroStampTop: 'نقلة',
      heroStampAccent: 'في مشوارك',
      pauseSlides: 'إيقاف العرض التلقائي',
      playSlides: 'تشغيل العرض التلقائي',
      tabRiders: 'الركاب',
      tabDrivers: 'السواقين',
      tabCorridors: 'الخطوط والذكاء',
      tabSafety: 'الأمان',

      servicesEyebrow: 'منظومة تنقل الإسكندرية',
      servicesTitle: 'تطبيق واحد، لكل مشاوير إسكندرية',
      servicesLead:
        'مصمم على مقاس شوارع إسكندرية الحقيقية — ينظّم خطوط الميكروباص الموجودة بالفعل من غير أي أجهزة في العربية وبأجرة رسمية واضحة من الأول.',
      s1Title: 'خطوط المدينة المباشرة',
      s1Desc:
        'تابع الميكروباص وهو جاي على الكورنيش، أبو قير، المحمودية، والعجمي واعرف الأجرة الرسمية قبل ما تركب.',
      s1Link1: 'للركاب',
      s1Link2: 'استكشف الخطوط',
      s2Title: 'تحويلات ذكية خطوة بخطوة',
      s2Desc:
        'ابحث بالعامية المصرية أو الفرانكو أو الإنجليزي وخذ أسهل خط وتبديلة مع لوحة العربية اللي تركبها.',
      s2Link1: 'جرّب مخطط الخطوط',
      s2Link2: 'شوف التحويلات والمشي',
      s3Title: 'دفع بالـ QR وتأكيد صوتي',
      s3Desc:
        'امسح الـ QR أو اكتب كود العربية من 4 أرقام، والسواق يسمع تأكيد الدفع بالصوت وهو مركز على الطريق.',
      s3Link1: 'جرّب الدفع بالـ QR',
      s3Link2: 'للسواقين',
      s4Title: 'ذكاء اصطناعي وأمان أعلى',
      s4Desc:
        'فهم شكاوى الركاب بالعامية والفرانكو، تقييم أمان مستمر للسواقين، وتوقع ذكي للزحمة وحوافز للخطوط.',
      s4Link1: 'استكشف محرك الذكاء',
      s4Link2: 'للوحة الإدارة',

      explorerEyebrow: 'معاينة تفاعلية لخطوط إسكندرية',
      explorerTitle: 'ابحث عن مشوارك زي أهل إسكندرية — عربي أو فرانكو',
      explorerLead:
        'جرّب تكتب «محطة مصر» أو «سيدي جابر» أو «ma7atet masr» أو اختار منطقة عشان تشوف الخطوط الرسمية، التحويلات، وكود العربية.',
      searchLabel: 'ابحث عن وجهتك أو خطك في الإسكندرية',
      searchPlaceholder: 'جرّب: محطة مصر، سيدي جابر، ma7atet masr، C1...',
      searchClear: 'مسح البحث',
      mapHeaderTitle: 'خريطة محاور الإسكندرية الأساسية',
      mapHeaderSub: '4 خطوط تجريبية أساسية · OpenStreetMap + PostGIS',
      mapHint: 'اضغط على أي خط عشان تشوف مساره على الخريطة',
      noResultsTitle: 'مفيش خطوط مطابقة في البيانات التجريبية',
      noResultsDesc:
        'جرّب تبحث عن محطة مصر، سيدي جابر، المنشية، المندرة، فيكتوريا، أو العجمي.',
      resetSearch: 'اعرض كل الخطوط',
      perRider: 'أجرة رسمية',
      tryQrBtn: 'جرّب كود الدفع QR',
      directBadge: 'خط مباشر',
      transferBadge: 'تحويلة واحدة · 5 دقايق مشي',
      seatsAvail: 'أماكن فاضية',
      etaMin: 'دقايق للوصول',

      audienceEyebrow: 'مصمم للشارع الحقيقي',
      audienceTitle: 'منظومة واحدة، متفصلة لكل دور على الطريق',
      audienceLead:
        'من شاشة عالية التباين للسواق في شمس الكورنيش لبحث سريع بإيد واحدة وانت واقف مستني عربيتك.',
      audTabRider: 'للركاب',
      audTabDriver: 'للسواقين',
      audTabAdmin: 'للإدارة والتشغيل',
      riderHeading: 'وداعاً لتخمين الإشارات والوقفة الطويلة',
      riderCopy:
        'اقف على أي محور في إسكندرية وانت عارف بالظبط أنهي ميكروباص رايح وجهتك، إيه اللوحة اللي تبص عليها، والأجرة الرسمية قبل ما تطلع.',
      riderP1Title: 'بحث بالعامية المصرية والفرانكو',
      riderP1Desc:
        'اكتب بطبيعتك — «محطة مصر»، «ma7atet masr»، أو «المنشية» — وخذ مسار مباشر أو بتحويلة ومشي واضح.',
      riderP2Title: 'زر «أنا مستني هنا» للسواقين القريبين',
      riderP2Desc:
        'بضغطة واحدة نبه السواقين اللي جايين على خطك إن في راكب مستني قدامهم على الطريق.',
      riderP3Title: 'من غير خناقات فكة مع كود العربية',
      riderP3Desc:
        'ادفع الأجرة بالملّي عبر QR أو كود من 4 أرقام، ولو الشبكة فصلت بيتحول تلقائي لكاش من غير خصم مزدوج.',
      riderGlassLbl: 'خط الكورنيش C1 · مباشر',
      riderGlassVal: 'يوصل خلال 3 دقايق · 8.00 ج.م',

      driverHeading: 'وردية كاملة من غير أجهزة ومن غير تشتيت',
      driverCopy:
        'على موبايل السواق نفسه بوضع ليلي عالي التباين، نقلة بتنطق الدفع والركاب القريبين بالعامية المصرية عشان عينك تفضل على الطريق.',
      driverP1Title: '0 ج.م تكلفة أجهزة في العربية (BR-08)',
      driverP1Desc:
        'مفيش أجهزة تتبع غالية ولا تركيبات — موبايلك الأندرويد وستيكر كود مطبوع جوا العربية وبس.',
      driverP2Title: 'تنبيهات صوتية بالعامية المصرية (TTS)',
      driverP2Desc:
        'التطبيق ينطق لك الدفع وتنبيه الركاب اللي قدامك بالترتيب من غير ما تلمس أو تقرأ الشاشة.',
      driverP3Title: 'خرائط طلب ذكية وحوافز للخطوط',
      driverP3Desc:
        'نماذج التوقع بتوضح لك المناطق اللي فيها طلب عالي عشان تقلل الوقفة وتزود دخلك.',
      driverGlassLbl: 'وضع السواق · تأكيد صوتي تلقائي',
      driverGlassVal: '«اتدفع 8 جنيه — كود 0123»',

      adminHeading: 'رؤية لحظية لمحاور ومواقف الإسكندرية',
      adminCopy:
        'لوحة تحكم لمتابعة الأسطول الحي، بؤر الزحمة المتوقعة، تقييمات الأمان، وشكاوى الركاب المصنفة تلقائياً بالذكاء الاصطناعي.',
      adminP1Title: 'تنبيهات تشغيل خلال أقل من 3 ثواني (BR-07)',
      adminP1Desc:
        'إنذارات فورية عند اختناق الخطوط أو ارتفاع أوقات الانتظار أو انخفاض مؤشرات أمان سائق.',
      adminP2Title: 'تحليل الشكاوى بالعامية والفرانكو (BR-06)',
      adminP2Desc:
        'تصنيف تلقائي لمشاعر الركاب وبلاغات الأمان المكتوبة بالعامية المصرية أو الفرانكو.',
      adminP3Title: 'محاكاة حية وتقارير تقييم أكاديمي',
      adminP3Desc:
        'تشغيل سيناريوهات محاكاة للإسكندرية للتحقق من تقليل وقت الانتظار وكفاءة الحوافز.',

      impactEyebrow: 'هندسة مبنية على أرقام حقيقية',
      impactTitle: 'مصممة لشوارع مصر، ومثبتة بمعايير أكاديمية دقيقة',
      m1Val: '0 ج.م',
      m1Lbl: 'تكلفة أجهزة إضافية لكل ميكروباص (موبايل السواق فقط · BR-08)',
      m2Val: '4 مسارات',
      m2Lbl: 'تطوير متوازي للتطبيقات، الخرائط الجغرافية، التعلم الآلي واللغة العربية',
      m3Val: '100%',
      m3Lbl: 'بنية مفتوحة المصدر بالكامل بدون أي رسوم تراخيص خرائط',
      m4Val: '8 متطلبات',
      m4Lbl: 'متطلبات أعمال موثّقة وقابلة للقياس من BR-01 حتى BR-08',

      safe1Tag: 'BR-05 · تقييم الأمان',
      safe1Title: 'تقييم أمان مستمر لكل سائق',
      safe1Desc:
        'يدمج بيانات الرحلات، تصنيف الشكاوى، وأنماط القيادة في مؤشر أمان واضح ومستقر.',
      safe2Tag: 'BR-06 · ذكاء لغوي مصري',
      safe2Title: 'يفهم كلام الركاب زي ما بيتكتب فعلاً',
      safe2Desc:
        'يعالج العامية المصرية والفرانكو عشان أي شكوى أمان توصل وتتصنف فوراً من غير تجاهل.',
      safe3Tag: 'وكيل ذكاء اصطناعي آمن',
      safe3Title: 'بيانات خطوط موثّقة بدون تخمين',
      safe3Desc:
        'وكيل النقل الذكي بيستعلم مباشرة من قاعدة بيانات PostGIS وأدوات النظام المعتمدة بضوابط أمان صارمة.',
      safe4Tag: 'شفافية الأجرة الرسمية',
      safe4Title: 'اعرف أجرتك الرسمية قبل ما تركب',
      safe4Desc:
        'عرض التعريفة الرسمية لكل خط بيمنع الخلافات وبيخلي كل مشوار أهدى للراكب والسواق.',

      engineEyebrow: 'بنية المنصة التقنية',
      engineTitle: 'ست قدرات ذكية، ومفتوحة المصدر 100%',
      engineLead:
        'كل جزء من أول التوجيه الجغرافي لحد معالجة العامية المصرية مبني على تقنيات مفتوحة المصدر بدون تكاليف ترخيص.',
      cap1Title: 'تخطيط الخطوط والتحويلات',
      cap1Desc:
        'خوارزميات توجيه فوق PostGIS تحسب لك أفضل دمج بين خطوط الميكروباص وخطوات المشي في الإسكندرية.',
      cap2Title: 'مطابقة لحظية للرحلات',
      cap2Desc:
        'تتبع GPS مباشر من موبايل السواق لربط الركاب بأقرب ميكروباص وتقليل وقت الانتظار.',
      cap3Title: 'معالجة العامية المصرية والفرانكو',
      cap3Desc:
        'نماذج Transformers مدربة لفهم آراء وشكاوى وبلاغات الأمان بالعامية والفرانكو.',
      cap4Title: 'توقع الطلب وحوافز السائقين',
      cap4Desc:
        'نماذج تعلم آلي تتوقع ذروة الطلب حسب المنطقة والساعة وتقترح حوافز ذكية لموازنة الخطوط.',
      cap5Title: 'نظام تقييم أمان السائق',
      cap5Desc:
        'متابعة جودة الخدمة عبر درجة أمان محدثة باستمرار اعتماداً على الرحلات وبلاغات الركاب.',
      cap6Title: 'وكيل النقل الذكي (AI Agent)',
      cap6Desc:
        'مساعد ذكي يربط نماذج اللغة بأدوات البحث عن الخطوط والتوقعات وتنبيهات الإدارة.',
      stackTitle: 'تقنيات مفتوحة المصدر بدون أي تكلفة ترخيص',

      teamEyebrow: 'مشروع تخرج · 2026–2027',
      teamTitle: 'مساران متكاملان، وأربع مراحل تنفيذ',
      teamLead:
        'تحت إشراف أ.د. صالح مصباح في الإسكندرية — ننفذ المشروع بمنهجية Scrum في سبرينتات كل أسبوعين.',
      streamABadge: 'المسار الأول — التطبيقات والنواة الجغرافية',
      track1Name: 'المسار 1 · تطبيق الموبايل والموقع ولوحة الإدارة',
      track1Desc:
        'تطبيق الركاب والسواقين بـ Flutter، خرائط OpenStreetMap، دفع QR والصوت المصري، لوحة الإدارة والموقع العام.',
      track2Name: 'المسار 2 · الخادم، قاعدة PostGIS ومحرك المطابقة',
      track2Desc:
        'خادم FastAPI، استعلامات PostGIS المكانية، توجيه التحويلات المتعددة، ومطابقة الرحلات الحية.',
      streamBBadge: 'المسار الثاني — الذكاء الاصطناعي واللغة العربية',
      track3Name: 'المسار 3 · التوقعات المكانية، الأمان والمحاكاة',
      track3Desc:
        'توقع الطلب حسب المنطقة والوقت، محرك حوافز السائقين، تقييم الأمان، وبيئة محاكاة حركة الإسكندرية.',
      track4Name: 'المسار 4 · معالجة العامية المصرية ووكيل النقل الذكي',
      track4Desc:
        'معالجة وتصنيف العامية والفرانكو، وبناء وكيل النقل الذكي المرتبط بأدوات المنصة بضوابط أمان.',

      roadmapHeading: 'خارطة الطريق (4 مراحل تنفيذية)',
      inc1Title: 'المرحلة الأولى — قاعدة بيانات وخطوط الإسكندرية',
      inc1Status: 'مرحلة التأسيس النشطة',
      inc2Title: 'المرحلة الثانية — المطابقة الحية والذكاء اللغوي المصري',
      inc2Status: 'المرحلة 2',
      inc3Title: 'المرحلة الثالثة — توقع الطلب، الحوافز ولوحة الإدارة',
      inc3Status: 'المرحلة 3',
      inc4Title: 'المرحلة الرابعة — وكيل النقل الذكي والتقييم النهائي',
      inc4Status: 'المرحلة 4',

      ctaBadge: 'الإطلاق الأول في الإسكندرية',
      ctaTitle: 'خليك من أوائل الناس اللي تجرّب نقلة في إسكندرية',
      ctaLead:
        'بنبني نقلة بشكل مفتوح على 4 مراحل. سجّل بريدك عشان توصلك النسخ التجريبية (Beta APK) أو دعوات التجربة في الإسكندرية.',
      ctaGithub: 'شوف المشروع على GitHub',
      ctaRoutes: 'عاين الخطوط',
      waitlistTitle: 'سجّل للوصول المبكر',
      waitlistSub: 'بدون إزعاج — بس أخبار الإطلاق والنسخة التجريبية.',
      emailLabel: 'البريد الإلكتروني',
      emailHint: 'مثال: commuter@alexandria.edu.eg',
      emailPlaceholder: 'you@example.com',
      emailError: 'من فضلك اكتب بريد إلكتروني صحيح بصيغة you@example.com.',
      roleLabel: 'أنا بسجّل بصفتي',
      roleRider: 'راكب يومي في الإسكندرية',
      roleDriver: 'سائق ميكروباص',
      roleEvaluator: 'مُقيّم أكاديمي / باحث',
      submitBtn: 'سجّلني في القائمة',
      formSuccess:
        'تم تسجيلك بنجاح في قائمة الوصول المبكر بالإسكندرية! هنتواصل معاك أول ما تفتح النسخة التجريبية.',

      drawerTitle: 'القائمة',
      drawerThemeLbl: 'المظهر',
      themeSystem: 'النظام',
      themeLight: 'فاتح',
      themeDark: 'داكن',
      drawerLangLbl: 'اللغة',

      modalQrTitle: 'معاينة دفع QR والتأكيد الصوتي',
      modalQrHint: 'مطبوع في الصف الأمامي والخلفي جوا الميكروباص',
      modalSeatsLabel: 'عدد الكراسي',
      modalTotalLabel: 'الإجمالي الرسمي',
      modalTtsTitle: 'موبايل السواق ينطق التأكيد تلقائياً',
      modalSpeakBtn: 'اسمع تجربة صوت السواق',
      modalCloseBtn: 'تم',
      modalPayNote:
        'في المرحلة الأولى يعمل الدفع برصيد تجريبي محاكي مع التحويل التلقائي للكاش عند انقطاع الشبكة خلال 5 ثواني لمنع أي خصم مزدوج.',

      footerDesc:
        'منصة نقل ميكروباص ذكية مدعومة بالذكاء الاصطناعي مصممة لركاب وسائقي ومشغلي المواصلات في الإسكندرية.',
      footerColPlatform: 'المنصة',
      footerColAudiences: 'مصمم لـ',
      footerColProject: 'المشروع',
      footerCopyright: '© 2026–2027 فريق نقلة · الإسكندرية، مصر',
      footerSupervisor: 'تحت إشراف أ.د. صالح مصباح'
    }
  };

  /* ------------------------------------------------------------------------
     2. Hero Stories Data (4 Interactive Slides)
     ------------------------------------------------------------------------ */
  const HERO_STORIES = [
    {
      id: 'riders',
      ctaHref: '#early-access',
      en: {
        highlight: 'Smart microbuses',
        line2: 'across Alexandria,',
        line3: 'live in your hand',
        sub: 'Real-time corridor visibility, upfront official fares, and Arabic/Franco route planning — built for every daily ride along the Corniche and beyond.',
        cta: 'Get Early Access'
      },
      ar: {
        highlight: 'ميكروباصك',
        line2: 'في إيدك على طول',
        line3: 'في كل شوارع إسكندرية',
        sub: 'تابع عربيتك لحظياً، اعرف الأجرة الرسمية قبل ما تركب، وخطط تحويلاتك بالعامية المصرية أو الفرانكو من غير تخمين.',
        cta: 'سجّل للوصول المبكر'
      }
    },
    {
      id: 'drivers',
      ctaHref: '#audience',
      en: {
        highlight: 'Zero hardware,',
        line2: 'hands-free shifts',
        line3: 'on your own phone',
        sub: 'No OBD trackers or installation costs. NQLa announces paid cabin fares and waiting passengers aloud in Egyptian Arabic so drivers stay focused on the road.',
        cta: 'See Driver Mode'
      },
      ar: {
        highlight: 'من غير أجهزة،',
        line2: 'اشتغل بموبايلك',
        line3: 'وبتنبيهات صوتية واضحة',
        sub: 'صفر تكلفة أجهزة في العربية. نقلة تنطق لك الدفع والركاب اللي مستنيين قدامك بالعامية المصرية وانت مركز في السواقة.',
        cta: 'شوف وضع السواق'
      }
    },
    {
      id: 'corridors',
      ctaHref: '#routes',
      en: {
        highlight: 'Every corridor',
        line2: 'mapped & planned',
        line3: 'in Egyptian Arabic',
        sub: 'From El-Mandara to El-Mansheya and Victoria to Mahatet Masr — PostGIS routing and AI demand forecasting keep Alexandria moving smoothly.',
        cta: 'Explore Live Corridors'
      },
      ar: {
        highlight: 'كل الخطوط',
        line2: 'والتحويلات قدامك',
        line3: 'بالعامية والفرانكو',
        sub: 'من المندرة للمنشية ومن فيكتوريا لمحطة مصر — توجيه PostGIS وتوقع الطلب بالذكاء الاصطناعي بينظموا حركة إسكندرية.',
        cta: 'جرّب مخطط الخطوط'
      }
    },
    {
      id: 'safety',
      ctaHref: '#impact',
      en: {
        highlight: 'Safer commutes',
        line2: 'with transparent fares',
        line3: '& driver safety scores',
        sub: 'Colloquial Arabic NLP triages rider feedback in seconds while continuous safety scoring builds trust for every passenger and driver.',
        cta: 'See Safety Standards'
      },
      ar: {
        highlight: 'مشوار أأمن',
        line2: 'بأجرة رسمية واضحة',
        line3: 'وتقييم أمان مستمر',
        sub: 'معالجة فورية لبلاغات الركاب بالعامية والفرانكو مع تقييم أمان مستمر للسائقين يضمن رحلة مطمئنة كل يوم.',
        cta: 'اعرف معايير الأمان'
      }
    }
  ];

  /* ------------------------------------------------------------------------
     3. Authentic Alexandria Increment I Corridors & Multi-Transfer Fixture
     ------------------------------------------------------------------------ */
  const CORRIDORS = [
    {
      id: 'c1',
      code: 'C1',
      badgeClass: 'route-badge--c1',
      fare: 8,
      etaMin: 3,
      seats: 4,
      vehicleCode: '0123',
      mapPaths: ['path-c1'],
      type: 'direct',
      en: {
        title: 'El-Mandara ↔ El-Mansheya',
        corridor: 'Corniche Coastal Line',
        cue: 'Windshield cue: "الكورنيش — المندرة / المنشية"',
        steps: [
          'Board C1 along the Corniche side toward El-Mansheya',
          'Stops: El-Mandara · San Stefano · Stanley · Sidi Gaber · El-Mansheya'
        ]
      },
      ar: {
        title: 'المندرة ← المنشية',
        corridor: 'خط C1 · طريق الكورنيش',
        cue: 'لوحة العربية: «ميكروباص الكورنيش — المندرة / المنشية»',
        steps: [
          'اركب خط C1 من على الكورنيش اتجاه المنشية',
          'المحطات: المندرة · سان ستيفانو · ستانلي · سيدي جابر · المنشية'
        ]
      },
      aliases: [
        'c1', 'corniche', 'mandara', 'el-mandara', 'mansheya', 'el-mansheya',
        'sidi gaber', 'stanley', 'san stefano', 'raml', 'qaitbay',
        'المندرة', 'المنشية', 'الكورنيش', 'سيدي جابر', 'ستانلي', 'سان ستيفانو',
        'elmandara', 'elmansheya', 'korneesh', 'kornish'
      ]
    },
    {
      id: 'c2',
      code: 'C2',
      badgeClass: 'route-badge--c2',
      fare: 7,
      etaMin: 4,
      seats: 6,
      vehicleCode: '0456',
      mapPaths: ['path-c2'],
      type: 'direct',
      en: {
        title: 'Victoria ↔ Mahatet Masr',
        corridor: 'Abu Qir Street Corridor',
        cue: 'Windshield cue: "أبو قير — محطة مصر / فيكتوريا"',
        steps: [
          'Board C2 on Abu Qir Road toward Mahatet Masr',
          'Stops: Victoria · Gleem · Sidi Gaber Station · Sporting · Mahatet Masr'
        ]
      },
      ar: {
        title: 'فيكتوريا ← محطة مصر',
        corridor: 'خط C2 · شارع أبو قير',
        cue: 'لوحة العربية: «أبو قير — محطة مصر / فيكتوريا»',
        steps: [
          'اركب خط C2 من شارع أبو قير اتجاه محطة مصر',
          'المحطات: فيكتوريا · جليم · محطة سيدي جابر · سبورتنج · محطة مصر'
        ]
      },
      aliases: [
        'c2', 'victoria', 'mahatet masr', 'ma7atet masr', 'abu qir', 'abou kir',
        'sidi gaber', 'sporting', 'gleem', 'train station', 'masr',
        'فيكتوريا', 'محطة مصر', 'ابو قير', 'أبو قير', 'سيدي جابر', 'سبورتنج'
      ]
    },
    {
      id: 'c3',
      code: 'C3',
      badgeClass: 'route-badge--c3',
      fare: 7,
      etaMin: 5,
      seats: 5,
      vehicleCode: '0789',
      mapPaths: ['path-c3'],
      type: 'direct',
      en: {
        title: 'El-Awayed ↔ Mahatet Masr',
        corridor: 'El-Mahmoudia Axis',
        cue: 'Windshield cue: "المحمودية — محطة مصر / العوايد"',
        steps: [
          'Board C3 along El-Mahmoudia Axis toward Downtown',
          'Stops: El-Awayed · Smouha · Moharam Bek · Mahatet Masr'
        ]
      },
      ar: {
        title: 'العوايد ← محطة مصر',
        corridor: 'خط C3 · محور المحمودية',
        cue: 'لوحة العربية: «المحمودية — محطة مصر / العوايد»',
        steps: [
          'اركب خط C3 على محور المحمودية اتجاه محطة مصر',
          'المحطات: العوايد · سموحة · محرم بك · محطة مصر'
        ]
      },
      aliases: [
        'c3', 'awayed', 'el-awayed', 'mahmoudia', 'el-mahmoudia', 'smouha',
        'moharam bek', 'mahatet masr', 'ma7atet masr', 'el3awayed', '3awayed',
        'العوايد', 'المحمودية', 'سموحة', 'محرم بك', 'محطة مصر'
      ]
    },
    {
      id: 'c4',
      code: 'C4',
      badgeClass: 'route-badge--c4',
      fare: 10,
      etaMin: 6,
      seats: 3,
      vehicleCode: '1042',
      mapPaths: ['path-c4'],
      type: 'direct',
      en: {
        title: 'El-Agami ↔ El-Mansheya',
        corridor: 'West Coast Corridor',
        cue: 'Windshield cue: "العجمي — البيطاش / المنشية"',
        steps: [
          'Board C4 from El-Bitash / Hanoville toward El-Mansheya Hub',
          'Stops: El-Agami · El-Bitash · El-Dekheila · El-Wardian · El-Mansheya'
        ]
      },
      ar: {
        title: 'العجمي ← المنشية',
        corridor: 'خط C4 · محور غرب الإسكندرية',
        cue: 'لوحة العربية: «العجمي — البيطاش / المنشية»',
        steps: [
          'اركب خط C4 من البيطاش / الهانوفيل اتجاه موقف المنشية',
          'المحطات: العجمي · البيطاش · الدخيلة · الورديان · المنشية'
        ]
      },
      aliases: [
        'c4', 'agami', 'el-agami', 'el3agamy', '3agamy', 'bitash', 'hanoville',
        'dekheila', 'wardian', 'mansheya', 'el-mansheya',
        'العجمي', 'البيطاش', 'الهانوفيل', 'الدخيلة', 'الورديان', 'المنشية'
      ]
    },
    {
      id: 't1',
      code: 'C2+C1',
      badgeClass: 'route-badge--transfer',
      fare: 15,
      etaMin: 4,
      seats: 5,
      vehicleCode: '0456',
      mapPaths: ['path-c2', 'path-c1'],
      type: 'transfer',
      en: {
        title: 'Victoria → Sidi Gaber → El-Mansheya',
        corridor: 'Smart 1-Transfer Plan · 28 min total',
        cue: 'Tell driver: "على جنب عند سيدي جابر" (Drop off at Sidi Gaber)',
        steps: [
          '1. Ride C2 from Victoria to Sidi Gaber Station (7.00 EGP)',
          '2. Walk 5 min north to the Corniche stop',
          '3. Ride C1 along Corniche to El-Mansheya (8.00 EGP)'
        ]
      },
      ar: {
        title: 'فيكتوريا ← سيدي جابر ← المنشية',
        corridor: 'مسار ذكي بتحويلة واحدة · 28 دقيقة',
        cue: 'قول للسواق: «على جنب عند سيدي جابر»',
        steps: [
          '1. اركب خط C2 من فيكتوريا لمحطة سيدي جابر (7.00 ج.م)',
          '2. امشي 5 دقايق شمال لموقف الكورنيش',
          '3. اركب خط C1 على الكورنيش لحد المنشية (8.00 ج.م)'
        ]
      },
      aliases: [
        'transfer', 'victoria', 'mansheya', 'sidi gaber', 'corniche',
        'تحويلة', 'فيكتوريا', 'سيدي جابر', 'المنشية', 'الكورنيش', 'ma7atet masr'
      ]
    }
  ];

  /* ------------------------------------------------------------------------
     4. Arabic & Franco Normalizer (mirrors mobile-app ArabicNormalizer)
     ------------------------------------------------------------------------ */
  function normalizeQuery(str) {
    return (str || '')
      .toLowerCase()
      .trim()
      .replace(/[أإآ]/g, 'ا')
      .replace(/ة/g, 'ه')
      .replace(/ى/g, 'ي')
      .replace(/[\u064B-\u065F]/g, '')
      .replace(/[٠-٩]/g, (d) => String('٠١٢٣٤٥٦٧٨٩'.indexOf(d)));
  }

  /* ------------------------------------------------------------------------
     5. App State
     ------------------------------------------------------------------------ */
  let currentLang = 'en';
  let activeSlideIndex = 0;
  let heroTimer = null;
  let heroPaused = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  let selectedCorridorId = 'c1';
  let activeQrCorridor = CORRIDORS[0];
  let qrSeats = 1;

  try {
    const savedLang = localStorage.getItem('nqla-lang');
    if (savedLang === 'ar' || savedLang === 'en') {
      currentLang = savedLang;
    }
  } catch {
    // Storage unavailable; continue with default
  }

  /* ------------------------------------------------------------------------
     6. Header Scroll State Observer
     ------------------------------------------------------------------------ */
  const siteHeader = document.getElementById('site-header');
  const heroSentinel = document.getElementById('hero-scroll-sentinel');

  if (siteHeader && heroSentinel) {
    const headerObs = new IntersectionObserver(
      (entries) => {
        const isPastTop = !entries[0].isIntersecting;
        siteHeader.setAttribute('data-scrolled', isPastTop ? 'true' : 'false');
      },
      { threshold: 0 }
    );
    headerObs.observe(heroSentinel);
  }

  /* ------------------------------------------------------------------------
     7. Hero Story Switcher & WCAG Pause/Play Control
     ------------------------------------------------------------------------ */
  const heroStoriesWrap = document.getElementById('hero-stories');
  const heroTabs = Array.from(document.querySelectorAll('.hero-tab'));
  const heroBgs = Array.from(document.querySelectorAll('.hero__slide-bg'));
  const heroHighlightEl = document.getElementById('hero-highlight');
  const heroLine2El = document.getElementById('hero-line-2');
  const heroLine3El = document.getElementById('hero-line-3');
  const heroSubEl = document.getElementById('hero-sub');
  const heroCtaEl = document.getElementById('hero-primary-cta');
  const heroPauseBtn = document.getElementById('hero-pause-btn');

  function renderHeroSlide(index) {
    activeSlideIndex = (index + HERO_STORIES.length) % HERO_STORIES.length;
    const story = HERO_STORIES[activeSlideIndex];
    const copy = story[currentLang];

    if (heroHighlightEl) heroHighlightEl.textContent = copy.highlight;
    if (heroLine2El) heroLine2El.textContent = copy.line2;
    if (heroLine3El) heroLine3El.textContent = copy.line3;
    if (heroSubEl) heroSubEl.textContent = copy.sub;
    if (heroCtaEl) {
      heroCtaEl.textContent = copy.cta;
      heroCtaEl.setAttribute('href', story.ctaHref);
    }

    heroBgs.forEach((bg, idx) => {
      bg.classList.toggle('is-active', idx === activeSlideIndex);
    });

    heroTabs.forEach((tab, idx) => {
      const isSelected = idx === activeSlideIndex;
      tab.setAttribute('aria-selected', String(isSelected));
      tab.toggleAttribute('focusgroupstart', isSelected);
      tab.tabIndex = isSelected ? 0 : -1;
      // Restart progress bar fill animation cleanly
      const fill = tab.querySelector('.hero-tab__fill');
      if (fill) {
        fill.style.animation = 'none';
        void fill.offsetWidth;
        fill.style.animation = '';
      }
    });
  }

  function startHeroAutoplay() {
    clearInterval(heroTimer);
    if (heroPaused) {
      heroStoriesWrap?.setAttribute('data-autoplay', 'paused');
      return;
    }
    heroStoriesWrap?.setAttribute('data-autoplay', 'running');
    heroTimer = setInterval(() => {
      renderHeroSlide(activeSlideIndex + 1);
    }, 6500);
  }

  function updatePauseButton() {
    if (!heroPauseBtn) return;
    const dict = I18N[currentLang];
    heroPauseBtn.setAttribute(
      'aria-label',
      heroPaused ? dict.playSlides : dict.pauseSlides
    );
    const pauseIcon = heroPauseBtn.querySelector('[data-icon="pause"]');
    const playIcon = heroPauseBtn.querySelector('[data-icon="play"]');
    if (pauseIcon) pauseIcon.hidden = heroPaused;
    if (playIcon) playIcon.hidden = !heroPaused;
  }

  heroTabs.forEach((tab, idx) => {
    tab.addEventListener('click', () => {
      renderHeroSlide(idx);
      startHeroAutoplay();
    });
    tab.addEventListener('keydown', (e) => {
      const isRtl = document.documentElement.dir === 'rtl';
      const nextKey = isRtl ? 'ArrowLeft' : 'ArrowRight';
      const prevKey = isRtl ? 'ArrowRight' : 'ArrowLeft';
      if (e.key === nextKey) {
        e.preventDefault();
        const nextIdx = (idx + 1) % heroTabs.length;
        renderHeroSlide(nextIdx);
        heroTabs[nextIdx].focus();
        startHeroAutoplay();
      } else if (e.key === prevKey) {
        e.preventDefault();
        const prevIdx = (idx - 1 + heroTabs.length) % heroTabs.length;
        renderHeroSlide(prevIdx);
        heroTabs[prevIdx].focus();
        startHeroAutoplay();
      } else if (e.key === 'Home') {
        e.preventDefault();
        renderHeroSlide(0);
        heroTabs[0].focus();
        startHeroAutoplay();
      } else if (e.key === 'End') {
        e.preventDefault();
        renderHeroSlide(heroTabs.length - 1);
        heroTabs[heroTabs.length - 1].focus();
        startHeroAutoplay();
      }
    });
  });

  if (heroPauseBtn) {
    heroPauseBtn.addEventListener('click', () => {
      heroPaused = !heroPaused;
      updatePauseButton();
      startHeroAutoplay();
    });
  }

  /* ------------------------------------------------------------------------
     8. Interactive Alexandria Corridor Explorer & Live Map Highlight
     ------------------------------------------------------------------------ */
  const routeSearchInput = document.getElementById('route-search');
  const routeSearchClear = document.getElementById('route-search-clear');
  const routeListEl = document.getElementById('route-list');
  const quickChips = Array.from(document.querySelectorAll('.quick-chip'));
  const mapPaths = Array.from(document.querySelectorAll('.map-corridor'));
  const mapActiveLabel = document.getElementById('map-active-label');

  function highlightMapCorridor(corridor) {
    selectedCorridorId = corridor.id;
    mapPaths.forEach((p) => {
      p.classList.toggle('is-highlighted', corridor.mapPaths.includes(p.id));
    });
    if (mapActiveLabel) {
      const info = corridor[currentLang];
      const currency = currentLang === 'ar' ? 'ج.م' : 'EGP';
      mapActiveLabel.textContent = `${corridor.code} · ${info.title} (${corridor.fare.toFixed(2)} ${currency})`;
    }
  }

  function renderCorridors(query = '') {
    if (!routeListEl) return;
    const dict = I18N[currentLang];
    const norm = normalizeQuery(query);
    const currency = currentLang === 'ar' ? 'ج.م' : 'EGP';

    const matches = norm
      ? CORRIDORS.filter((c) => {
          const hay = normalizeQuery(
            `${c.code} ${c.en.title} ${c.ar.title} ${c.en.corridor} ${c.ar.corridor} ${c.aliases.join(' ')}`
          );
          return hay.includes(norm);
        })
      : CORRIDORS;

    if (routeSearchClear) {
      routeSearchClear.hidden = !query.trim();
    }

    if (matches.length === 0) {
      routeListEl.innerHTML = `
        <div class="route-card" role="status">
          <h3 class="route-card__title">${dict.noResultsTitle}</h3>
          <p class="route-card__cue">${dict.noResultsDesc}</p>
          <div style="margin-block-start: 1rem;">
            <button type="button" class="btn btn--secondary btn--sm" id="reset-search-btn">${dict.resetSearch}</button>
          </div>
        </div>
      `;
      document.getElementById('reset-search-btn')?.addEventListener('click', () => {
        if (routeSearchInput) routeSearchInput.value = '';
        quickChips.forEach((ch) => ch.setAttribute('aria-pressed', 'false'));
        renderCorridors('');
        routeSearchInput?.focus();
      });
      return;
    }

    if (!matches.some((c) => c.id === selectedCorridorId)) {
      selectedCorridorId = matches[0].id;
    }

    const activeCorridor = matches.find((c) => c.id === selectedCorridorId) || matches[0];
    highlightMapCorridor(activeCorridor);

    routeListEl.innerHTML = matches
      .map((c) => {
        const info = c[currentLang];
        const isSelected = c.id === selectedCorridorId;
        const typeChip = c.type === 'transfer' ? dict.transferBadge : dict.directBadge;
        const stepsHtml = info.steps.map((s) => `<span>${s}</span>`).join('');
        return `
          <article class="route-card" data-corridor-id="${c.id}" data-selected="${isSelected}" tabindex="0">
            <div class="route-card__top">
              <div class="route-card__lead">
                <div class="route-badge ${c.badgeClass} ltr-digits" aria-hidden="true">${c.code}</div>
                <div>
                  <h3 class="route-card__title">${info.title}</h3>
                  <p class="route-card__cue">${info.corridor} · ${info.cue}</p>
                </div>
              </div>
              <div class="route-card__fare">
                <div class="route-card__price ltr-digits">${c.fare.toFixed(2)} ${currency}</div>
                <div class="route-card__unit">${dict.perRider}</div>
              </div>
            </div>
            <div class="route-card__steps">${stepsHtml}</div>
            <div class="route-card__divider" aria-hidden="true"></div>
            <div class="route-card__bottom">
              <div class="route-card__chips">
                <span class="chip chip--live">
                  <span class="chip__dot" aria-hidden="true"></span>
                  <span class="ltr-digits">${c.etaMin}</span> ${dict.etaMin}
                </span>
                <span class="chip chip--success">
                  <span class="ltr-digits">${c.seats}</span> ${dict.seatsAvail}
                </span>
                <span class="chip chip--neutral">${typeChip}</span>
              </div>
              <button type="button" class="route-card__qr-btn" data-open-qr="${c.id}">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                  <rect x="3" y="3" width="7" height="7" rx="1"></rect>
                  <rect x="14" y="3" width="7" height="7" rx="1"></rect>
                  <rect x="3" y="14" width="7" height="7" rx="1"></rect>
                  <path d="M14 14h3v3h-3zM20 14v3h-3M14 20h6"></path>
                </svg>
                <span>${dict.tryQrBtn}</span>
              </button>
            </div>
          </article>
        `;
      })
      .join('');

    routeListEl.querySelectorAll('.route-card').forEach((card) => {
      const id = card.getAttribute('data-corridor-id');
      const corridor = CORRIDORS.find((c) => c.id === id);
      if (!corridor) return;

      const selectCard = () => {
        highlightMapCorridor(corridor);
        routeListEl.querySelectorAll('.route-card').forEach((other) => {
          other.setAttribute(
            'data-selected',
            String(other.getAttribute('data-corridor-id') === id)
          );
        });
      };

      card.addEventListener('click', (e) => {
        if (e.target.closest('[data-open-qr]')) return;
        selectCard();
      });

      card.addEventListener('keydown', (e) => {
        if (e.target !== card) return;
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          selectCard();
        }
      });
    });

    routeListEl.querySelectorAll('[data-open-qr]').forEach((btn) => {
      btn.addEventListener('click', () => {
        const id = btn.getAttribute('data-open-qr');
        const corridor = CORRIDORS.find((c) => c.id === id) || CORRIDORS[0];
        openQrModal(corridor);
      });
    });
  }

  if (routeSearchInput) {
    routeSearchInput.addEventListener('input', () => {
      quickChips.forEach((ch) => ch.setAttribute('aria-pressed', 'false'));
      renderCorridors(routeSearchInput.value);
    });
  }

  if (routeSearchClear) {
    routeSearchClear.addEventListener('click', () => {
      if (routeSearchInput) routeSearchInput.value = '';
      quickChips.forEach((ch) => ch.setAttribute('aria-pressed', 'false'));
      renderCorridors('');
      routeSearchInput?.focus();
    });
  }

  quickChips.forEach((chip) => {
    chip.addEventListener('click', () => {
      const isPressed = chip.getAttribute('aria-pressed') === 'true';
      quickChips.forEach((ch) => ch.setAttribute('aria-pressed', 'false'));
      if (isPressed) {
        if (routeSearchInput) routeSearchInput.value = '';
        renderCorridors('');
      } else {
        chip.setAttribute('aria-pressed', 'true');
        const q = chip.getAttribute('data-query') || '';
        if (routeSearchInput) routeSearchInput.value = chip.textContent.trim();
        renderCorridors(q);
      }
    });
  });

  // Allow clicking interactive SVG map corridors
  document.querySelectorAll('[data-map-corridor]').forEach((el) => {
    el.addEventListener('click', () => {
      const id = el.getAttribute('data-map-corridor');
      const corridor = CORRIDORS.find((c) => c.id === id);
      if (!corridor) return;
      if (routeSearchInput) routeSearchInput.value = '';
      quickChips.forEach((ch) => ch.setAttribute('aria-pressed', 'false'));
      selectedCorridorId = corridor.id;
      renderCorridors('');
    });
  });

  /* ------------------------------------------------------------------------
     9. Dual-Audience Accessible Tabs (Passengers / Drivers / Dispatchers)
     ------------------------------------------------------------------------ */
  const audTabs = Array.from(document.querySelectorAll('.audience-tab'));
  const audPanels = Array.from(document.querySelectorAll('.audience-panel'));

  function selectAudienceTab(tabId, shouldFocus = false) {
    audTabs.forEach((tab) => {
      const active = tab.id === tabId;
      tab.setAttribute('aria-selected', String(active));
      tab.toggleAttribute('focusgroupstart', active);
      tab.tabIndex = active ? 0 : -1;
      if (active && shouldFocus) tab.focus();
    });
    audPanels.forEach((panel) => {
      const match = panel.getAttribute('aria-labelledby') === tabId;
      if (match) {
        panel.removeAttribute('hidden');
        panel.tabIndex = 0;
      } else {
        panel.setAttribute('hidden', 'until-found');
        panel.removeAttribute('tabindex');
      }
    });
  }

  audTabs.forEach((tab, idx) => {
    tab.addEventListener('click', () => selectAudienceTab(tab.id));
    tab.addEventListener('keydown', (e) => {
      const isRtl = document.documentElement.dir === 'rtl';
      const nextKey = isRtl ? 'ArrowLeft' : 'ArrowRight';
      const prevKey = isRtl ? 'ArrowRight' : 'ArrowLeft';
      if (e.key === nextKey) {
        e.preventDefault();
        selectAudienceTab(audTabs[(idx + 1) % audTabs.length].id, true);
      } else if (e.key === prevKey) {
        e.preventDefault();
        selectAudienceTab(audTabs[(idx - 1 + audTabs.length) % audTabs.length].id, true);
      } else if (e.key === 'Home') {
        e.preventDefault();
        selectAudienceTab(audTabs[0].id, true);
      } else if (e.key === 'End') {
        e.preventDefault();
        selectAudienceTab(audTabs[audTabs.length - 1].id, true);
      }
    });
  });

  // Keep tabs synced when browser find-in-page reveals hidden="until-found"
  audPanels.forEach((panel) => {
    panel.addEventListener('beforematch', () => {
      const tabId = panel.getAttribute('aria-labelledby');
      if (tabId) selectAudienceTab(tabId);
    });
  });

  // Service card quick links that also activate a specific audience tab
  document.querySelectorAll('[data-activate-tab]').forEach((link) => {
    link.addEventListener('click', () => {
      const targetTab = link.getAttribute('data-activate-tab');
      if (targetTab) selectAudienceTab(targetTab);
    });
  });

  /* ------------------------------------------------------------------------
     10. Native <dialog> Slide-Over Navigation Drawer (Modern Web Guidance)
     ------------------------------------------------------------------------ */
  const drawer = document.getElementById('nav-drawer');
  const drawerOpenBtn = document.getElementById('drawer-open');
  const drawerCloseBtn = document.getElementById('drawer-close');
  const drawerScroller = drawer?.querySelector('.drawer-scroller');
  const drawerSheet = drawer?.querySelector('.drawer-sheet');

  if (drawer && drawerOpenBtn && drawerCloseBtn && drawerScroller && drawerSheet) {
    const openDrawer = async () => {
      drawer.showModal();
      if (!CSS.supports('scroll-initial-target', 'nearest')) {
        drawerScroller.scrollTo({ left: 0, behavior: 'instant' });
        await new Promise((r) =>
          requestAnimationFrame(() => requestAnimationFrame(r))
        );
      }
      drawerScroller.scrollTo({ left: drawerSheet.offsetWidth, behavior: 'auto' });
    };

    const closeDrawer = () => {
      drawerScroller.scrollTo({ left: 0, behavior: 'auto' });
    };

    const onDrawerOpened = () => {
      drawerOpenBtn.setAttribute('aria-expanded', 'true');
    };

    const onDrawerClosed = () => {
      if (drawer.open) drawer.close();
      drawerOpenBtn.setAttribute('aria-expanded', 'false');
    };

    // IntersectionObserver source of truth for open / closed drawer state
    const visibleThreshold = Math.min(0.02, 1 / Math.max(window.innerWidth, 320));
    const drawerObserver = new IntersectionObserver(
      (entries) => {
        const entry = entries.at(-1);
        if (!entry || !drawer.open) return;
        if (entry.intersectionRatio < visibleThreshold) onDrawerClosed();
        if (entry.intersectionRatio >= 0.98) onDrawerOpened();
      },
      { root: drawer, threshold: [visibleThreshold, 0.98] }
    );
    drawerObserver.observe(drawerSheet);

    // Fallback backdrop fade when animation-timeline: scroll() is unavailable
    if (!CSS.supports('animation-timeline: scroll()')) {
      drawerScroller.addEventListener('scroll', () => {
        const ratio = Math.max(0, Math.min(1, drawerScroller.scrollLeft / Math.max(drawerSheet.offsetWidth, 1)));
        drawer.style.setProperty('--drawer-backdrop', String(ratio));
      });
    }

    drawerOpenBtn.addEventListener('click', openDrawer);
    drawerCloseBtn.addEventListener('click', closeDrawer);

    // Light-dismiss when tapping outside the drawer sheet
    drawer.addEventListener('click', (event) => {
      if (!drawerSheet.contains(event.target)) closeDrawer();
    });

    // Animate Escape key close instead of instant pop
    drawer.addEventListener('cancel', (event) => {
      if (event.cancelable) {
        event.preventDefault();
        closeDrawer();
      }
    });

    // Close drawer cleanly when selecting any internal navigation link
    drawer.querySelectorAll('a[href^="#"]').forEach((link) => {
      link.addEventListener('click', () => closeDrawer());
    });
  }

  /* ------------------------------------------------------------------------
     11. Interactive Cabin QR & Voice Receipt Modal (<dialog closedby="any">)
     ------------------------------------------------------------------------ */
  const qrModal = document.getElementById('qr-modal');
  const qrModalClose = document.getElementById('qr-modal-close');
  const qrModalDone = document.getElementById('qr-modal-done');
  const qrRouteNameEl = document.getElementById('qr-route-name');
  const qrVehicleCodeEl = document.getElementById('qr-vehicle-code');
  const qrUriEl = document.getElementById('qr-uri');
  const qrSeatCountEl = document.getElementById('qr-seat-count');
  const qrTotalEl = document.getElementById('qr-total');
  const qrTtsQuoteEl = document.getElementById('qr-tts-quote');
  const qrSeatMinus = document.getElementById('qr-seat-minus');
  const qrSeatPlus = document.getElementById('qr-seat-plus');
  const qrSpeakBtn = document.getElementById('qr-speak-btn');

  // Probe real discrete display transition support (per animate-to-from-top-layer guide)
  let supportsDisplayTransition;
  function canTransitionDisplay() {
    if (supportsDisplayTransition !== undefined) return supportsDisplayTransition;
    if (!window.CSS?.supports?.('transition-behavior', 'allow-discrete') || !document.body) {
      return false;
    }
    const probe = document.createElement('div');
    probe.style.cssText = 'transition: display 1s allow-discrete !important; display: block;';
    document.body.appendChild(probe);
    getComputedStyle(probe).display;
    probe.style.display = 'none';
    supportsDisplayTransition = getComputedStyle(probe).display === 'block';
    probe.remove();
    return supportsDisplayTransition;
  }

  function supportsTopLayerExit() {
    return Boolean(window.CSS?.supports?.('overlay', 'auto') && canTransitionDisplay());
  }

  async function closeTopLayerDialog(dialog) {
    if (!dialog?.open) return;
    if (!supportsTopLayerExit()) {
      dialog.setAttribute('data-closing', '');
      const animations = dialog.getAnimations({ subtree: true });
      if (animations.length > 0) {
        await Promise.race([
          Promise.allSettled(animations.map((a) => a.finished)),
          new Promise((r) => setTimeout(r, 600))
        ]);
      }
      if (!dialog.hasAttribute('data-closing')) return;
      dialog.removeAttribute('data-closing');
    }
    dialog.close();
  }

  function renderQrModalContent() {
    if (!activeQrCorridor) return;
    const info = activeQrCorridor[currentLang];
    const total = activeQrCorridor.fare * qrSeats;
    const currency = currentLang === 'ar' ? 'ج.م' : 'EGP';
    const seatArabic = qrSeats === 1 ? '' : ` (${qrSeats} كراسي)`;
    const ttsLine = `اتدفع ${total} جنيه${seatArabic} — كود ${activeQrCorridor.vehicleCode}`;

    if (qrRouteNameEl) qrRouteNameEl.textContent = `${activeQrCorridor.code} · ${info.title}`;
    if (qrVehicleCodeEl) qrVehicleCodeEl.textContent = activeQrCorridor.vehicleCode;
    if (qrUriEl) qrUriEl.textContent = `nqla://pay?v=${activeQrCorridor.vehicleCode}`;
    if (qrSeatCountEl) qrSeatCountEl.textContent = String(qrSeats);
    if (qrTotalEl) qrTotalEl.textContent = `${total.toFixed(2)} ${currency}`;
    if (qrTtsQuoteEl) qrTtsQuoteEl.textContent = `«${ttsLine}»`;
  }

  function openQrModal(corridor = CORRIDORS[0]) {
    activeQrCorridor = corridor;
    qrSeats = 1;
    renderQrModalContent();
    qrModal?.showModal();
  }

  if (qrModal) {
    qrModalClose?.addEventListener('click', () => closeTopLayerDialog(qrModal));
    qrModalDone?.addEventListener('click', () => closeTopLayerDialog(qrModal));

    // Fallback for browsers without closedby="any" (e.g., Safari)
    if (!('closedBy' in HTMLDialogElement.prototype)) {
      qrModal.addEventListener('click', (event) => {
        if (event.target !== qrModal) return;
        const rect = qrModal.getBoundingClientRect();
        const inside =
          rect.top <= event.clientY &&
          event.clientY <= rect.top + rect.height &&
          rect.left <= event.clientX &&
          event.clientX <= rect.left + rect.width;
        if (!inside) closeTopLayerDialog(qrModal);
      });
    }

    qrModal.addEventListener('cancel', (event) => {
      if (!supportsTopLayerExit()) {
        event.preventDefault();
        closeTopLayerDialog(qrModal);
      }
    });

    qrSeatMinus?.addEventListener('click', () => {
      qrSeats = Math.max(1, qrSeats - 1);
      renderQrModalContent();
    });

    qrSeatPlus?.addEventListener('click', () => {
      qrSeats = Math.min(14, qrSeats + 1);
      renderQrModalContent();
    });

    qrSpeakBtn?.addEventListener('click', () => {
      const total = activeQrCorridor.fare * qrSeats;
      const msg = `اتدفع ${total} جنيه، كود ${activeQrCorridor.vehicleCode.split('').join(' ')}`;
      if ('speechSynthesis' in window) {
        window.speechSynthesis.cancel();
        const utter = new SpeechSynthesisUtterance(msg);
        utter.lang = 'ar-EG';
        utter.rate = 0.96;
        window.speechSynthesis.speak(utter);
      }
    });
  }

  document.querySelectorAll('[data-open-qr-demo]').forEach((btn) => {
    btn.addEventListener('click', () => openQrModal(CORRIDORS[0]));
  });

  /* ------------------------------------------------------------------------
     12. Three-State Color Scheme Override (Modern Web Guidance dark-mode-toggle)
     ------------------------------------------------------------------------ */
  const colorSchemeMeta = document.querySelector('meta[name="color-scheme"]');
  const themeBtns = Array.from(document.querySelectorAll('[data-theme-choice]'));

  function getStoredTheme() {
    try {
      const val = localStorage.getItem('color-scheme');
      return val === 'light' || val === 'dark' ? val : 'system';
    } catch {
      return 'system';
    }
  }

  function applyTheme(choice, persist = true) {
    const metaValue = choice === 'light' || choice === 'dark' ? choice : 'light dark';
    if (colorSchemeMeta) colorSchemeMeta.content = metaValue;

    if (persist) {
      try {
        if (choice === 'light' || choice === 'dark') {
          localStorage.setItem('color-scheme', choice);
        } else {
          localStorage.removeItem('color-scheme');
        }
      } catch {
        // Persistence blocked; visual scheme is already updated
      }
    }

    themeBtns.forEach((btn) => {
      btn.setAttribute('aria-pressed', String(btn.getAttribute('data-theme-choice') === choice));
    });
  }

  themeBtns.forEach((btn) => {
    btn.addEventListener('click', () => {
      applyTheme(btn.getAttribute('data-theme-choice') || 'system', true);
    });
  });

  window.addEventListener('storage', (e) => {
    if (e.key === 'color-scheme') {
      applyTheme(getStoredTheme(), false);
    }
  });

  applyTheme(getStoredTheme(), false);

  /* ------------------------------------------------------------------------
     13. Bilingual Language Switching (EN LTR <-> Egyptian AR RTL)
     ------------------------------------------------------------------------ */
  const langSwitchers = Array.from(document.querySelectorAll('[data-lang-toggle]'));

  function applyLanguage(lang, persist = true) {
    currentLang = lang === 'ar' ? 'ar' : 'en';
    const dict = I18N[currentLang];
    const html = document.documentElement;
    html.lang = currentLang;
    html.dir = currentLang === 'ar' ? 'rtl' : 'ltr';
    document.title = dict.pageTitle;
    document.querySelector('meta[name="description"]')?.setAttribute('content', dict.pageDesc);

    document.querySelectorAll('[data-i18n]').forEach((el) => {
      const key = el.getAttribute('data-i18n');
      if (key && dict[key] !== undefined) {
        el.textContent = dict[key];
      }
    });

    document.querySelectorAll('[data-i18n-placeholder]').forEach((el) => {
      const key = el.getAttribute('data-i18n-placeholder');
      if (key && dict[key] !== undefined) {
        el.setAttribute('placeholder', dict[key]);
      }
    });

    document.querySelectorAll('[data-i18n-aria]').forEach((el) => {
      const key = el.getAttribute('data-i18n-aria');
      if (key && dict[key] !== undefined) {
        el.setAttribute('aria-label', dict[key]);
      }
    });

    renderHeroSlide(activeSlideIndex);
    updatePauseButton();
    renderCorridors(routeSearchInput?.value || '');
    renderQrModalContent();

    if (persist) {
      try {
        localStorage.setItem('nqla-lang', currentLang);
      } catch {
        // Ignore storage error
      }
    }
  }

  langSwitchers.forEach((btn) => {
    btn.addEventListener('click', () => {
      applyLanguage(currentLang === 'en' ? 'ar' : 'en', true);
    });
  });

  /* ------------------------------------------------------------------------
     14. Accessible Early-Access Waitlist Form (:user-invalid + ARIA sync)
     Strictly follows Modern Web Guidance validate-input-after-interaction
     ------------------------------------------------------------------------ */
  const waitlistForm = document.getElementById('waitlist-form');
  const waitlistSuccess = document.getElementById('waitlist-success');

  if (waitlistForm) {
    // Centralized polite live announcer
    const announcer = document.createElement('div');
    announcer.setAttribute('aria-live', 'polite');
    announcer.classList.add('visually-hidden');
    document.body.append(announcer);
    let announceTimer;
    let announcedField;

    const linkError = (el, shown) => {
      const errorId = el.dataset.error;
      if (!errorId) return;
      const ids = (el.getAttribute('aria-describedby') || '')
        .split(/\s+/)
        .filter((id) => id && id !== errorId);
      if (shown) ids.push(errorId);
      if (ids.length) el.setAttribute('aria-describedby', ids.join(' '));
      else el.removeAttribute('aria-describedby');
    };

    const spokenText = (node) => {
      const copy = node.cloneNode(true);
      copy.querySelectorAll('[aria-hidden="true"]').forEach((n) => n.remove());
      copy.querySelectorAll('[role="img"][aria-label]').forEach((n) =>
        n.replaceWith(`${n.getAttribute('aria-label')}: `)
      );
      return copy.textContent.replace(/\s+/g, ' ').trim();
    };

    const announceError = (el) => {
      const err = document.getElementById(el.dataset.error);
      if (!err) return;
      const label = el.labels?.[0] ? `${spokenText(el.labels[0])}: ` : '';
      clearTimeout(announceTimer);
      announcer.textContent = '';
      announcedField = el;
      announceTimer = setTimeout(() => {
        announcer.textContent = label + spokenText(err);
      }, 450);
    };

    const supportsUserInvalid = CSS.supports('selector(:user-invalid)');
    const dirtyState = new WeakMap();
    const flagged = new WeakSet();
    const announced = new WeakSet();

    const syncField = (el, announce = false) => {
      if (!el.matches?.('input, select, textarea')) return;
      const invalid = supportsUserInvalid
        ? el.matches(':user-invalid')
        : el.classList.contains('user-invalid-fallback');

      if (invalid) {
        if (announce && !announced.has(el)) {
          announceError(el);
          announced.add(el);
        }
        el.setAttribute('aria-invalid', 'true');
        linkError(el, true);
        flagged.add(el);
      } else if (flagged.has(el) || el.getAttribute('aria-invalid') !== 'true') {
        el.setAttribute('aria-invalid', 'false');
        linkError(el, false);
        flagged.delete(el);
        announced.delete(el);
        if (announcedField === el) {
          clearTimeout(announceTimer);
          announcer.textContent = '';
        }
      }
    };

    waitlistForm.querySelectorAll('input, select').forEach((el) => {
      el.setAttribute('aria-invalid', 'false');
    });

    if (!supportsUserInvalid) {
      const updateFallback = (el) => {
        const valid = el.validity.valid;
        el.classList.toggle('user-invalid-fallback', !valid);
        el.classList.toggle('user-valid-fallback', valid);
        syncField(el, !valid);
      };
      waitlistForm.addEventListener(
        'blur',
        (e) => {
          const s = dirtyState.get(e.target) || { interacted: false, blurred: false };
          s.blurred = true;
          dirtyState.set(e.target, s);
          if (s.interacted && e.target.checkValidity) updateFallback(e.target);
        },
        true
      );
      waitlistForm.addEventListener('input', (e) => {
        const s = dirtyState.get(e.target) || { interacted: false, blurred: false };
        s.interacted = true;
        dirtyState.set(e.target, s);
        if (s.blurred && e.target.checkValidity) updateFallback(e.target);
      });
      waitlistForm.addEventListener(
        'invalid',
        (e) => {
          dirtyState.set(e.target, { interacted: true, blurred: true });
          updateFallback(e.target);
        },
        true
      );
    } else {
      waitlistForm.addEventListener('blur', (e) => syncField(e.target, true), true);
      waitlistForm.addEventListener('input', (e) => {
        if (e.target.hasAttribute('aria-invalid')) syncField(e.target);
      });
      waitlistForm.addEventListener(
        'invalid',
        (e) => {
          announced.add(e.target);
          syncField(e.target);
        },
        true
      );
    }

    waitlistForm.addEventListener('submit', (e) => {
      e.preventDefault();
      if (!waitlistForm.checkValidity()) {
        const firstInvalid = waitlistForm.querySelector(':invalid');
        firstInvalid?.focus();
        return;
      }
      if (waitlistSuccess) {
        waitlistSuccess.hidden = false;
        announcer.textContent = I18N[currentLang].formSuccess;
      }
      waitlistForm.reset();
      setTimeout(() => {
        waitlistForm.querySelectorAll('input, select').forEach((el) => {
          el.classList.remove('user-invalid-fallback', 'user-valid-fallback');
          syncField(el);
        });
      });
    });
  }

  /* ------------------------------------------------------------------------
     15. Initialize Page
     ------------------------------------------------------------------------ */
  applyLanguage(currentLang, false);
  startHeroAutoplay();
})();
