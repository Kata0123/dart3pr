import 'dart:io';
import 'dart:math';
import 'package:characters/characters.dart';

enum Mood {
  excited(emoji: '\u{1F60E}', description: 'взволнованный'),
  happy(emoji: '\u{1F60A}', description: 'счастливый'),
  sad(emoji: '\u{1F622}', description: 'грустный'),
  thinking(emoji: '\u{1F914}', description: 'задумчивый'),
  party(emoji: '\u{1F973}', description: 'праздничный');

  final String emoji;
  final String description;

  const Mood({required this.emoji, required this.description});
}

void main() {
  stdout.write('Введите ваше имя: ');
  String name = stdin.readLineSync() ?? 'Гость';

  print('\nГенерируем случайное настроение...\n');

  final random = Random();
  final moods = Mood.values;
  final randomMood = moods[random.nextInt(moods.length)];

  final energy = random.nextInt(10) + 1;

  print('Привет, $name! Твое настроение: ${randomMood.emoji} ${randomMood.description} (энергия: $energy/10)');

  final moodCodePoint = randomMood.emoji.runes.first;
  print('Юникод вашего эмодзи: U+${moodCodePoint.toRadixString(16).toUpperCase()}');

  stdout.write('\nХотите просмотреть сложные эмодзи? (yes/no): ');
  String answer = stdin.readLineSync()?.toLowerCase() ?? 'no';

  if (answer == 'да' || answer == 'yes' || answer == 'y') {
    stdout.write('Введите комбинацию эмодзи: ');
    String complexEmoji = stdin.readLineSync() ?? '';

    print('\nАнализ строки "$complexEmoji":');

    int utf16Length = complexEmoji.length;
    int codePointCount = complexEmoji.runes.length;
    int realCharCount = complexEmoji.characters.length;

    print('- 16-битных единиц: $utf16Length');
    print('- Кодовых точек: $codePointCount');
    print('- Реальных символов: $realCharCount');

    print('\nПодробный вывод юникода:');
    int index = 1;
    for (int rune in complexEmoji.runes) {
      String char = String.fromCharCode(rune);
      print('Символ $index: $char → U+${rune.toRadixString(16).toUpperCase()}');
      index++;
    }
  }
}
