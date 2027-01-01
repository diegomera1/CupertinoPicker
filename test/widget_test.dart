import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widget/main.dart';

void main() {
  Future<void> roll(WidgetTester t) async {
    await t.tap(find.text('Cambiar fruta'));
    await t.pumpAndSettle();
    await t.drag(find.byType(CupertinoPicker), const Offset(0, -92));
    await t.pumpAndSettle();
  }

  testWidgets('cancel discards an unconfirmed selection', (t) async {
    await t.pumpWidget(const MyApp());
    await roll(t);
    await t.tap(find.text('Cancelar'));
    await t.pumpAndSettle();
    expect(find.text('Manzana'), findsOneWidget);
    expect(find.byType(CupertinoPicker), findsNothing);
  });
  testWidgets('confirmation saves the changed value across reopening', (
    t,
  ) async {
    await t.pumpWidget(const MyApp());
    await roll(t);
    await t.tap(find.text('Listo'));
    await t.pumpAndSettle();
    final selected = t.widget<Text>(find.byKey(const Key('choice'))).data!;
    expect(selected, isNot('Manzana'));
    expect(fruits, contains(selected));
    await t.tap(find.text('Cambiar fruta'));
    await t.pumpAndSettle();
    final picker = t.widget<CupertinoPicker>(find.byType(CupertinoPicker));
    expect(picker.scrollController!.selectedItem, fruits.indexOf(selected));
  });
  testWidgets('a narrow window still exposes both actions', (t) async {
    t.view.physicalSize = const Size(320, 575);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const MyApp());
    await roll(t);
    expect(find.text('Cancelar'), findsOneWidget);
    expect(find.text('Listo'), findsOneWidget);
    expect(t.takeException(), isNull);
  });
}
