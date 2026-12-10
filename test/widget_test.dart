import 'package:flutter_test/flutter_test.dart';
import 'package:theorium/app/app.dart';
import 'package:theorium/features/home/presentation/home_screen.dart';
import 'package:theorium/features/theories/presentation/theories_screen.dart';
import 'package:theorium/shared/widgets/app_bottom_bar.dart';

void main() {
  testWidgets('главный экран открывается по умолчанию', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TheoriumApp());
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(AppBottomBar), findsOneWidget);
  });

  testWidgets('нижняя навигация открывает раздел теорий', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TheoriumApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Теории'));
    await tester.pumpAndSettle();

    expect(find.byType(TheoriesScreen), findsOneWidget);
  });
}

