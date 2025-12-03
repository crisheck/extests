import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:extests/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Fluxo completo de login', (WidgetTester tester) async {
    // Inicia o app
    app.main();
    await tester.pumpAndSettle();

    // Abre a tela de login pelo menu
    await tester.tap(find.text('Tela de Login (Teste de Integração)'));
    await tester.pumpAndSettle();

    // Preenche email e senha
    await tester.enterText(
        find.byKey(const Key('emailField')), 'teste@teste.com');
    await tester.enterText(
        find.byKey(const Key('passwordField')), '1234');

    // Pressiona botão
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    // Resultado esperado
    expect(find.text('Bem-vindo!'), findsOneWidget);
  });
}
