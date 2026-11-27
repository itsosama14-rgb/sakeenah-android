# Sakeenah Android — Roadmap

## Product direction
- Platform: Android
- Framework: Flutter
- Primary language: Arabic (RTL)
- Visual identity: Luxury Islamic minimalism
- Palette: Emerald #092F27, gold #C6A45B, ivory #F4EFE3, charcoal #17221F

## Planned modules
1. Foundation, navigation, design system
2. Prayer calculation, location and local notifications
3. Quran text, reader, bookmarks, audio and khatma planner
4. Adhkar and persistent tasbeeh counter
5. Qibla compass and calibration
6. Hijri calendar, worship tracker and mosque finder
7. Islamic assistant with sourced answers
8. Offline QA, Android QA and release builds

## Engineering principles
- Core worship features must work offline wherever feasible.
- Never fabricate prayer times or Quran text.
- Quran content must come from a verified source and be integrity-checked.
- AI answers must cite trusted sources and clearly communicate uncertainty.
- Keep secrets and provider API keys on a secure backend, never in the Android client.
- Clearly distinguish implemented features from placeholders.

## Current status
- [x] Flutter manifest and app entry point
- [x] Emerald/gold light and dark themes
- [x] Arabic RTL navigation shell
- [x] Initial home dashboard layout
- [ ] Prayer calculation and location
- [ ] Adhan and notification scheduling
- [ ] Quran data and reader
- [ ] Adhkar and tasbeeh persistence
- [ ] Qibla sensor integration
- [ ] Calendar and worship tracker
- [ ] AI backend and trusted source retrieval
- [ ] QA and Android release
