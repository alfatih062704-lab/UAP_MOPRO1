import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool obscurePass = true;
  bool obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7A3E1D), // coklat
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),

                  const SizedBox(height: 8),

                  const Center(
                    child: Text(
                      "Daftar Akun",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7A3E1D),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text("Nama Lengkap"),
                  const SizedBox(height: 6),
                  _input("Nama lengkap"),

                  const SizedBox(height: 16),

                  const Text("Email"),
                  const SizedBox(height: 6),
                  _input("Email"),

                  const SizedBox(height: 16),

                  const Text("Password"),
                  const SizedBox(height: 6),
                  _input("Password", isPassword: true),

                  const SizedBox(height: 16),

                  const Text("Konfirmasi Password"),
                  const SizedBox(height: 6),
                  _input("Konfirmasi password", confirm: true),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7A3E1D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Pendaftaran berhasil! Silakan login"),
                          ),
                        );
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Daftar",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        "Sudah punya akun? Login",
                        style: TextStyle(
                          color: Color(0xFF7A3E1D),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _input(String hint,
      {bool isPassword = false, bool confirm = false}) {
    return TextField(
      obscureText:
          isPassword ? obscurePass : confirm ? obscureConfirm : false,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade200,
        suffixIcon: isPassword || confirm
            ? IconButton(
                icon: Icon(
                  (isPassword
                          ? obscurePass
                          : obscureConfirm)
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    if (isPassword) {
                      obscurePass = !obscurePass;
                    } else {
                      obscureConfirm = !obscureConfirm;
                    }
                  });
                },
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
