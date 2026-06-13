import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('shows iOS login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Iniciar sesion'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
    expect(find.byType(CupertinoTextField), findsNWidgets(2));
  });
}
