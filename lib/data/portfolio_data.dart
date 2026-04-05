// lib/data/portfolio_data.dart
// ─────────────────────────────────────────────────────────────────────────────
// ALL portfolio content lives here. Update this file to change content
// without touching any UI code.
// ─────────────────────────────────────────────────────────────────────────────

// ── Models ────────────────────────────────────────────────────────────────────

class ProjectModel {
  final String id;
  final String title;
  final String description;
  final List<String> techStack;
  final String? githubUrl;
  final String? liveUrl;
  final String? playStoreUrl;
  final ProjectCategory category;
  final String imageAsset;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.techStack,
    this.githubUrl,
    this.liveUrl,
    this.playStoreUrl,
    required this.category,
    required this.imageAsset,
  });
}

enum ProjectCategory { all, mobile, web, fullStack }

class SkillModel {
  final String name;
  final String category;
  final String iconPath;

  const SkillModel({
    required this.name,
    required this.category,
    required this.iconPath,
  });
}

class ExperienceModel {
  final String company;
  final String role;
  final String period;
  final String type; // 'work' | 'education' | 'project'
  final String logo;
  final List<String> points;

  const ExperienceModel({
    required this.company,
    required this.role,
    required this.period,
    required this.type,
    required this.logo,
    required this.points,
  });
}

class TestimonialModel {
  final String quote;
  final String name;
  final String role;
  final String company;

  const TestimonialModel({
    required this.quote,
    required this.name,
    required this.role,
    required this.company,
  });
}

class StatModel {
  final String value;
  final String label;

  const StatModel({required this.value, required this.label});
}

class SocialLink {
  final String platform;
  final String url;
  final String icon;

  const SocialLink({
    required this.platform,
    required this.url,
    required this.icon,
  });
}

// ── Data ──────────────────────────────────────────────────────────────────────

class PortfolioData {
  PortfolioData._();

  // ── Personal Info ─────────────────────────────────────────────
  static const String name = 'Talaat Abazaa';
  static const String firstName = 'Talaat';
  static const String lastName = 'Abazaa';
  static const String email = 'talaatabazaa10@gmail.com';
  static const String phone = '+20 111 380 9492';
  static const String location = 'Cairo, Egypt 🇪🇬';
  static const String github = 'https://github.com/talaat97';
  static const String linkedin =
      'https://www.linkedin.com/in/talaat-abazaa-15494a216/';
  static const String facebook = 'https://www.facebook.com/Talaat.abazaa.9/';
  static const String instagram =
      'https://www.instagram.com/tal3t_97?igsh=MXV4bmx2dnh3NWNzbA==';
  static const String xTwitter = 'https://x.com/AbazaaTalaat';
  static const String cvUrl =
      'https://drive.google.com/file/d/1rC4PLLAEJ-zBMASAPN0f6jOQ4334IKIN/view?usp=sharing';

  // Hero typewriter strings
  static const List<String> typewriterStrings = [
    'Flutter Developer',
    'Mobile Developer',
    'Cross-Platform Engineer',
    'Dart Enthusiast',
  ];

  // Short bio (hero section)
  static const String heroBio =
      'Flutter & Dart developer with 3+ years building cross-platform mobile & web apps — '
      'from smooth animations to robust backend integrations.';

  // ── About Section ─────────────────────────────────────────────
  static const String aboutParagraph1 =
      'I\'m Talaat Abazaa, a Flutter developer from Cairo, Egypt with 3+ years of hands-on experience '
      'building and shipping cross-platform mobile applications for Android, iOS, and Web. '
      'I specialize in crafting beautiful, performant apps using Flutter & Dart — '
      'from pixel-perfect UI to robust REST API and Firebase integrations.';

  static const String aboutParagraph2 =
      'I\'ve delivered 9+ production projects spanning e-commerce, healthcare (ICU monitoring), '
      'real-time P2C systems, AI-powered tools, and consumer utilities — including a live client '
      'deployment for a Saudi-based company. I work comfortably across the full stack, '
      'building PHP/MySQL backends and consuming them in Flutter with Dio and GetX or Riverpod.';

