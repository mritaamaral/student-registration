import 'package:flutter/material.dart';
import 'package:teladelogin/pages/customizacaoSnackBar.dart';
import 'package:teladelogin/pages/homepage.dart';

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final formKey = GlobalKey<FormState>();
  final usuarioController = TextEditingController();
  final senhaController = TextEditingController();

  void entrarLogin(){
    if (formKey.currentState!.validate()){
        CustomSnackBar.success(context, 'Login realizado com sucesso!');

        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => const HomePage(),
            ),
        );

    } else {
      CustomSnackBar.error(context, 'Preencha todos os campos obrigatórios.');
    }
  }

  @override
  void dispose(){
    usuarioController.dispose();
    senhaController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tela de Login"),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Stack(
        children: [
          SingleChildScrollView(
          padding: const EdgeInsets.all(40),

          child: Form(
            key: formKey,
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [

                  const Text(
                    'Realize seu login',
                    style: TextStyle(
                        fontSize: 28.8,
                        fontWeight: FontWeight.bold,
                        color: Colors.lightBlue,
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Icon(
                    Icons.account_circle_rounded,
                    size: 150,
                    color: Colors.lightBlue
                ),

                const SizedBox(height: 24),

                TextFormField(
                  controller: usuarioController,
                  onChanged: (_){
                    setState(() {
                    });
                  },

                  decoration: InputDecoration(
                    focusColor: Colors.lightBlue,
                    hoverColor: Colors.lightBlue,
                    labelText: 'Usuário',
                    hintText: 'Digite o nome de usuário',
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

                    prefixIcon: const Icon (Icons.supervisor_account_rounded),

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
                      return 'O nome de usuário é obrigatório.';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                TextFormField(
                  obscureText: true,
                  controller: senhaController,
                  onChanged: (_){
                    setState(() {
                    });
                  },

                  decoration: InputDecoration(
                      focusColor: Colors.lightBlue,
                      hoverColor: Colors.lightBlue,
                      labelText: 'Senha',
                      hintText: 'Digite a senha',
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

                      prefixIcon: const Icon (Icons.lock),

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
                      return 'A senha é obrigatória.';
                    }
                    return null;
                  },

                ),

                const SizedBox(height: 26),

                SizedBox(
                  width: 200,
                  height: 50,

                  child: ElevatedButton(
                    onPressed: entrarLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlue,
                        foregroundColor: Colors.white,
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),

                    child: Text(
                      'Entrar',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ),
        ),
      ],
      ),
    );
  }
}
