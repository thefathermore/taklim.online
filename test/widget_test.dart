import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tiny_streak/app.dart';
import 'package:tiny_streak/core/constants.dart';
import 'package:tiny_streak/core/db/app_database.dart';

void main() {
  testWidgets('TinyStreakApp routes to Onboarding on fresh database',
      (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    await db.getOrCreateSettings();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(db)],
        child: const TinyStreakApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining(AppConstants.appName), findsWidgets);
    expect(find.text('Choose Your Daily Window'), findsOneWidget);

    await db.close();
  });
}
