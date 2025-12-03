import 'package:flutter_test/flutter_test.dart';
import 'package:extests/main.dart'; 

void main() {
  group('Teste Unitário - Cálculo IMC', () {
    test('Deve calcular o IMC corretamente', () {
      final result = calculateIMC(80, 1.80);
      expect(result, closeTo(24.69, 0.01)); // Este comando aceita pequena variação
    });

    test('Deve lançar erro ao receber valores inválidos', () {
      expect(() => calculateIMC(0, 1.80), throwsArgumentError);
      expect(() => calculateIMC(-5, 1.80), throwsArgumentError);
    });
  });
}