  static const String aboutParagraph3 =
      'I believe clean architecture, readable code, and a pixel-perfect UI are not luxuries — '
      'they\'re the baseline for every project I deliver. Eager to contribute in a collaborative '
      'Flutter team and grow into a mid-level mobile engineering role.';

  static const String philosophyQuote =
      '"The best code is the code that the next developer — '
      'or future me — can understand at a glance."';

  // Stats
  static const List<StatModel> stats = [
    StatModel(value: '3+', label: 'Years Experience'),
    StatModel(value: '9+', label: 'Projects Shipped'),
    StatModel(value: '3', label: 'Apps on Stores'),
    StatModel(value: '101%', label: 'Passion'),
  ];

  // Social links
  static const List<SocialLink> socialLinks = [
    SocialLink(platform: 'GitHub', url: github, icon: 'github'),
    SocialLink(platform: 'LinkedIn', url: linkedin, icon: 'linkedin'),
    SocialLink(platform: 'Email', url: 'mailto:$email', icon: 'email'),
  ];

  // ── Skills ────────────────────────────────────────────────────
  static const Map<String, List<SkillModel>> skills = {
    'Mobile': [
      SkillModel(name: 'Flutter', category: 'Mobile', iconPath: 'flutter'),
      SkillModel(name: 'Dart', category: 'Mobile', iconPath: 'dart'),
      SkillModel(name: 'Android', category: 'Mobile', iconPath: 'android'),
      SkillModel(name: 'iOS', category: 'Mobile', iconPath: 'apple'),
    ],
    'State Management': [
      SkillModel(name: 'GetX', category: 'State Management', iconPath: 'getx'),
      SkillModel(
          name: 'BLoC / Cubit', category: 'State Management', iconPath: 'bloc'),
      SkillModel(
          name: 'Riverpod', category: 'State Management', iconPath: 'riverpod'),
      SkillModel(
          name: 'Provider', category: 'State Management', iconPath: 'provider'),
    ],
    'Backend / APIs': [
      SkillModel(name: 'Firebase', category: 'Backend', iconPath: 'firebase'),
      SkillModel(name: 'Supabase', category: 'Backend', iconPath: 'supabase'),
      SkillModel(name: 'REST API', category: 'Backend', iconPath: 'api'),
      SkillModel(name: 'PHP', category: 'Backend', iconPath: 'php'),
      SkillModel(name: 'MySQL', category: 'Backend', iconPath: 'mysql'),
      SkillModel(name: 'Dio', category: 'Backend', iconPath: 'dio'),
    ],
    'Architecture': [
      SkillModel(
          name: 'Clean Architecture',
          category: 'Architecture',
          iconPath: 'clean'),
      SkillModel(name: 'MVVM', category: 'Architecture', iconPath: 'mvvm'),
      SkillModel(name: 'MVC', category: 'Architecture', iconPath: 'mvc'),
      SkillModel(name: 'OOP', category: 'Architecture', iconPath: 'oop'),
      SkillModel(
          name: 'Dependency Injection',
          category: 'Architecture',
          iconPath: 'di'),
    ],
    'Tools': [
      SkillModel(name: 'Git', category: 'Tools', iconPath: 'git'),
      SkillModel(name: 'GitHub', category: 'Tools', iconPath: 'github'),
      SkillModel(name: 'Sourcetree', category: 'Tools', iconPath: 'sourcetree'),
      SkillModel(name: 'Figma', category: 'Tools', iconPath: 'figma'),
      SkillModel(name: 'Postman', category: 'Tools', iconPath: 'postman'),
      SkillModel(name: 'VS Code', category: 'Tools', iconPath: 'vscode'),
      SkillModel(
          name: 'Android Studio', category: 'Tools', iconPath: 'androidstudio'),
    ],
    'Local Storage': [
      SkillModel(name: 'Hive', category: 'Local Storage', iconPath: 'hive'),
      SkillModel(name: 'SQLite', category: 'Local Storage', iconPath: 'sqlite'),
      SkillModel(
          name: 'SharedPreferences',
          category: 'Local Storage',
          iconPath: 'prefs'),
      SkillModel(
          name: 'Secure Storage',
          category: 'Local Storage',
          iconPath: 'secure'),
    ],
    'Web & Other': [
      SkillModel(name: 'Flutter Web', category: 'Web', iconPath: 'web'),
      SkillModel(name: 'HTML / CSS', category: 'Web', iconPath: 'html'),
      SkillModel(name: 'JavaScript', category: 'Web', iconPath: 'js'),
      SkillModel(name: 'SQL', category: 'Web', iconPath: 'sql'),
      SkillModel(name: 'C++', category: 'Web', iconPath: 'cpp'),
    ],
  };

