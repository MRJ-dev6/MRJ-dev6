# Hi, I'm Mohamed 👋

<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=17&pause=1200&color=58A6FF&center=true&vCenter=true&width=560&lines=Flutter+developer+in+Cairo;Clean+architecture%2C+Bloc%2C+feature-first;Linux+desktop+and+mobile;13+packages+on+pub.dev" alt="Flutter developer in Cairo. Clean architecture, Bloc, feature-first. Linux desktop and mobile. 13 packages on pub.dev." />

[![Profile views](https://komarev.com/ghpvc/?username=MRJ-dev6&label=profile+views&color=1F6FEB&style=flat)](https://github.com/MRJ-dev6)
[![Website](https://img.shields.io/badge/website-mr--j.work.gd-1F6FEB?style=flat&logo=googlechrome&logoColor=white)](https://mr-j.work.gd/)
[![X](https://img.shields.io/badge/X-MR__J__Mo-111827?style=flat&logo=x&logoColor=white)](https://x.com/MR_J_Mo)
[![Telegram](https://img.shields.io/badge/Telegram-ll__cdz-26A5E4?style=flat&logo=telegram&logoColor=white)](https://t.me/ll_cdz)
[![Instagram](https://img.shields.io/badge/Instagram-ll__cdz-E4405F?style=flat&logo=instagram&logoColor=white)](https://instagram.com/ll_cdz)

I'm a Flutter developer in Cairo. I build mobile apps and Linux desktop apps in Flutter, keep the layers strict, and publish the parts that were hard to write as packages on pub.dev.

```dart
class FlutterDeveloper {
  const FlutterDeveloper({
    this.name = 'Mohamed Alaa',
    this.location = 'Cairo, Egypt',
    this.languages = const ['Arabic', 'English'],
  });

  final String name;
  final String location;
  final List<String> languages;

  static const stack = <String>['Flutter', 'Dart', 'Bloc & Cubit', 'Clean Architecture'];
  static const targets = <String>['mobile', 'Linux desktop'];
  static const published = 13; // packages on pub.dev, MIT

  /// Every feature in its own folder, state in a Cubit, and a check
  /// that fails when someone breaks the layers.
  static const rule = 'Build the player. Then publish the pieces that were hard.';

  void sayHi() => print(
        'Thanks for stopping by. If you want to talk Flutter, or ask about any '
        'of the packages, Telegram is the fastest way to reach me.',
      );
}

void main() => const FlutterDeveloper().sayHi();
```

## 🔧 Technologies & Tools

**Mobile & desktop**

![Flutter](https://img.shields.io/badge/Framework-Flutter-informational?style=flat&logo=flutter&logoColor=white&color=1F6FEB)
![Dart](https://img.shields.io/badge/Code-Dart-informational?style=flat&logo=dart&logoColor=white&color=1F6FEB)
![Linux](https://img.shields.io/badge/OS-Linux_Desktop-informational?style=flat&logo=linux&logoColor=white&color=1F6FEB)
![pub.dev](https://img.shields.io/badge/Registry-pub.dev-informational?style=flat&logo=dart&logoColor=white&color=1F6FEB)

**Architecture & state**

![Clean Architecture](https://img.shields.io/badge/Architecture-Clean_Architecture-informational?style=flat&logo=diagramsdotnet&logoColor=white&color=1F6FEB)
![Bloc & Cubit](https://img.shields.io/badge/State-Bloc_%26_Cubit-informational?style=flat&logo=bloc&logoColor=white&color=1F6FEB)

**Backend & storage**

![Supabase](https://img.shields.io/badge/Backend-Supabase-informational?style=flat&logo=supabase&logoColor=white&color=1F6FEB)
![Firebase](https://img.shields.io/badge/Backend-Firebase-informational?style=flat&logo=firebase&logoColor=white&color=1F6FEB)
![Hive](https://img.shields.io/badge/Storage-Hive-informational?style=flat&logo=hive&logoColor=white&color=1F6FEB)
![SQLite](https://img.shields.io/badge/Storage-SQLite-informational?style=flat&logo=sqlite&logoColor=white&color=1F6FEB)

**Also work in**

![Python](https://img.shields.io/badge/Code-Python-informational?style=flat&logo=python&logoColor=white&color=1F6FEB)
![C++](https://img.shields.io/badge/Code-C++-informational?style=flat&logo=cplusplus&logoColor=white&color=1F6FEB)

**Tools**

![Git](https://img.shields.io/badge/Tools-Git-informational?style=flat&logo=git&logoColor=white&color=1F6FEB)
![VS Code](https://img.shields.io/badge/Tools-VS_Code-informational?style=flat&logo=visualstudiocode&logoColor=white&color=1F6FEB)

## 🌙 آية اليوم · Ayah of the day

<!-- AYAH:START -->
> ﴿وَإِذَا قِيلَ لَهُمْ ءَامِنُوا۟ كَمَآ ءَامَنَ ٱلنَّاسُ قَالُوٓا۟ أَنُؤْمِنُ كَمَآ ءَامَنَ ٱلسُّفَهَآءُ ۗ أَلَآ إِنَّهُمْ هُمُ ٱلسُّفَهَآءُ وَلَٰكِن لَّا يَعْلَمُونَ﴾
>
> **سُورَةُ البَقَرَةِ، الآية ١٣**
>
> [مشاري راشد العفاسي 🎧](https://cdn.islamic.network/quran/audio/128/ar.alafasy/20.mp3) · [اقرأها في المصحف](https://quran.com/2/13)

And when it is said to them, "Believe as the people have believed," they say, "Should we believe as the foolish have believed?" Unquestionably, it is they who are the foolish, but they know [it] not.

<sub>Saheeh International · Al-Baqara 2:13 · updated 2026-12-28</sub>
<!-- AYAH:END -->

## 🗂️ Highlight Projects

### VIBE

**A music player for Linux and mobile.** Not released yet.

It reads your own files, learns how they sound, and keeps the library work out of the way while the music plays. Library and playlists, lyrics, insights worked out from the audio itself (tempo, key, energy, mood), a smart queue that picks the next tracks by how they sound, smart playlists, a theme studio, several visualizer styles, MPRIS controls, and an interface in Arabic and English.

Kayan is the assistant built into the player. Ask in Egyptian Arabic or English and it plays, queues, finds similar tracks and searches the library. It runs on your machine.

The hard parts of that player became six of the packages below.

`Flutter` `Dart` `Bloc` `Clean Architecture` `Linux`

### MADYAN

**An Arabic-first Quran and worship app for the desktop.**

Quran reading and search, tafsir and translation, a Hijri calendar, prayer times with the adhan, a daily wird to keep track of, and an in-app notification centre, with Supabase behind it and Arabic as the first language rather than a translation.

Its Arabic text handling, Quran structure, search scoring, calendar and notifications became the seven packages below.

`Flutter` `Dart` `Bloc` `Supabase` `Arabic UI`

### madyan_packages and vibe_packages

Two repos that hold the packages pulled out of those two apps. Thirteen in total, each one standalone with its own README, tests and example, all MIT.

- [MRJ-dev6/madyan_packages](https://github.com/MRJ-dev6/madyan_packages) (7 packages)
- [MRJ-dev6/vibe_packages](https://github.com/MRJ-dev6/vibe_packages) (6 packages)

### Start-Learning-Clean-Achitecture

[MRJ-dev6/Start-Learning-Clean-Achitecture](https://github.com/MRJ-dev6/Start-Learning-Clean-Achitecture)

My clean architecture learning journey in Flutter, one commit per step: the three layers, resource managers, an MVVM onboarding screen, Dio and Retrofit with code generation, a failure and error handler, repository and use case layers, and app preferences.

### portfolio

[MRJ-dev6/portfolio](https://github.com/MRJ-dev6/portfolio) · [live site](https://mr-j.work.gd/)

The site above, hand written: plain HTML, CSS and a little JavaScript. No framework, no build step.

## 📦 Published packages

**MADYAN** (Arabic text, Quran and worship)

| Package | Version | What it does |
| --- | --- | --- |
| [madyan_quran_structure](https://pub.dev/packages/madyan_quran_structure) | ![v](https://img.shields.io/pub/v/madyan_quran_structure?color=1F6FEB) | The 114 surahs, the 30 juz, hizb quarters, the 604 pages of the Madinah mushaf, and absolute ayah numbers. |
| [madyan_quran_search](https://pub.dev/packages/madyan_quran_search) | ![v](https://img.shields.io/pub/v/madyan_quran_search?color=1F6FEB) | Arabic-aware search scoring: word and phrase relevance after diacritic folding, snippet offsets, and forgiving surah-name matching. |
| [madyan_arabic_normalize](https://pub.dev/packages/madyan_arabic_normalize) | ![v](https://img.shields.io/pub/v/madyan_arabic_normalize?color=1F6FEB) | A comparison key for Arabic text: strips tashkeel and Quranic marks, folds letter variants, and maps a match back to the untouched original for highlighting. |
| [madyan_qf_client](https://pub.dev/packages/madyan_qf_client) | ![v](https://img.shields.io/pub/v/madyan_qf_client?color=1F6FEB) | Quran Foundation tafsir and translation lookups, with proxy-then-direct routing and a 24-hour cache. |
| [madyan_hijri_calendar](https://pub.dev/packages/madyan_hijri_calendar) | ![v](https://img.shields.io/pub/v/madyan_hijri_calendar?color=1F6FEB) | Umm al-Qura Hijri dates from a Gregorian date, Arabic month names, and the day grid of a Hijri month. |
| [madyan_notifications](https://pub.dev/packages/madyan_notifications) | ![v](https://img.shields.io/pub/v/madyan_notifications?color=1F6FEB) | An in-app notification centre: unread badge, read state, a list screen, and a Supabase REST source. |
| [madyan_status_banner](https://pub.dev/packages/madyan_status_banner) | ![v](https://img.shields.io/pub/v/madyan_status_banner?color=1F6FEB) | A banner that stays up for a few seconds, folds into a corner chip, and reopens on tap. |

**VIBE** (audio and Linux desktop)

| Package | Version | What it does |
| --- | --- | --- |
| [vibe_analysis](https://pub.dev/packages/vibe_analysis) | ![v](https://img.shields.io/pub/v/vibe_analysis?color=1F6FEB) | Audio analysis in pure Dart: tempo in BPM, musical key, energy, timbre and a rough mood, from raw PCM samples. No native code. |
| [vibe_ipc](https://pub.dev/packages/vibe_ipc) | ![v](https://img.shields.io/pub/v/vibe_ipc?color=1F6FEB) | Single-instance local IPC over a Unix domain socket, with validated actions, retry-safe ids and start-if-closed. |
| [vibe_limiter](https://pub.dev/packages/vibe_limiter) | ![v](https://img.shields.io/pub/v/vibe_limiter?color=1F6FEB) | A weighted LRU cache, a bounded priority job queue, and a governor that decides how many background workers may run now. |
| [vibe_large_file_downloader](https://pub.dev/packages/vibe_large_file_downloader) | ![v](https://img.shields.io/pub/v/vibe_large_file_downloader?color=1F6FEB) | Downloads large files in chunks with resume, progress and cancel, and checks size and checksum before the file is put in place. |
| [vibe_chat_markdown](https://pub.dev/packages/vibe_chat_markdown) | ![v](https://img.shields.io/pub/v/vibe_chat_markdown?color=1F6FEB) | A safe Markdown reader for chat and AI replies that returns plain data blocks, plus text direction helpers for Arabic mixed with English. |
| [vibe_desktop_shortcut](https://pub.dev/packages/vibe_desktop_shortcut) | ![v](https://img.shields.io/pub/v/vibe_desktop_shortcut?color=1F6FEB) | Registers a system-wide shortcut on KDE Plasma, GNOME and Hyprland, with a conflict check and read-back. |

## 📊 GitHub stats

<p align="center">
  <img width="100%" src="https://github-profile-summary-cards.vercel.app/api/cards/profile-details?username=MRJ-dev6&theme=github_dark" alt="Profile details: commits, repositories and contributions" />
</p>

<p align="center">
  <img width="100%" src="https://streak-stats.demolab.com?user=MRJ-dev6&theme=github-dark-blue&hide_border=true&background=0D1117&ring=1F6FEB&fire=58A6FF&currStreakLabel=58A6FF" alt="Total contributions, current streak and longest streak" />
</p>

## 🤝 Find me

- Site: [mr-j.work.gd](https://mr-j.work.gd/)
- X: [@MR_J_Mo](https://x.com/MR_J_Mo)
- Telegram: [ll_cdz](https://t.me/ll_cdz)
- Instagram: [ll_cdz](https://instagram.com/ll_cdz)

Open to Flutter work and to questions about any of the packages. Telegram is fastest.

<sub>Build the player. Then publish the pieces that were hard.</sub>
