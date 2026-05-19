# KAL PERFUMES — Imperial Scent Matcher App

A luxurious, high-end mobile experience focused on curated olfactory structures, personal identity quizzes, interactive scent pyramids, and modern digital commerce.

## Key Visual Foundations
- **True Minimalist Dark Fluidity**: Designed with absolute deep tones (`#0F0F0F`), warm light creams, and metallic/muted gold reflections (`#C8A96A`).
- **Olfactory Architecture**: Visually map the Top notes, Heart notes, and Base notes inside stacked glass layers.
- **Cognitive Scent Quiz**: Help clients find their true sensory signifier among 20 premium catalog profiles.

## Project Structure
```text
lib/
├── core/
│   ├── constants/             # App titles, metrics, images
│   ├── di/                    # Dependency injection bindings
│   ├── error/                 # Failure modeling
│   ├── routes/                # GoRouter path definitions
│   ├── theme/                 # GoogleFonts & color palette 
│   └── utils/                 # Visual effects & Backdrop helpers
├── features/
│   ├── auth/                  # Splash & Onboarding slides
│   ├── home/                  # Curated catalog shelves
│   ├── discover/              # Filtering and multi-attribute searches
│   ├── product/               # Olfactory pyramids & size selections
│   ├── cart/                  # Quantities, persistence, and payments
│   ├── wishlist/              # Saved signature products
│   ├── profile/               # Scent profile matches
│   └── quiz/                  # Interactive Matchmaker
└── main.dart                  # Riverpod bootstrapping & shell layout
```

## Running the App on Android (Quick Start)

### Prerequisites
- Install **Flutter SDK (v3.20.0+)** and **Dart SDK (v3.2.0+)**.
- Install **Android Studio** and set up an Android Virtual Device (AVD).

### Commands
1. **Initialize Assets**
   Create a directory at the project root: `assets/images`
   Place your five customized fragrance photographs inside and rename them:
   - `img1.jpg` (Amber gold YSL Libre Intense profile)
   - `img2.jpg` (Butterfly wings Carolina Herrera profile)
   - `img3.jpg` (Green vined Guerlain Muguet profile)
   - `img4.jpg` (Gold corset French Cancan profile)
   - `img5.jpg` (Bust sculpture Lattafa Her Confession profile)

2. **Retrieve Packages**
   ```bash
   flutter pub get
   ```

3. **Verify Health**
   ```bash
   flutter analyze
   ```

4. **Launch Application**
   ```bash
   flutter run
   ```
