// Package smoke test for the tuning_table widget. Replaces the stock Flutter
// counter template test, which never matched this package.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tuning_table/tuning_table.dart';

TuningTableController _makeController() {
  final c = TuningTableController(
    horizontalLabels: <double>[
      0, 1333, 2667, 4000, 5333, 6667, 8000, 9000,
      10667, 12000, 13333, 14667, 16000, 17333, 18887, 20000 //
    ],
    verticalLabels: <double>[98, 85, 75, 50, 25, 12, 1, 0],
  );
  c.setMinMax(
    horizontal: const TuningMinMax(min: 0, max: 20000),
    vertical: const TuningMinMax(min: 0, max: 100),
    data: const TuningMinMax(min: -100, max: 100),
  );
  return c;
}

Future<void> _mount(
  WidgetTester tester,
  TuningTableController controller, {
  TableType tableType = TableType.tune,
}) async {
  tester.view.physicalSize = const Size(1200, 800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    home: Scaffold(
      body: Center(
        child: TuningTable2dView(
          width: 800,
          height: 250,
          horizontalName: 'RPM',
          verticalName: 'TPS',
          controller: controller,
          tableType: tableType,
        ),
      ),
    ),
  ));
  await tester.pump(const Duration(milliseconds: 50));
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  testWidgets('mounts and renders axis names, labels and 16x8 cells',
      (tester) async {
    final controller = _makeController();
    await _mount(tester, controller);
    expect(find.byType(TuningTable2dView), findsOneWidget);
    expect(tester.takeException(), isNull);
    expect(find.text('RPM'), findsOneWidget);
    expect(find.text('TPS'), findsOneWidget);
    expect(find.text('20000'), findsOneWidget);
    expect(find.text('98'), findsOneWidget);
    // 2 axis names + 16 + 8 labels + 128 cells.
    expect(find.byType(Text), findsNWidgets(2 + 16 + 8 + 128));
    expect(controller.dataList.length, 128);
    await _unmount(tester);
  });

  testWidgets('drag selects cells and calculator changes them', (tester) async {
    final controller = _makeController();
    await _mount(tester, controller);
    final center = tester.getCenter(find.byType(TuningTable2dView));
    await tester.dragFrom(center, const Offset(120, 60));
    await tester.pump(const Duration(milliseconds: 50));
    controller.calculator(TuningCalculatorType.step, 10);
    await tester.pump(const Duration(milliseconds: 50));
    final changed = controller.dataList.where((v) => v != 0).toList();
    expect(changed, isNotEmpty);
    expect(changed.length, lessThan(128));
    expect(changed.every((v) => v == 10), isTrue);
    expect(tester.takeException(), isNull);
    await _unmount(tester);
  });

  testWidgets('preview table type mounts', (tester) async {
    final controller = _makeController();
    await _mount(tester, controller, tableType: TableType.preview);
    expect(find.byType(TuningTable2dView), findsOneWidget);
    expect(tester.takeException(), isNull);
    await _unmount(tester);
  });

  test('setDataWithList round-trips through dataList', () {
    final controller = _makeController();
    final values = List<double>.generate(128, (i) => (i % 50).toDouble());
    controller.setDataWithList(values);
    expect(controller.dataList, values);
  });

  test('toggleSettingLabel flips isSettingLabel', () {
    final controller = _makeController();
    expect(controller.isSettingLabel, isFalse);
    controller.toggleSettingLabel();
    expect(controller.isSettingLabel, isTrue);
    controller.toggleSettingLabel();
    expect(controller.isSettingLabel, isFalse);
  });
}
