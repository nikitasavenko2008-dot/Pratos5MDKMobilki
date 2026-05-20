import 'package:savyn_arenda/savyn_arenda.dart';
import 'package:test/test.dart';

void main() {
  group('validateNonEmpty', () {
    test('returns error for null', () {
      expect(validateNonEmpty(null), isNotNull);
    });
    test('returns error for empty string', () {
      expect(validateNonEmpty(''), isNotNull);
    });
    test('returns error for whitespace only', () {
      expect(validateNonEmpty('   '), isNotNull);
    });
    test('returns null for valid text', () {
      expect(validateNonEmpty('Hello'), isNull);
    });
  });

  group('validatePositiveDouble', () {
    test('returns error for null', () {
      expect(validatePositiveDouble(null), isNotNull);
    });
    test('returns error for zero', () {
      expect(validatePositiveDouble('0'), isNotNull);
    });
    test('returns error for negative', () {
      expect(validatePositiveDouble('-10'), isNotNull);
    });
    test('returns error for non-number', () {
      expect(validatePositiveDouble('abc'), isNotNull);
    });
    test('returns null for positive number with comma', () {
      expect(validatePositiveDouble('1500,50'), isNull);
    });
    test('returns null for positive number', () {
      expect(validatePositiveDouble('100'), isNull);
    });
  });

  group('validatePositiveInt', () {
    test('returns error for zero', () {
      expect(validatePositiveInt('0'), isNotNull);
    });
    test('returns null for positive int', () {
      expect(validatePositiveInt('5'), isNull);
    });
  });

  group('validateDateTime', () {
    test('returns error for null', () {
      expect(validateDateTime(null), isNotNull);
    });
    test('returns error for invalid date', () {
      expect(validateDateTime('not-a-date'), isNotNull);
    });
    test('returns null for valid ISO date', () {
      expect(validateDateTime('2025-06-15T10:00:00'), isNull);
    });
  });
}
