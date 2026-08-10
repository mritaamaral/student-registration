import 'package:flutter/material.dart';

import '../widgets/aluno_card.dart';

class DetalhePage extends StatelessWidget{
  final String nome;
  final String email;
  final String curso;
  final String turma;

  const DetalhePage({
    super.key,
    required this.nome,
    required this.email,
    required this.curso,
    required this.turma
});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes do aluno'),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
          padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.lightBlue,
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: Colors.white
                ),
              ),

              const SizedBox(height: 20),

              Text(
                nome,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),

                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsetsGeometry.all(8),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.email),
                        title: const Text('E-mail'),
                        subtitle: Text(email),
                      ),

                      const Divider(),

                      ListTile(
                        leading: const Icon(Icons.school),
                        title: const Text('Curso'),
                        subtitle: Text(curso),
                      ),

                      const Divider(),

                      ListTile(
                        leading: const Icon(Icons.groups),
                        title: const Text('Turma'),
                        subtitle: Text(turma),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: (){
                    Navigator.pop(context);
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

                  icon: const Icon(Icons.arrow_back),
                  label: const Text(
                    'Voltar',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  )
                ),
              )
            ],
          ),
        ),

      ),
    );
  }
}