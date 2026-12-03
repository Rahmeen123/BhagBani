import 'package:baghbani/models/plant.dart';
import 'package:baghbani/providers/auth_scope.dart';
import 'package:baghbani/screens/nursery/browse_plants_screen.dart';
import 'package:baghbani/screens/nursery/buy_plant_screen.dart';
import 'package:baghbani/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/sqlite_test_setup.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => initializeSqliteForTests('buy-plant-screen'));

  testWidgets('Add more plants opens the browse plants screen', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await prepareDatabaseForWidgetTest(tester);
    final controller = AuthController(AuthService());
    final plant = Plant(
      id: 'plant_1',
      nurseryId: 'nursery_1',
      nurseryName: 'Test Nursery',
      name: 'Test Plant',
      scientificName: 'Planta test',
      category: 'Indoor',
      price: 100,
      quantity: 5,
      height: '1 foot',
      description: '',
      images: [],
      createdAt: DateTime(2026),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: AuthScope(
          controller: controller,
          child: BuyPlantScreen(plant: plant),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Add more plants'),
      500,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Add more plants'));
    await tester.pumpAndSettle();

    expect(find.byType(BrowsePlantsScreen), findsOneWidget);
    expect(find.text('Browse Plants'), findsOneWidget);
  });
}
