import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart'; // importação da animação de texto
import 'package:teladelogin/pages/lista_alunos.dart';
import 'package:teladelogin/pages/teladecadastro.dart';
import 'telalogin.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(30),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              const SizedBox (height:30),

              DefaultTextStyle(
                style: const TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.lightBlue,
                ),
                child: AnimatedTextKit(
                  animatedTexts: [
                    TyperAnimatedText(
                      'Seja bem-vindo, usuário!',
                      speed: const Duration(milliseconds: 100),
                    ),
                  ],
                  totalRepeatCount: 1, // Total de vezes que vai repetir a animação
                  displayFullTextOnTap: true, // se o usuário tocar no texto enquanto a animação ocorre, a animação para e o texto completo aparece uma vez só
                ),
              ),


              Image.asset(
                  'assets/icon/oi2.png',
                  height: 400,
                  fit: BoxFit.fill
              ),

              const SizedBox (height:25),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                          builder: (context) => const TelaCadastro(),
                          ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      side: BorderSide(color: Colors.lightBlue, width: 1.5),
                      backgroundColor: Colors.lightBlue,
                      foregroundColor: Colors.white,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(30),
                      )
                    ),

                    icon: const Icon(Icons.person_add_alt_outlined),
                    label: const Text(
                      'Cadastrar novo aluno',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                      )
                    )
                ),

              const SizedBox (height:15),

              SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ListaAlunosPage(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.lightBlue,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(30),
                          )
                      ),

                      icon: const Icon(Icons.list_rounded),

                      label: const Text(
                        'Listar alunos cadastrados',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      )
                  )
              ),

              const SizedBox (height:10),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: TextButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const TelaLogin()),
                          (Route<dynamic> route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      backgroundColor: Colors.transparent,
                      foregroundColor: Colors.lightBlue,
                      shadowColor: Colors.transparent
                  ),

                  child: Text(
                    'Sair da conta',
                    style: TextStyle(
                      fontSize: 18,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.lightBlue
                    ),
                  ),
                ),
              ),

              const SizedBox(height:20),
            ],
          ),
        ),
      ),
    );
  }
}