import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'monedas_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _claveController = TextEditingController();
  final ApiService apiService = ApiService();

  bool cargando = false;
  String errorMensaje = "";

  void _login() async {
    setState(() {
      cargando = true;
      errorMensaje = "";
    });

    String usuario = _usuarioController.text.trim();
    String clave = _claveController.text.trim();

    if (usuario.isEmpty || clave.isEmpty) {
      setState(() {
        cargando = false;
        errorMensaje = "Debe ingresar usuario y clave";
      });
      return;
    }

    bool ok = await apiService.login(usuario, clave);

    setState(() {
      cargando = false;
    });

    if (ok) {
      // Ir a la pantalla principal
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MonedasScreen()),
      );
    } else {
      setState(() {
        errorMensaje = "Usuario o clave incorrectos";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _usuarioController,
              decoration: const InputDecoration(
                labelText: "Usuario",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _claveController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Clave",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            if (errorMensaje.isNotEmpty)
              Text(errorMensaje, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 20),
            cargando
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _login,
                    child: const Text("Ingresar"),
                  ),
          ],
        ),
      ),
    );
  }
}
