import 'package:flutter_test/flutter_test.dart';
import 'package:fit_treck_uas/main.dart'; 

void main() {
  testWidgets('FitTrek smoke test', (WidgetTester tester) async {
    // Memanggil class utama kamu
    await tester.pumpWidget(const FitTrekApp());

    // Catatan: Tes ini mungkin tetap gagal saat dijalankan karena
    // memerlukan inisialisasi Firebase, tapi garis merah akan hilang.
    expect(find.byType(FitTrekApp), findsOneWidget);
  });
}