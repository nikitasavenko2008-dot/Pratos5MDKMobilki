import 'dart:io';

import '../domain/validators/date_validator.dart';
import '../domain/validators/number_validator.dart';
import '../domain/validators/text_validator.dart';

String askString(String prompt, {String fieldName = 'Поле'}) {
  while (true) {
    stdout.write('$prompt: ');
    final input = stdin.readLineSync();
    final error = validateNonEmpty(input, fieldName: fieldName);
    if (error == null) return input!.trim();
    stdout.writeln('Ошибка: $error. Повторите ввод.');
  }
}

double askPositiveDouble(String prompt, {String fieldName = 'Поле'}) {
  while (true) {
    stdout.write('$prompt: ');
    final input = stdin.readLineSync();
    final error = validatePositiveDouble(input, fieldName: fieldName);
    if (error == null) return double.parse(input!.replaceAll(',', '.').trim());
    stdout.writeln('Ошибка: $error. Повторите ввод.');
  }
}

int askPositiveInt(String prompt, {String fieldName = 'Поле'}) {
  while (true) {
    stdout.write('$prompt: ');
    final input = stdin.readLineSync();
    final error = validatePositiveInt(input, fieldName: fieldName);
    if (error == null) return int.parse(input!.trim());
    stdout.writeln('Ошибка: $error. Повторите ввод.');
  }
}

DateTime askDateTime(String prompt, {String fieldName = 'Дата'}) {
  while (true) {
    stdout.write('$prompt (например 2025-06-15T10:00:00): ');
    final input = stdin.readLineSync();
    final error = validateDateTime(input, fieldName: fieldName);
    if (error == null) return DateTime.parse(input!.trim());
    stdout.writeln('Ошибка: $error. Повторите ввод.');
  }
}
