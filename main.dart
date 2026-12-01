import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

const Color tealColor = Color(0xFF6AA6A0);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/recovery': (context) => const RecoveryScreen(),
        '/reset': (context) => const ResetScreen(),
        '/landing': (context) => const LandingScreen(),
        '/ask': (context) => const AskScreen(),
        '/confirmed': (context) => const ConfirmedScreen(),
      },
    );
  }
}



class ShapesBar extends StatelessWidget {
  const ShapesBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(Icons.crop_square, size: 30),
            Icon(Icons.circle, size: 30),
            Icon(Icons.change_history, size: 30),
          ],
        ),
      ),
    );
  }
}

class AuthTabs extends StatelessWidget {
  final String? selected;
  const AuthTabs({super.key, this.selected});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: selected == 'login' ? Colors.grey.shade300 : null,
          ),
          onPressed: () =>
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false),
          child: const Text('LOGIN'),
        ),
        const SizedBox(width: 12),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: selected == 'signup' ? Colors.grey.shade300 : null,
          ),
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            '/signup',
            (route) => false,
          ),
          child: const Text('SIGN UP'),
        ),
      ],
    );
  }
}

class AppTextField extends StatelessWidget {
  final String label;
  final bool obscure;
  const AppTextField({super.key, required this.label, this.obscure = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}

class AuthScaffold extends StatelessWidget {
  final String title;
  final String? selected;
  final List<Widget> children;
  const AuthScaffold({
    super.key,
    required this.title,
    required this.children,
    this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthTabs(selected: selected),
              const SizedBox(height: 24),
              ...children,
            ],
          ),
        ),
      ),
      bottomNavigationBar: const ShapesBar(),
    );
  }
}


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'LOGIN',
      selected: 'login',
      children: [
        const AppTextField(label: 'EMAIL'),
        const AppTextField(label: 'PASSWORD', obscure: true),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () => Navigator.pushNamed(context, '/recovery'),
            child: const Text('Forgot Password?'),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/landing',
              (route) => false,
            ),
            child: const Text('SIGN IN'),
          ),
        ),
      ],
    );
  }
}

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'SIGN UP',
      selected: 'signup',
      children: [
        const AppTextField(label: 'FULL NAME'),
        const AppTextField(label: 'EMAIL'),
        const AppTextField(label: 'PASSWORD', obscure: true),
        const AppTextField(label: 'CONFIRM PASSWORD', obscure: true),
        const SizedBox(height: 8),
        Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/landing',
              (route) => false,
            ),
            child: const Text('CREATE ACCOUNT'),
          ),
        ),
      ],
    );
  }
}

class RecoveryScreen extends StatelessWidget {
  const RecoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'ACCOUNT RECOVERY',
      children: [
        const AppTextField(label: 'EMAIL ADDRESS'),
        const SizedBox(height: 8),
        Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/reset'),
            child: const Text('RESET PASSWORD'),
          ),
        ),
      ],
    );
  }
}

class ResetScreen extends StatelessWidget {
  const ResetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'RESET PASSWORD',
      children: [
        const AppTextField(label: 'NEW PASSWORD', obscure: true),
        const AppTextField(label: 'CONFIRM NEW PASSWORD', obscure: true),
        const SizedBox(height: 8),
        Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/',
              (route) => false,
            ),
            child: const Text('CONFIRM'),
          ),
        ),
      ],
    );
  }
}


class MenuButton extends StatelessWidget {
  final String label;
  const MenuButton({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
      onPressed: () => Navigator.pushNamed(context, '/ask', arguments: label),
      child: Text(label),
    );
  }
}

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('LANDING PAGE'),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/',
              (route) => false,
            ),
            child: const Text('LOG OUT', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: const [
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MenuButton(label: 'BURGER'),
                  MenuButton(label: 'FRIES'),
                ],
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MenuButton(label: 'ICE CREAM'),
                  MenuButton(label: 'CHICKEN'),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const ShapesBar(),
    );
  }
}

class AskScreen extends StatelessWidget {
  const AskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final item = ModalRoute.of(context)?.settings.arguments as String? ?? '';
    return Scaffold(
      appBar: AppBar(title: const Text('ASK THE CUSTOMER'), centerTitle: true),
      body: SafeArea(
        child: Center(
          child: Container(
            width: 280,
            padding: const EdgeInsets.all(24),
            color: tealColor,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'confirm order?',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                const SizedBox(height: 8),
                Text(item, style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'CANCEL',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    TextButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/confirmed'),
                      child: const Text(
                        'CONFIRM',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const ShapesBar(),
    );
  }
}

class ConfirmedScreen extends StatelessWidget {
  const ConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('ORDER CONFIRMED'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            width: 280,
            padding: const EdgeInsets.all(24),
            color: tealColor,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'ORDER CONFIRMED',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                const SizedBox(height: 24),
                OutlinedButton(
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/landing',
                    (route) => false,
                  ),
                  child: const Icon(Icons.arrow_back, color: Colors.red),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const ShapesBar(),
    );
  }
}
