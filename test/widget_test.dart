import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sweetbite_bakery/main.dart';
import 'package:sweetbite_bakery/products.dart';
import 'package:sweetbite_bakery/store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('cart contents persist between app loads', () async {
    SharedPreferences.setMockInitialValues({});
    final store = await BakeryStore.create();

    await store.addToCart(products.first);

    final restoredStore = await BakeryStore.create();
    expect(restoredStore.cartCount, 1);
    expect(restoredStore.cart.single.product.name, products.first.name);
  });

  testWidgets('theme toggle remains selected when navigating pages', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final store = await BakeryStore.create();
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(SweetBiteApp(store: store));
    await tester.pump();

    expect(find.text('Popular This Week'), findsOneWidget);
    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pump();
    expect(find.byTooltip('Switch to light mode'), findsOneWidget);

    await tester.tap(find.text('About').first);
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('THE HEART BEHIND EVERY BITE'), findsOneWidget);
    expect(find.byTooltip('Switch to light mode'), findsOneWidget);
  });
}
