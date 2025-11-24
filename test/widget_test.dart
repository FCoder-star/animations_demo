// Flutter Animations Demo - Widget Tests
import 'package:flutter_test/flutter_test.dart';

import 'package:animations_demo/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AnimationsDemoApp());

    // Verify that the app title is present.
    expect(find.text('Flutter 自定义动画演示'), findsOneWidget);

    // Verify that the intro card is present.
    expect(find.text('Flutter 动画大全'), findsOneWidget);
  });
}
