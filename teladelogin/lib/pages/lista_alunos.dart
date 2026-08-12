import 'package:flutter/material.dart';
import '../widgets/aluno_card.dart';
import '../conexao_banco/aluno_service.dart';

// Lista fixa de alunos antigos
const List<Map<String, String>> _alunosAntigos = [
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

class ListaAlunosPage extends StatefulWidget {
  const ListaAlunosPage({super.key});

  @override
  State<ListaAlunosPage> createState() => _ListaAlunosPageState();
}

class _ListaAlunosPageState extends State<ListaAlunosPage> {
  late Future<List<Map<String, String>>> _futureAlunos;

  @override
  void initState() {
    super.initState();
    _carregarAlunos();
  }

  void _carregarAlunos() {
    setState(() {
      _futureAlunos = _buscarTodosAlunos();
    });
  }

  // Função que busca os alunos do banco e junta com os alunos antigos de exemplo
  Future<List<Map<String, String>>> _buscarTodosAlunos() async {
    try {
      final alunosDoBanco = await AlunoService.listarAlunos();
      // Junta os antigos com os cadastrados no banco
      return [..._alunosAntigos, ...alunosDoBanco];
    } catch (e) {
      // Se falhar a conexão com o banco, mostra pelo menos os antigos
      return _alunosAntigos;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de alunos'),
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _carregarAlunos,
            tooltip: 'Atualizar Lista',
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, String>>>(
        future: _futureAlunos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.lightBlue),
            );
          }

          final todosOsAlunos = snapshot.data ?? _alunosAntigos;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                const SizedBox(height: 10),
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
                for (var aluno in todosOsAlunos)
                  AlunoCard(
                    nome: aluno['nome'] ?? '',
                    email: aluno['email'] ?? '',
                    curso: aluno['curso'] ?? '',
                    turma: aluno['turma'] ?? '',
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}