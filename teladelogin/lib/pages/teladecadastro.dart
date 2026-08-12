import 'package:flutter/material.dart';
import 'package:teladelogin/pages/customizacaoSnackBar.dart';
import 'package:teladelogin/conexao_banco/aluno_service.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final formKey = GlobalKey<FormState>();
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final cursoController = TextEditingController();
  final turmaController = TextEditingController();

  bool _carregando = false;

  void _limparCampos() {
    setState(() {
      nomeController.clear();
      emailController.clear();
      cursoController.clear();
      turmaController.clear();
    });
  }

  Future<void> _cadastrarAluno() async {
    if (!formKey.currentState!.validate()) {
      CustomSnackBar.error(context, 'Preencha todos os campos corretamente.');
      return;
    }

    setState(() {
      _carregando = true;
    });

    try {
      final sucesso = await AlunoService.cadastrarAluno(
        nome: nomeController.text.trim(),
        email: emailController.text.trim(),
        curso: cursoController.text.trim(),
        turma: turmaController.text.trim(),
      );

      if (!mounted) return;

      if (sucesso) {
        CustomSnackBar.success(context, 'Cadastro feito com sucesso!');
        _limparCampos();
      } else {
        CustomSnackBar.error(
          context,
          'Não foi possível cadastrar. Verifique se o e-mail já existe.',
        );
      }
    } catch (_) {
      if (!mounted) return;
      CustomSnackBar.error(context, 'Erro ao conectar ao banco de dados.');
    } finally {
      if (mounted) {
        setState(() {
          _carregando = false;
        });
      }
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    turmaController.dispose();
    cursoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Novo cadastro"),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Form(
              key: formKey,
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),

                    TextFormField(
                      controller: nomeController,
                      onChanged: (_) {
                        setState(() {});
                      },
                      decoration: InputDecoration(
                        focusColor: Colors.lightBlue,
                        hoverColor: Colors.lightBlue,
                        labelText: 'Nome',
                        hintText: 'Digite o nome de aluno',
                        hintStyle: const TextStyle(fontSize: 15),
                        labelStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                        floatingLabelStyle: TextStyle(
                          color: WidgetStateColor.resolveWith((states) {
                            if (states.contains(WidgetState.disabled)) {
                              return Colors.lightBlue;
                            }
                            if (states.contains(WidgetState.focused)) {
                              return Colors.lightBlue;
                            }
                            return Colors.grey;
                          }),
                        ),
                        prefixIcon: const Icon(Icons.school),
                        prefixIconColor: WidgetStateColor.resolveWith((states) {
                          if (states.contains(WidgetState.focused)) {
                            return Colors.lightBlue;
                          }
                          return Colors.grey;
                        }),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Colors.lightBlue, width: 2.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
                        ),
                        errorBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Colors.red, width: 2.0),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'O nome do aluno é obrigatório.';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: emailController,
                      onChanged: (_) {
                        setState(() {});
                      },
                      decoration: InputDecoration(
                        focusColor: Colors.lightBlue,
                        hoverColor: Colors.lightBlue,
                        labelText: 'E-mail',
                        hintText: 'Digite o e-mail (ex: aluno@gmail.com)',
                        hintStyle: const TextStyle(fontSize: 15),
                        labelStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                        floatingLabelStyle: TextStyle(
                          color: WidgetStateColor.resolveWith((states) {
                            if (states.contains(WidgetState.disabled)) {
                              return Colors.grey;
                            }
                            if (states.contains(WidgetState.focused)) {
                              return Colors.lightBlue;
                            }
                            return Colors.grey;
                          }),
                        ),
                        prefixIcon: const Icon(Icons.email),
                        prefixIconColor: WidgetStateColor.resolveWith((states) {
                          if (states.contains(WidgetState.focused)) {
                            return Colors.lightBlue;
                          }
                          return Colors.grey;
                        }),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Colors.lightBlue, width: 2.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
                        ),
                        errorBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Colors.red, width: 2.0),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'O e-mail é obrigatório.';
                        }
                        if (!value.contains('@')) {
                          return 'Digite um e-mail válido.';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: cursoController,
                      onChanged: (_) {
                        setState(() {});
                      },
                      decoration: InputDecoration(
                        focusColor: Colors.lightBlue,
                        hoverColor: Colors.lightBlue,
                        labelText: 'Curso',
                        hintText: 'Digite o curso do aluno',
                        hintStyle: const TextStyle(fontSize: 15),
                        labelStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                        floatingLabelStyle: TextStyle(
                          color: WidgetStateColor.resolveWith((states) {
                            if (states.contains(WidgetState.disabled)) {
                              return Colors.grey;
                            }
                            if (states.contains(WidgetState.focused)) {
                              return Colors.lightBlue;
                            }
                            return Colors.grey;
                          }),
                        ),
                        prefixIcon: const Icon(Icons.menu_book),
                        prefixIconColor: WidgetStateColor.resolveWith((states) {
                          if (states.contains(WidgetState.focused)) {
                            return Colors.lightBlue;
                          }
                          return Colors.grey;
                        }),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Colors.lightBlue, width: 2.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
                        ),
                        errorBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Colors.red, width: 2.0),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'O curso do aluno é obrigatório.';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: turmaController,
                      onChanged: (_) {
                        setState(() {});
                      },
                      decoration: InputDecoration(
                        focusColor: Colors.lightBlue,
                        hoverColor: Colors.lightBlue,
                        labelText: 'Turma',
                        hintText: 'Digite a turma do aluno',
                        hintStyle: const TextStyle(fontSize: 15),
                        labelStyle: const TextStyle(color: Colors.grey, fontSize: 15),
                        floatingLabelStyle: TextStyle(
                          color: WidgetStateColor.resolveWith((states) {
                            if (states.contains(WidgetState.disabled)) {
                              return Colors.grey;
                            }
                            if (states.contains(WidgetState.focused)) {
                              return Colors.lightBlue;
                            }
                            return Colors.grey;
                          }),
                        ),
                        prefixIcon: const Icon(Icons.groups),
                        prefixIconColor: WidgetStateColor.resolveWith((states) {
                          if (states.contains(WidgetState.focused)) {
                            return Colors.lightBlue;
                          }
                          return Colors.grey;
                        }),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Colors.lightBlue, width: 2.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
                        ),
                        errorBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red, width: 2.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Colors.red, width: 2.0),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'A turma do aluno é obrigatória.';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 16,
                      children: [
                        SizedBox(
                          width: 150.0,
                          child: ElevatedButton(
                            onPressed: _carregando ? null : _limparCampos,
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size(0, 45),
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.lightBlue,
                              elevation: 3,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              'Limpar',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 150.0,
                          child: ElevatedButton(
                            onPressed: _carregando ? null : _cadastrarAluno,
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size(0, 45),
                              backgroundColor: Colors.lightBlue,
                              foregroundColor: Colors.white,
                              elevation: 3,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: _carregando
                                ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2.5,
                              ),
                            )
                                : const Text(
                              'Registrar',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}