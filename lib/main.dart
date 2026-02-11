import 'package:flutter/material.dart';
import 'dart:async';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashScreen(),
    );
  }
}

List<Map<String, String>> database = [
  {"email": "USER1@GMAIL.COM", "password": "PASSWORD123"}
];

// --- 1. SPLASH SCREEN ---
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginPage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.security, size: 80, color: Colors.white),
            const SizedBox(height: 10),
            const Text("BENAPP", style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// --- 2. LOGIN PAGE ---
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool isEmailField = true;

  void _onKeyTap(String val) {
    setState(() {
      if (isEmailField) _emailController.text += val;
      else _passwordController.text += val;
    });
  }

  void _onBackspace() {
    setState(() {
      TextEditingController current = isEmailField ? _emailController : _passwordController;
      if (current.text.isNotEmpty) {
        current.text = current.text.substring(0, current.text.length - 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 60),
          const Text("Koneksyon", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: _emailController,
                  readOnly: true,
                  onTap: () => setState(() => isEmailField = true),
                  decoration: InputDecoration(
                    labelText: "Imèl",
                    filled: true,
                    fillColor: isEmailField ? Colors.blue[50] : Colors.white,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _passwordController,
                  readOnly: true,
                  obscureText: true,
                  onTap: () => setState(() => isEmailField = false),
                  decoration: InputDecoration(
                    labelText: "Modpas",
                    filled: true,
                    fillColor: !isEmailField ? Colors.blue[50] : Colors.white,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      bool success = database.any((user) => 
                        user['email'] == _emailController.text && 
                        user['password'] == _passwordController.text);
                      if (success) {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomePage()));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Imèl oswa modpas pa bon")));
                      }
                    },
                    child: const Text("LOGIN"),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupPage())),
                  child: const Text("Kreye yon kont"),
                ),
              ],
            ),
          ),
          const Spacer(),
          VirtualKeyboard(onKeyTap: _onKeyTap, onBackspace: _onBackspace),
        ],
      ),
    );
  }
}

// --- 3. SIGNUP PAGE ---
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  int selectedField = 0; 

  void _onKeyTap(String val) {
    setState(() {
      if (selectedField == 0) _emailController.text += val;
      else if (selectedField == 1) _passwordController.text += val;
      else _confirmController.text += val;
    });
  }

  void _onBackspace() {
    setState(() {
      TextEditingController current = [ _emailController, _passwordController, _confirmController ][selectedField];
      if (current.text.isNotEmpty) current.text = current.text.substring(0, current.text.length - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Enskripsyon")),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  TextField(
                    controller: _emailController,
                    readOnly: true,
                    onTap: () => setState(() => selectedField = 0),
                    decoration: InputDecoration(labelText: "Imèl", filled: true, fillColor: selectedField == 0 ? Colors.blue[50] : Colors.white),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _passwordController,
                    readOnly: true,
                    obscureText: true,
                    onTap: () => setState(() => selectedField = 1),
                    decoration: InputDecoration(labelText: "Modpas (min 8)", filled: true, fillColor: selectedField == 1 ? Colors.blue[50] : Colors.white),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _confirmController,
                    readOnly: true,
                    obscureText: true,
                    onTap: () => setState(() => selectedField = 2),
                    decoration: InputDecoration(labelText: "Konfime", filled: true, fillColor: selectedField == 2 ? Colors.blue[50] : Colors.white),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_passwordController.text == _confirmController.text && _passwordController.text.length >= 8) {
                        database.add({"email": _emailController.text, "password": _passwordController.text});
                        Navigator.pop(context);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Verifye modpas la")));
                      }
                    },
                    child: const Text("ENSKRI"),
                  ),
                ],
              ),
            ),
          ),
          VirtualKeyboard(onKeyTap: _onKeyTap, onBackspace: _onBackspace),
        ],
      ),
    );
  }
}

// --- 4. VIRTUAL KEYBOARD ---
class VirtualKeyboard extends StatelessWidget {
  final Function(String) onKeyTap;
  final VoidCallback onBackspace;
  const VirtualKeyboard({super.key, required this.onKeyTap, required this.onBackspace});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],
      padding: const EdgeInsets.only(bottom: 20, top: 10),
      child: Column(
        children: [
          _buildRow("1234567890".split(''), isDigit: true),
          const SizedBox(height: 5),
          _buildRow("QWERTYUIOP".split('')),
          const SizedBox(height: 5),
          _buildRow("ASDFGHJKL".split('')),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ... "ZXCVBNM@.".split('').map((k) => _buildKey(k)).toList(),
              IconButton(onPressed: onBackspace, icon: const Icon(Icons.backspace, color: Colors.redAccent)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(List<String> keys, {bool isDigit = false}) => Row(
    mainAxisAlignment: MainAxisAlignment.center, 
    children: keys.map((k) => _buildKey(k, isDigit: isDigit)).toList()
  );

  Widget _buildKey(String label, {bool isDigit = false}) => Expanded(
    child: GestureDetector(
      onTap: () => onKeyTap(label),
      child: Container(
        margin: const EdgeInsets.all(2),
        height: 45,
        decoration: BoxDecoration(
          color: isDigit ? Colors.blueGrey[50] : Colors.white, 
          borderRadius: BorderRadius.circular(5), 
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 2)]
        ),
        child: Center(child: Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isDigit ? Colors.blue : Colors.black))),
      ),
    ),
  );
}

// --- 5. HOME PAGE (San Logout) ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paj Akèy"),
        // Mwen retire "actions" ki te gen bouton Logout la
      ),
      body: const Center(
        child: Text(
          "Byenvini nan aplikasyon an!\nOu konekte avèk siksè.",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}