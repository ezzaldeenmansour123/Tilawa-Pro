// اختبار دخان لعناصر المصحف الجديدة (2026-12-25): الإطار المزخرف،
// صندوق الترويسة، وميدالية نهاية الآية — عرض فقط دون قاعدة بيانات.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tilawa_pro/main.dart';

void main() {
  testWidgets('MushafFrame + header box + medallion render', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: MushafFrame(
          child: Column(children: [
            MushafHeaderBox('سورة الكهف'),
            AyahMedallion(110, fontSize: 22),
          ]),
        ),
      ),
    ));
    expect(find.text('سورة الكهف'), findsOneWidget);
    expect(find.text('١١٠'), findsOneWidget);
    expect(find.byType(MushafFrame), findsOneWidget);
  });
}
