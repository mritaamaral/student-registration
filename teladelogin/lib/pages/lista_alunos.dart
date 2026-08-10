import 'package:flutter/material.dart';
import '../widgets/aluno_card.dart';

List<Map<String, String>> alunosCadastrados = [
  {
    'nome': 'Ana Souza',
    'email': 'ana@email.com',
    'curso': 'Desenvolvimento de Sistemas',
    'turma': 'UC12 - Flutter',
  },
  {
    'nome': 'Carlos Lima',
    'email': 'carlos@email.com',
    'curso': 'Desenvolvimento de Sistemas',
    'turma': 'UC12 - Flutter',
  },
  {
    'nome': 'Mariana Alves',
    'email': 'mariana@email.com',
    'curso': 'Desenvolvimento de Sistemas',
    'turma': 'UC12 - Flutter',
  },
];

class ListaAlunosPage extends StatelessWidget {
  const ListaAlunosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de alunos'),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: alunosCadastrados.isEmpty
            ? const Center(
          child: Text(
            'Nenhum aluno cadastrado.',
            style: TextStyle(fontSize: 18),
          ),
        )

            : ListView(
          children: [
            const SizedBox (height:20),
            const Text(
              'Alunos cadastrados',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Toque em um aluno para visualizar os detalhes.',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            for (var aluno in alunosCadastrados)
              AlunoCard(
                nome: aluno['nome']!,
                email: aluno['email']!,
                curso: aluno['curso']!,
                turma: aluno['turma']!,
              ),
          ],
        ),
      ),
    );
  }
}
