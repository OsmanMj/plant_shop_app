import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:plant_shop_app/main.dart';
import 'package:plant_shop_app/providers/cart_provider.dart';

void main() {
  testWidgets('App renders DiscoverScreen correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => CartProvider(),
        child: const PlantShopApp(),
      ),
    );

    // Verify that the search bar is present
    expect(find.byIcon(Icons.search), findsOneWidget);
    
    // Verify that the title is present
    expect(find.text('Plant Lover!'), findsOneWidget);
  });
}
