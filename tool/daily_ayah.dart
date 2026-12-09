// Writes today's ayah into README.md, between the two AYAH markers.
//
//   dart tool/daily_ayah.dart
//
// No packages and no API key. The Arabic text and the English translation come
// from api.alquran.cloud, the recitation from cdn.islamic.network. If anything
// fails it exits non-zero and leaves README.md untouched, so a bad day never
// commits a broken section.
import 'dart:convert';
import 'dart:io';

const String readmePath = 'README.md';
const String startMarker = '<!-- AYAH:START -->';
const String endMarker = '<!-- AYAH:END -->';

/// Ayahs in the Quran, from al-Fatiha 1:1 to an-Nas 6:6.
const int totalAyahs = 6236;

/// The day the rotation starts on. Ayah 1 lands on this day, then 2, 3 and so
/// on, so the whole Quran comes round once every 6236 days.
final DateTime firstDay = DateTime.utc(2026, 12, 9);

// Change any of these for another translation, reciter or audio quality.
const String arabicEdition = 'quran-uthmani';
const String translationEdition = 'en.sahih';
const String translationLabel = 'Saheeh International';
const String reciterEdition = 'ar.alafasy';
const String reciterLabel = 'مشاري راشد العفاسي';
const int audioBitrate = 128;

Future<void> main() async {
  final DateTime now = DateTime.now();
  final DateTime today = DateTime.utc(now.year, now.month, now.day);
  final int ayahNumber = today.difference(firstDay).inDays % totalAyahs + 1;

  final HttpClient client = HttpClient();
  client.connectionTimeout = const Duration(seconds: 20);
  try {
    final String body = await _get(
      client,
      'https://api.alquran.cloud/v1/ayah/$ayahNumber'
      '/editions/$arabicEdition,$translationEdition',
    );
    final Map<String, dynamic> decoded = jsonDecode(body) as Map<String, dynamic>;
    if (decoded['code'] != 200) {
      throw StateError('The API answered ${decoded['code']}: ${decoded['data']}');
    }

    final List<dynamic> editions = decoded['data'] as List<dynamic>;
    final Map<String, dynamic> arabic = _edition(editions, arabicEdition);
    final Map<String, dynamic> translation = _edition(editions, translationEdition);
    final Map<String, dynamic> surah = arabic['surah'] as Map<String, dynamic>;

    final String block = _render(
      arabicText: _clean(arabic['text'] as String),
      surahName: surah['name'] as String,
      englishName: surah['englishName'] as String,
      surahNumber: surah['number'] as int,
      numberInSurah: arabic['numberInSurah'] as int,
      translation: _clean(translation['text'] as String),
      ayahNumber: ayahNumber,
      audioUrl: await _audioUrl(client, ayahNumber),
      date: _isoDate(now),
    );

    final File readme = File(readmePath);
    final String original = readme.readAsStringSync();
    final int start = original.indexOf(startMarker);
    final int end = original.indexOf(endMarker);
    if (start < 0 || end < 0 || end < start) {
      stderr.writeln('Could not find $startMarker and $endMarker in $readmePath.');
      exit(1);
    }

    final String updated = original.substring(0, start) +
        startMarker +
        '\n' +
        block +
        '\n' +
        original.substring(end);

    if (updated == original) {
      stdout.writeln("README.md already has today's ayah (${_isoDate(now)}).");
      return;
    }
    readme.writeAsStringSync(updated);
    stdout.writeln('Wrote ${_isoDate(now)}: ayah $ayahNumber.');
  } finally {
    client.close(force: true);
  }
}

/// The block between the markers. Plain Markdown only, so GitHub renders it the
/// same way everywhere.
String _render({
  required String arabicText,
  required String surahName,
  required String englishName,
  required int surahNumber,
  required int numberInSurah,
  required String translation,
  required int ayahNumber,
  required String? audioUrl,
  required String date,
}) {
  final String mushaf = 'https://quran.com/$surahNumber/$numberInSurah';
  final String listen =
      audioUrl == null ? '' : '[$reciterLabel 🎧]($audioUrl) · ';

  return '''
> ﴿$arabicText﴾
>
> **$surahName، الآية ${_arabicDigits(numberInSurah)}**
>
> ${listen}[اقرأها في المصحف]($mushaf)

$translation

<sub>$translationLabel · $englishName $surahNumber:$numberInSurah · updated $date</sub>''';
}

/// Not every reciter is hosted at every bitrate, so take the first one that
/// answers with audio. If none does, the block goes out without the link
/// rather than with a dead one.
Future<String?> _audioUrl(HttpClient client, int ayahNumber) async {
  for (final int bitrate in <int>[audioBitrate, 128, 64, 48].toSet()) {
    final String url = 'https://cdn.islamic.network/quran/audio'
        '/$bitrate/$reciterEdition/$ayahNumber.mp3';
    if (await _isAudio(client, url)) {
      return url;
    }
  }
  stderr.writeln('No audio for $reciterEdition ayah $ayahNumber. Link left out.');
  return null;
}

Future<bool> _isAudio(HttpClient client, String url) async {
  try {
    final HttpClientRequest request = await client.headUrl(Uri.parse(url));
    final HttpClientResponse response = await request.close();
    await response.drain<void>();
    final String type = response.headers.contentType?.mimeType ?? '';
    return response.statusCode == 200 && type.startsWith('audio/');
  } catch (error) {
    return false;
  }
}

Map<String, dynamic> _edition(List<dynamic> editions, String identifier) {
  for (final dynamic item in editions) {
    final Map<String, dynamic> entry = item as Map<String, dynamic>;
    if (entry['edition']['identifier'] == identifier) {
      return entry;
    }
  }
  throw StateError('The API did not return $identifier.');
}

Future<String> _get(HttpClient client, String url) async {
  Object? lastError;
  for (int attempt = 1; attempt <= 3; attempt++) {
    try {
      final HttpClientRequest request = await client.getUrl(Uri.parse(url));
      request.headers.set(HttpHeaders.userAgentHeader, 'MRJ-dev6-profile-readme');
      final HttpClientResponse response = await request.close();
      final String body = await response.transform(utf8.decoder).join();
      if (response.statusCode == 200) {
        return body;
      }
      lastError = HttpException('HTTP ${response.statusCode}');
    } catch (error) {
      lastError = error;
    }
    stderr.writeln('Attempt $attempt failed: $lastError');
    if (attempt < 3) {
      await Future<void>.delayed(const Duration(seconds: 5));
    }
  }
  throw StateError('Could not fetch $url: $lastError');
}

/// The Uthmani text for 1:1 arrives with a byte order mark in front of it, and a
/// few ayahs carry zero-width marks. Strip them so the block starts clean.
String _clean(String text) {
  const List<String> hidden = <String>['\uFEFF', '\u200B', '\u200E', '\u200F'];
  String out = text;
  for (final String mark in hidden) {
    out = out.replaceAll(mark, '');
  }
  return out.trim();
}

const List<String> _western = <String>[
  '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', //
];
const List<String> _eastern = <String>[
  '٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩', //
];

String _arabicDigits(int value) {
  final StringBuffer out = StringBuffer();
  for (final String digit in value.toString().split('')) {
    out.write(_eastern[_western.indexOf(digit)]);
  }
  return out.toString();
}

String _isoDate(DateTime date) {
  final String month = date.month.toString().padLeft(2, '0');
  final String day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}
