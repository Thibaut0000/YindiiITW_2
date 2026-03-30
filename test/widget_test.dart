import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:yindii_challenge/main.dart';
import 'package:yindii_challenge/providers/cart_provider.dart';

void main() {
  testWidgets('App renders home page', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CartProvider(),
        child: const YindiiApp(),
      ),
    );
    expect(find.text('Yindii'), findsOneWidget);
  });
}
