import 'package:flutter_test/flutter_test.dart';

import 'package:uniqlo_app/main.dart';

void main() {
  testWidgets('UniqloApp renders product list', (WidgetTester tester) async {
    await tester.pumpWidget(const UniqloApp());
    expect(find.text('AIRism Cotton T-Shirt'), findsOneWidget);
  });
}
