import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:extests/main.dart'; // ajuste o nome do pacote
import 'package:extests/main.dart' show CounterScreen;

void main() {
  testWidgets('Deve incrementar o contador ao clicar no botão',
      (WidgetTester tester) async {
    // Renderiza o widget
    await tester.pumpWidget(
      const MaterialApp(home: CounterScreen()),
    );

    // Verifica valor inicial
    expect(find.text('0'), findsOneWidget);

    // Clica no FAB
    await tester.tap(find.byKey(const Key('fab_increment')));

    // Atualiza a tela
    await tester.pump();

    // Verifica se incrementou
    expect(find.text('1'), findsOneWidget);
  });
}
