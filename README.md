# Talaat Mahmoud — Flutter Developer Portfolio

A complete, professional, responsive portfolio built with **Flutter Web** and deployed on **Netlify**.

🌐 **Live site:** https://talaatprotfolio.netlify.app

---

## ✨ Features

- **8 full sections:** Hero, About, Skills, Projects, Experience, Testimonials, Contact, Footer
- **Fully responsive:** Mobile (<600px) → Tablet (600–1024px) → Desktop (>1024px)
- **Dark premium theme:** Deep dark `#0A0A0F`, Flutter blue `#54C5F8`, purple accents
- **Animated particle background** on hero via CustomPainter
- **Typewriter animation** cycling through developer roles
- **Filterable project grid** with hover lift effects
- **Expandable timeline** for experience & education
- **Contact form** with Formspree integration (mailto fallback)
- **SEO-ready** `index.html` with Open Graph & Twitter meta tags
- **Animated loading screen** while Flutter initializes
- **Back-to-top FAB** that appears on scroll
- **Netlify-ready** with `netlify.toml` and `_redirects`

---

## 🗂️ Architecture

```
lib/
  core/
    constants/
      colors.dart         ← All color tokens
      text_styles.dart    ← All typography (Poppins + Inter)
      dimensions.dart     ← Breakpoints, spacing, radius
    widgets/
      responsive_builder.dart   ← LayoutBuilder wrapper
      animated_section.dart     ← Scroll-reveal animation
      section_title.dart        ← Reusable section header
  data/
    portfolio_data.dart   ← ALL content (update here only!)
  sections/
    nav_bar.dart          ← Desktop + Mobile navigation
    hero_section.dart     ← Animated hero
    about_section.dart    ← Bio, stats, photo
    skills_section.dart   ← Grouped skill chips
    projects_section.dart ← Filterable grid
    timeline_section.dart ← Experience & education
    testimonials_section.dart
    contact_section.dart  ← Form + social links
    footer_section.dart
  main.dart               ← Root app + scroll navigation
```

---

## 📝 Updating Your Content

**All content lives in one file:** `lib/data/portfolio_data.dart`

### Update personal info
```dart
static const String name = 'Talaat Mahmoud';
static const String email = 'talaatmahmoud977@gmail.com';
static const String location = 'Giza, Egypt 🇪🇬';
```

### Add a new project
```dart
ProjectModel(
  id: '7',
  title: 'Your New App',
  description: 'Short description here.',
  techStack: ['Flutter', 'Firebase'],
  githubUrl: 'https://github.com/talaat97/your-repo',
  liveUrl: 'https://your-app.netlify.app',
  category: ProjectCategory.mobile,
  imageAsset: 'assets/images/your_app.png',
),
```

### Add a new experience
```dart
ExperienceModel(
  company: 'Company Name',
  role: 'Flutter Developer',
  period: '2024 – Present',
  type: 'work',  // or 'education'
  logo: '💼',
  points: [
    'What you built or achieved.',
    'Impact or metric.',
  ],
),
```

### Add a project screenshot
1. Drop your image into `assets/images/`
2. Set the `imageAsset` path in `portfolio_data.dart`
3. Flutter will use the icon fallback if the image is missing

---

## 🔌 Enable Contact Form (Formspree)

1. Go to [formspree.io](https://formspree.io) → Create a free form
2. Copy your form ID (e.g. `xabc1234`)
3. In `portfolio_data.dart` update:
```dart
static const String formspreeEndpoint =
    'https://formspree.io/f/xabc1234';  // ← replace
```

Until you do this, the form falls back to opening your email client — which still works fine.

---

## 🚀 Deployment to Netlify

### Option A — Git-based (recommended)

1. Push this project to a GitHub repository
2. Go to [netlify.com](https://netlify.com) → **Add new site → Import from Git**
3. Connect your GitHub repo
4. Settings are already configured via `netlify.toml`:
   - **Build command:** `flutter build web --release`
   - **Publish directory:** `build/web`
5. Click **Deploy site** ✅

### Option B — Manual drag & drop

```powershell
# Build locally
flutter build web --release

# Open Netlify → Sites → drag the build/web folder onto the deploy zone
```

### Option C — Netlify CLI

```powershell
npm install -g netlify-cli
netlify login
flutter build web --release
netlify deploy --prod --dir=build/web
```

---

## 🛠️ Development

```powershell
# Install dependencies
flutter pub get

# Run locally (hot reload)
flutter run -d chrome

# Build for production
flutter build web --release

# Check for issues
flutter analyze
```

---

## 📦 Dependencies

| Package | Purpose |
|---|---|
| `flutter_animate` | Scroll & entrance animations |
| `google_fonts` | Poppins + Inter typography |
| `url_launcher` | Open links, CV download, mailto |
| `animated_text_kit` | Typewriter effect in hero |
| `font_awesome_flutter` | GitHub, LinkedIn, social icons |
| `visibility_detector` | Trigger animations on scroll |
| `http` | Contact form API calls |

---

## ✅ Deployment Checklist

- [ ] Replace `YOUR_FORM_ID` in `portfolio_data.dart` with your Formspree ID
- [ ] Add your real profile photo as `assets/images/profile.png`
- [ ] Add project screenshots to `assets/images/`
- [ ] Update `portfolio_data.dart` with your real LinkedIn URL
- [ ] Update `portfolio_data.dart` with your CV download URL
- [ ] Push to GitHub
- [ ] Connect to Netlify → auto-deploy on every push

---

## 📄 License

MIT © 2025 Talaat Mahmoud
