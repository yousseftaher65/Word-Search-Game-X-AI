---
trigger: always_on
---

Setup:
- flutter_gen is configured in pubspec.yaml under flutter_gen:.
- Generated file is output to lib/core/utils/app_assets.dart — never move it.
- NEVER reference asset paths as raw strings anywhere in the codebase.
- NEVER use AssetImage('assets/...') or Image.asset('assets/...') with 
  raw strings. Always use the generated Assets class.

pubspec.yaml config:
  flutter_gen:
    output: lib/core/utils/
    line_length: 80
    integrations:
      flutter_svg: true
      lottie: true

Asset Folder Structure:
  assets/
  ├── images/
  │   ├── backgrounds/
  │   └── icons/
  ├── animations/        ← Lottie .json files
  ├── audio/
  └── fonts/

Naming Rules:
- All asset files are snake_case: puzzle_background.png, star_icon.svg
- No spaces, no camelCase, no uppercase in filenames — ever.
- Group by type strictly — never dump files in the root assets/ folder.

Usage after generation:
  BAD:
    Image.asset('assets/images/puzzle_background.png')
    SvgPicture.asset('assets/images/icons/star_icon.svg')

  GOOD:
    Assets.images.backgrounds.puzzleBackground.image()
    Assets.images.icons.starIcon.svg()
    Assets.animations.confetti.lottie()

Re-generation Rule:
- Run `flutter pub run build_runner build` after every new asset is added.
- The generated app_assets.dart file is committed to version control.
- Never manually edit app_assets.dart.