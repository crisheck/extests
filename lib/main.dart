import 'package:flutter/material.dart';


// Função exemplo para testes unitários
double calculateIMC(double weight, double height) {
  if (weight <= 0 || height <= 0) {
    throw ArgumentError("Valores inválidos");
  }
  return weight / (height * height);
}


// Widget 1: CounterScreen (teste de widget)
class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contador')),
      body: Center(
        child: Text(
          '$counter',
          style: const TextStyle(fontSize: 32),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        key: const Key('fab_increment'),
        onPressed: () => setState(() => counter++),
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Widget 2: LoginScreen (teste de integração)
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              key: const Key('emailField'),
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              key: const Key('passwordField'),
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Senha'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              key: const Key('loginButton'),
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: const Text('Entrar'),
            )
          ],
        ),
      ),
    );
  }
}


// Widget 3: HomeScreen (para confirmar login no teste)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(children: [ const Text(
          'Bem-vindo!',
          style: TextStyle(fontSize: 28),
        ),ElevatedButton(onPressed: () => { Navigator.pop(context) }, child: const Text("Voltar"))], mainAxisAlignment: MainAxisAlignment.center,)
      ),
    );
  }
}


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final routes = {
    '/': (context) => const AppMenu(),
    '/counter': (context) => const CounterScreen(),
    '/login': (context) => const LoginScreen(),
    '/home': (context) => const HomeScreen(),
  };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemplos de Testes Flutter',
      routes: routes,
      initialRoute: '/',
    );
  }
}


class AppMenu extends StatelessWidget {
  const AppMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu de Exemplos')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/counter'),
              child: const Text('Tela de Contador (Teste de Widget)'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/login'),
              child: const Text('Tela de Login (Teste de Integração)'),
            ),
          ],
        ),
      ),
    );
  }
}