  // ── Projects ──────────────────────────────────────────────────
  static const List<ProjectModel> projects = [
    // 1 ── Sada (newest — 2026)
    ProjectModel(
      id: '1',
      title: 'Sada — AI Voice Task Manager',
      description:
          'P2C AI-powered mobile app that converts voice recordings into organized, structured tasks '
          'with zero typing. Delivers intelligent reminders by automatically scheduling a push '
          'notification or device alarm based on urgency detected in the user\'s voice input.',
      techStack: [
        'Flutter',
        'Riverpod',
        'GoRouter',
        'Dio',
        'Firebase FCM',
        'Clean Architecture',
        'AI Speech Processing',
        'BASS',
      ],
      githubUrl: 'https://github.com/talaat97/Sada',
      playStoreUrl:
          'https://play.google.com/store/apps/details?id=dev.buildkeyz.sada',
      category: ProjectCategory.fullStack,
      imageAsset: 'assets/images/sada.png',
    ),

    // 2 ── Brilliant Elevator (09/2025 – 01/2026)
    ProjectModel(
      id: '2',
      title: 'Brilliant Elevator',
      description:
          'P2C elevator maintenance system with three Flutter apps (Client, Technician, Admin) '
          'connected to a Django REST backend via Dio. Features QR scanning for elevator ID, '
          'real-time repair status tracking, FCM push notifications, and a post-service rating system.',
      techStack: [
        'Flutter',
        'Riverpod',
        'Django REST',
        'Firebase FCM',
        'Dio',
        'QR Scanner'
      ],
      githubUrl: 'https://github.com/talaat97/Brillent_Elevator',
      category: ProjectCategory.fullStack,
      imageAsset: 'assets/images/elevator.png',
    ),

    // 3 ── Souq Al-Khamis (09/2024 – 02/2025)
    ProjectModel(
      id: '3',
      title: 'Souq Al-Khamis',
      description:
          'Full-scale e-commerce ecosystem of three Flutter apps (Customer, Delivery Driver, Admin) '
          'powered by a custom PHP/MySQL REST API with JWT authentication. Features Google Maps '
          'geolocation routing, FCM real-time notifications, and SQLite offline caching.',
      techStack: [
        'Flutter',
        'GetX',
        'PHP',
        'MySQL',
        'Firebase FCM',
        'Google Maps',
        'Dio'
      ],
      githubUrl: 'https://github.com/talaat97/Souq_Al-Khamis',
      category: ProjectCategory.fullStack,
      imageAsset: 'assets/images/souq.png',
    ),

    ProjectModel(
      id: '13',
      title: 'Ahmed & Tasneem — Wedding Invitation',
      description:
          'A romantic digital wedding invitation website built for my brother\'s wedding. '
          'Features elegant animations, event details, and a beautiful responsive design '
          'crafted purely with HTML and CSS.',
      techStack: ['HTML', 'CSS', 'Responsive Design', 'Web Animations'],
      liveUrl: 'https://ahmed-tasneem-romantic-2.netlify.app/',
      category: ProjectCategory.web,
      imageAsset: 'assets/images/wedding.png',
    ),
    ProjectModel(
      id: '14',
      title: 'Sada — Landing Page',
      description:
          'Professional bilingual (Arabic & English) landing page for the Sada AI voice '
          'task manager app. Features a clean hero section, animated feature highlights, '
          'step-by-step how-it-works flow, and direct links to Google Play and App Store.',
      techStack: ['HTML', 'CSS', 'Responsive Design', 'Web Animations'],
      liveUrl: 'https://sada.buildkeyz.dev',
      category: ProjectCategory.web,
      imageAsset: 'assets/images/sada_web.png',
    ),
    // 4 ── VU ICU (Graduation Project — 2024)
    ProjectModel(
      id: '4',
      title: 'VU — ICU Monitoring System',
      description:
          'Graduation project — real-time ICU patient monitoring app for doctors and nurses '
          'integrating ESP32 hardware sensors, computer vision, Firebase Realtime Database, '
          'and a Spring Boot backend with live vitals dashboard and alert notifications.',
      techStack: [
        'Flutter',
        'Firebase',
        'Spring Boot',
        'ESP32',
        'Computer Vision',
        'GetX'
      ],
      githubUrl: 'https://github.com/talaat97/Vu',
      playStoreUrl: 'https://shorturl.at/vWqfe',
      category: ProjectCategory.mobile,
      imageAsset: 'assets/images/vu.png',
    ),

    // 5 ── Daktor (2024)
    ProjectModel(
      id: '5',
      title: 'Daktor — Medical Consultation',
      description:
          'Doctor-matching consultation platform using MVVM architecture and Cubit/BLoC, '
          'featuring specialty-based doctor filtering, secure authentication flow, '
          'and clean architecture separation across data, domain, and presentation layers.',
      techStack: ['Flutter', 'BLoC / Cubit', 'REST API', 'MVVM'],
      githubUrl: 'https://github.com/talaat97/daktor',
      category: ProjectCategory.mobile,
      imageAsset: 'assets/images/daktor.png',
    ),

    // 6 ── Driver Safety (07/2024 – 09/2024)
    ProjectModel(
      id: '6',
      title: 'Driver Safety Monitor',
      description:
          'Real-time driver monitoring app that detects drowsiness and sends SMS alerts '
          'with live GPS coordinates to two pre-configured emergency contacts. '
          'Features built-in Firebase real-time chat connecting the driver with both contacts simultaneously.',
      techStack: ['Flutter', 'Firebase', 'GPS', 'SMS Integration', 'Dart'],
      githubUrl: 'https://github.com/talaat97/Driver_safety',
      category: ProjectCategory.mobile,
      imageAsset: 'assets/images/driver.png',
    ),

    // 7 ── Taskee (2024)
    ProjectModel(
      id: '7',
      title: 'Taskee — Smart Task Scheduler',
      description:
          'Task management app with scheduled push notifications, timezone-aware reminders, '
          'animated staggered UI, and offline SQLite persistence for zero data loss on restart.',
      techStack: ['Flutter', 'GetX', 'sqflite', 'Local Notifications', 'Dart'],
      githubUrl: 'https://github.com/talaat97/Taskee',
      playStoreUrl: 'https://shorturl.at/QZBBR',
      category: ProjectCategory.mobile,
      imageAsset: 'assets/images/taskee.png',
    ),

    // 8 ── Expense Tracker (2024)
    ProjectModel(
      id: '8',
      title: 'Expense Tracker',
      description:
          'Fully responsive personal expense tracking app supporting mobile, tablet, and desktop '
          'with smart portrait/landscape adaptation and automatic dark/light theme syncing. '
          'Tracks spending across categories (Travel, Food, Work) with visual percentage breakdowns.',
      techStack: [
        'Flutter',
        'Responsive UI',
        'Adaptive Theme',
        'Custom Charts'
      ],
      githubUrl: 'https://github.com/talaat97/Expenses_app',
      category: ProjectCategory.mobile,
      imageAsset: 'assets/images/expense.png',
    ),

    // 9 ── Your Kitchen (2023)
    ProjectModel(
      id: '10',
      title: 'Your Kitchen — Meal Discovery',
      description:
          'Meal discovery app that helps you choose recipes based on your preferences, '
          'ingredient availability, and preparation difficulty. Features calorie-based '
          'and vegetarian filters for a fully personalized cooking experience.',
      techStack: ['Flutter', 'Dart', 'Provider', 'Hero Animation'],
      githubUrl: 'https://github.com/talaat97/Your_kitchen',
      category: ProjectCategory.mobile,
      imageAsset: 'assets/images/kitchen.png',
    ),

    ProjectModel(
      id: '11',
      title: 'XO — Tic Tac Toe Game',
      description:
          'Classic Tic Tac Toe game with two modes — play against a friend locally '
          'or challenge the computer powered by a smart algorithm. Think carefully, '
          'the AI does not go easy on you.',
      techStack: ['Flutter', 'Dart', 'Game Algorithm'],
      githubUrl: 'https://github.com/talaat97/XO_game',
      category: ProjectCategory.mobile,
      imageAsset: 'assets/images/xo.png',
    ),

    ProjectModel(
      id: '12',
      title: 'Chat Me — Real-Time Messaging',
      description:
          'Real-time group and private messaging app with Firebase Authentication '
          'for secure login/logout, Firestore-backed message threads, and secure '
          'local token storage — keeping every user\'s session safe.',
      techStack: [
        'Flutter',
        'Dart',
        'Firebase Auth',
        'Firestore',
        'Secure Storage'
      ],
      githubUrl: 'https://github.com/talaat97/Chat_me',
      category: ProjectCategory.mobile,
      imageAsset: 'assets/images/chat.png',
    ),
  ];

