String? validateDateTime(String? value, {String fieldName = 'Дата'}) {
  if (value == null || value.trim().isEmpty) {
    return '$fieldName не может быть пустой';
  }
  try {
    DateTime.parse(value.trim());
    return null;
  } on FormatException {
    return 'Некорректный формат $fieldName (ожидается ISO-8601, например 2025-06-15T10:00:00)';
  }
}
