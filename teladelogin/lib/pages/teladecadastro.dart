import 'package:flutter/material.dart';
import 'package:teladelogin/pages/customizacaoSnackBar.dart';
import 'lista_alunos.dart';

class TelaCadastro extends StatefulWidget{
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro>{
  final formKey = GlobalKey<FormState>();
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final cursoController = TextEditingController();
  final turmaController = TextEditingController();

  void _limparCampos(){
    setState(() {
      nomeController.clear();
      emailController.clear();
      cursoController.clear();
      turmaController.clear();
    });
  }

  void _cadastrarAluno(){
    if(formKey.currentState!.validate()){
      CustomSnackBar.success(context, 'Cadastro feito com sucesso!');

      alunosCadastrados.add({
        'nome': nomeController.text,
        'email': emailController.text,
        'curso': cursoController.text,
        'turma': turmaController.text,
      });

      _limparCampos();
    } else {
      CustomSnackBar.error(context, 'Preencha todos os campos corretamente.');
    }
  }

  @override
  void dispose(){
    nomeController.dispose();
    emailController.dispose();
    turmaController.dispose();
    cursoController.dispose();
  }

  @override
  Widget build(BuildContext context){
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
                        onChanged: (_){
                          setState(() {
                          });
                        },

                        decoration: InputDecoration(
                          focusColor: Colors.lightBlue,
                          hoverColor: Colors.lightBlue,
                          labelText: 'Nome',
                          hintText: 'Digite o nome de aluno',
                          hintStyle: TextStyle(fontSize: 15),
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

                          prefixIcon: const Icon (Icons.school),

                          prefixIconColor: WidgetStateColor.resolveWith((states) {
                            if (states.contains(WidgetState.focused)){
                              return Colors.lightBlue;
                            }
                            return Colors.grey;
                          }),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: Colors.lightBlue, width: 2.0),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey, width: 1.0),
                          ),

                          errorBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.red, width: 2.0),
                          ),

                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(color: Colors.red, width: 2.0),
                          ),
                        ),


                        validator: (value){
                          if (value == null || value.isEmpty){
                            return 'O nome do aluno é obrigatório.';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: emailController,
                        onChanged: (_){
                          setState(() {
                          });
                        },

                        decoration: InputDecoration(
                          focusColor: Colors.lightBlue,
                          hoverColor: Colors.lightBlue,
                          labelText: 'E-mail',
                          hintText: 'Digite o e-mail (ex: aluno@gmail.com)',
                          hintStyle: TextStyle(fontSize: 15),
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

                          prefixIcon: const Icon (Icons.email),

                          prefixIconColor: WidgetStateColor.resolveWith((states) {
                            if (states.contains(WidgetState.focused)){
                              return Colors.lightBlue;
                            }
                            return Colors.grey;
                          }),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: Colors.lightBlue, width: 2.0),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey, width: 1.0),
                          ),

                          errorBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.red, width: 2.0),
                          ),

                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(color: Colors.red, width: 2.0),
                          ),
                        ),


                        validator: (value){
                          if (value == null || value.isEmpty){
                            return 'O e-mail do aluno é obrigatório.';
                          } else if (!value.contains('@')){
                            return 'Informe um e-mail válido.';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: cursoController,
                        onChanged: (_){
                          setState(() {
                          });
                        },

                        decoration: InputDecoration(
                          focusColor: Colors.lightBlue,
                          hoverColor: Colors.lightBlue,
                          labelText: 'Curso',
                          hintText: 'Digite o curso do aluno',
                          hintStyle: TextStyle(fontSize: 15),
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

                          prefixIcon: const Icon (Icons.menu_book),

                          prefixIconColor: WidgetStateColor.resolveWith((states) {
                            if (states.contains(WidgetState.focused)){
                              return Colors.lightBlue;
                            }
                            return Colors.grey;
                          }),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: Colors.lightBlue, width: 2.0),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey, width: 1.0),
                          ),

                          errorBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.red, width: 2.0),
                          ),

                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(color: Colors.red, width: 2.0),
                          ),
                        ),

                        validator: (value){
                          if (value == null || value.isEmpty){
                            return 'O curso do aluno é obrigatório.';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      TextFormField(
                        controller: turmaController,
                        onChanged: (_){
                          setState(() {
                          });
                        },

                        decoration: InputDecoration(
                          focusColor: Colors.lightBlue,
                          hoverColor: Colors.lightBlue,
                          labelText: 'Turma',
                          hintText: 'Digite a turma do aluno',
                          hintStyle: TextStyle(fontSize: 15),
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

                          prefixIcon: const Icon (Icons.groups),

                          prefixIconColor: WidgetStateColor.resolveWith((states) {
                            if (states.contains(WidgetState.focused)){
                              return Colors.lightBlue;
                            }
                            return Colors.grey;
                          }),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide(color: Colors.lightBlue, width: 2.0),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey, width: 1.0),
                          ),

                          errorBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.red, width: 2.0),
                          ),

                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: const BorderSide(color: Colors.red, width: 2.0),
                          ),
                        ),

                        validator: (value){
                          if (value == null || value.isEmpty){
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
                              onPressed: _limparCampos,
                              style: ElevatedButton.styleFrom(
                                  minimumSize: Size(0, 45),
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.lightBlue,
                                  elevation: 3,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(30),
                                  )
                              ),

                              child: Text(
                                  'Limpar',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold
                                  )
                              )
                            ),
                          ),

                          SizedBox(
                            width: 150.0,

                          child: ElevatedButton(
                              onPressed: _cadastrarAluno,
                              style: ElevatedButton.styleFrom(
                                  minimumSize: Size(0, 45),
                                  backgroundColor: Colors.lightBlue,
                                  foregroundColor: Colors.white,
                                  elevation: 3,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(30),
                                  )
                              ),

                              child: Text(
                                  'Registrar',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold
                                  )
                              )
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                )
            )
          )
        ],
      )
    );
  }
}