  // ── Experience & Education Timeline ───────────────────────────
  // Ordered: newest → oldest
  static const List<ExperienceModel> timeline = [
    // ── WORK ──────────────────────────────────────────────────────

    ExperienceModel(
      company: 'BuildKeyz — Cairo, Egypt',
      role: 'Flutter Developer (Team Project) · Sada',
      period: '02/2026 – Present',
      type: 'work',
      logo: '🎙️',
      points: [
        'Built and published a consumer-facing (P2C) AI-powered mobile app that transforms voice recordings into structured, organized tasks — no typing required.',
        'Integrated AI speech processing to accurately capture and interpret natural spoken language, instantly converting it into actionable task entries displayed in a clean, organized view.',
        'Developed an intelligent reminder engine that automatically decides whether to send a push notification or trigger a device alarm based on task urgency detected in the voice input.',
      ],
    ),

    ExperienceModel(
      company: 'BuildKeyz — Cairo, Egypt',
      role: 'Flutter Developer (Team Project) · Brilliant Elevator',
      period: '09/2025 – 01/2026',
      type: 'work',
      logo: '🛗',
      points: [
        'Architected a multi-app P2C elevator maintenance system with three distinct Flutter apps (Client, Technician, Admin) connected to a Django REST backend via Dio.',
        'Implemented QR code scanning for instant elevator identification, real-time repair status tracking, FCM push notifications for both users and technicians, and a post-service rating system.',
        'Built role-based authentication and workflow routing, reducing task assignment friction between admins and field technicians by an estimated ~40% vs. manual coordination.',
      ],
    ),

    ExperienceModel(
      company: 'El-Mansor Company — Saudi Arabia (Remote)',
      role: 'Flutter Developer (Contract) · Souq Al-Khamis',
      period: '09/2024 – 02/2025',
      type: 'work',
      logo: '🛒',
      points: [
        'Delivered a full-scale e-commerce platform with three Flutter apps (Customer, Delivery Driver, Admin) backed by a custom PHP/MySQL REST API with JWT authentication.',
        'Integrated Google Maps geolocation and polyline routing for delivery address selection and nearest-driver dispatch, consuming all endpoints via Dio with GetX state management.',
        'Translated Figma designs to pixel-accurate responsive Flutter UI across all three apps for phone and tablet screen sizes.',
      ],
    ),

    ExperienceModel(
      company: 'Remote Project',
      role: 'Flutter Developer (Freelance) · Driver Safety',
      period: '07/2024 – 09/2024',
      type: 'work',
      logo: '🚗',
      points: [
        'Built a real-time driver monitoring app that detects drowsiness and triggers emergency alerts when inactivity is detected on the road.',
        'Implemented a dual-contact emergency system — users pre-configure two phone numbers that automatically receive an SMS alert with the driver\'s live GPS location.',
        'Developed a built-in real-time chat connecting the driver with both emergency contacts simultaneously using Firebase Realtime Database.',
      ],
    ),

    ExperienceModel(
      company: 'Matpahak Restaurant — Zagazig, Egypt',
      role: 'Flutter Developer (Freelance)',
      period: '05/2024 – 07/2024',
      type: 'work',
      logo: '🍽️',
      points: [
        'Designed and developed a restaurant menu app for Android and iOS displaying meals with full ingredient breakdowns and preparation steps.',
        'Built dynamic category filtering and search with Provider state management, reducing dish discovery time for customers.',
        'Delivered within a 3-month timeline with zero post-launch critical bugs, resulting in an ongoing client referral relationship.',
      ],
    ),

    ExperienceModel(
      company: 'Faculty of Computer Science — Zagazig University',
      role: 'Mobile App Development Intern',
      period: '07/2023 – 09/2023',
      type: 'work',
      logo: '🎓',
      points: [
        'Completed a supervised internship deepening practical skills in Flutter widget lifecycle, state management patterns, and API integration.',
        'Delivered a mini-project demonstrating multi-screen navigation, form validation, and local data persistence with SharedPreferences.',
      ],
    ),

    // ── EDUCATION ─────────────────────────────────────────────────

    ExperienceModel(
      company: 'Zagazig University — Faculty of Computers & Informatics',
      role: 'B.Sc. Computer Science — Medical Informatics',
      period: '06/2020 – 06/2024',
      type: 'education',
      logo: '🏛️',
      points: [
        'GPA: 3.35 — Grade: B+ (consistent across all semesters).',
        'Graduation Project: VU — ICU Patient Monitoring System using Flutter, Firebase, Spring Boot, and ESP32 hardware integration.',
      ],
    ),

    // ── COURSES & CERTIFICATIONS ──────────────────────────────────

    ExperienceModel(
      company: 'Online Course',
      role:
          'Advanced Flutter Development — E-commerce App (PHP · MySQL · Flutter)',
      period: '10/2024 – 01/2025',
      type: 'education',
      logo: '🚀',
      points: [
        'Built a full e-commerce app end-to-end covering PHP backend, MySQL database design, and Flutter frontend integration.',
      ],
    ),

    ExperienceModel(
      company: 'Online Course',
      role: 'PHP & RESTful API Design',
      period: '08/2024 – 09/2024',
      type: 'education',
      logo: '🔌',
      points: [
        'Learned REST API design principles, PHP backend development, and phpMyAdmin database management.',
      ],
    ),

    ExperienceModel(
      company: 'DEPI — Digital Egyptian Pioneers Initiative',
      role: 'Digital Skills Program',
      period: '08/2024 – 12/2024',
      type: 'education',
      logo: '🇪🇬',
      points: [
        'Completed government-backed digital skills program covering freelancing fundamentals and penetration testing basics.',
      ],
    ),

    ExperienceModel(
      company: 'Udemy',
      role: 'The Complete Flutter Development Bootcamp',
      period: '09/2022 – 02/2023',
      type: 'education',
      logo: '📱',
      points: [
        '60-hour comprehensive Flutter course rated 4.7/5 — covered widgets, state management, Firebase, and app publishing.',
      ],
    ),

    ExperienceModel(
      company: 'Udemy',
      role: 'Mastering Dart & Flutter',
      period: '07/2022 – 09/2022',
      type: 'education',
      logo: '🎯',
      points: [
        'Deep dive into Dart language fundamentals — Data Structures, OOP, and State Management patterns.',
      ],
    ),
  ];

  // ── Testimonials ──────────────────────────────────────────────
  static const List<TestimonialModel> testimonials = [
    TestimonialModel(
      quote:
          'Talaat delivered our e-commerce app ahead of schedule with exceptional '
          'attention to UI detail. His Flutter expertise made the whole process smooth and professional.',
      name: 'Salem A.',
      role: 'Product Owner',
      company: 'Mansour Company',
    ),
    TestimonialModel(
      quote:
          'Working with Talaat on the Taskee platform was a great experience. '
          'He understood our requirements quickly and implemented complex features with clean, maintainable code.',
      name: 'Alaa M.',
      role: 'UI UX developer ',
      company: 'VU',
    ),
    TestimonialModel(
      quote:
          'Talaat has a rare combination of strong technical skills and great communication. '
          'He consistently delivered quality work and was always open to feedback.',
      name: 'Omar H.',
      role: 'Technical Lead',
      company: 'Vu Media',
    ),
  ];

  // ── Contact ───────────────────────────────────────────────────
  static const String formspreeEndpoint = 'https://formspree.io/f/YOUR_FORM_ID';
}
