import 'package:savyn_arenda/savyn_arenda.dart';

void main(List<String> arguments) {
  final db = AppDatabase.inApp();
  try {
    runMenu(db);
  } finally {
    db.close();
  }
}
