import 'package:flutter_test/flutter_test.dart';

import 'package:bite_app/main.dart';

void main() {
  testWidgets('app launches on the onboarding screen', (WidgetTester tester) async {
    await tester.pumpWidget(const BiteApp());
    expect(find.text('Get started'), findsOneWidget);
  });
}
