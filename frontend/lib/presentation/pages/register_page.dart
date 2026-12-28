import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth/auth_bloc.dart';
import '../bloc/auth/auth_event.dart';
import '../bloc/auth/auth_state.dart';

import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _nama = TextEditingController();
  final _nim = TextEditingController();
  final _prodi = TextEditingController();
  final _fakultas = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool _obscure = true;
  bool _obscureConfirm = true;

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthBloc>().add(
      RegisterRequested(
        namaLengkap: _nama.text.trim(),
        nim: _nim.text.trim().isEmpty ? null : _nim.text.trim(),
        prodi: _prodi.text.trim().isEmpty ? null : _prodi.text.trim(),
        fakultas: _fakultas.text.trim().isEmpty ? null : _fakultas.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
      ),
    );
  }

  @override
  void dispose() {
    _nama.dispose();
    _nim.dispose();
    _prodi.dispose();
    _fakultas.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF142B59);

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }

        if (state is RegisterSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Registrasi berhasil. Silakan login.'),
            ),
          );
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Registrasi Mahasiswa',
            style: TextStyle(color: navy, fontWeight: FontWeight.bold),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(22),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 450),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Buat akun mahasiswa',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: navy,
                              ),
                            ),

                            const SizedBox(height: 8),

                            const Text(
                              'Lengkapi data untuk membuat akun.',
                              style: TextStyle(color: Colors.grey),
                            ),

                            const SizedBox(height: 22),

                            Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: const Color(0xFFE7EAF0),
                                ),
                              ),
                              child: Column(
                                children: [
                                  AuthTextField(
                                    label: 'Nama lengkap',
                                    hint: 'Masukkan nama lengkap',
                                    controller: _nama,
                                    icon: Icons.person_outline,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Nama wajib diisi';
                                      }
                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 16),

                                  AuthTextField(
                                    label: 'NIM (opsional)',
                                    hint: 'Masukkan NIM',
                                    controller: _nim,
                                    icon: Icons.badge_outlined,
                                    keyboardType: TextInputType.text,
                                  ),

                                  const SizedBox(height: 16),

                                  AuthTextField(
                                    label: 'Program studi (opsional)',
                                    hint: 'Masukkan program studi',
                                    controller: _prodi,
                                    icon: Icons.school_outlined,
                                  ),

                                  const SizedBox(height: 16),

                                  AuthTextField(
                                    label: 'Fakultas (opsional)',
                                    hint: 'Masukkan fakultas',
                                    controller: _fakultas,
                                    icon: Icons.account_balance_outlined,
                                  ),

                                  const SizedBox(height: 16),

                                  AuthTextField(
                                    label: 'Email kampus',
                                    hint: 'Masukkan email kampus',
                                    controller: _email,
                                    icon: Icons.email_outlined,
                                    keyboardType: TextInputType.emailAddress,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Email wajib diisi';
                                      }

                                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                          .hasMatch(value.trim())) {
                                        return 'Format email tidak valid';
                                      }

                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 16),

                                  AuthTextField(
                                    label: 'Kata sandi',
                                    hint: 'Masukkan kata sandi',
                                    controller: _password,
                                    icon: Icons.lock_outline,
                                    obscureText: _obscure,
                                    onToggle: () {
                                      setState(() {
                                        _obscure = !_obscure;
                                      });
                                    },
                                    validator: (value) {
                                      if (value == null || value.length < 6) {
                                        return 'Minimal 6 karakter';
                                      }
                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 16),

                                  AuthTextField(
                                    label: 'Konfirmasi kata sandi',
                                    hint: 'Ulangi kata sandi',
                                    controller: _confirm,
                                    icon: Icons.lock_outline,
                                    obscureText: _obscureConfirm,
                                    onToggle: () {
                                      setState(() {
                                        _obscureConfirm = !_obscureConfirm;
                                      });
                                    },
                                    validator: (value) {
                                      if (value != _password.text) {
                                        return 'Kata sandi tidak sama';
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(18),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 450),
                    child: Column(
                      children: [
                        BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            return AuthButton(
                              text: 'Daftar',
                              loading: state is AuthLoading,
                              onPressed: state is AuthLoading
                                  ? null
                                  : _register,
                            );
                          },
                        ),

                        const SizedBox(height: 8),

                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Sudah punya akun? Masuk'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
