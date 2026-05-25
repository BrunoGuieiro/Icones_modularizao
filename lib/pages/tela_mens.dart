import 'package:flutter/material.dart';

class TelaMensagens extends StatelessWidget {
  const TelaMensagens({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> mensagens = [
      {
        'nome': 'Maria Silva',
        'mensagem': 'Olá Bruno! Você enviou o trabalho?',
        'hora': '10:30',
      },
      {
        'nome': 'Professor Carlos',
        'mensagem': 'A nota da atividade já está no sistema.',
        'hora': 'Ontem',
      },
      {
        'nome': 'Grupo de Estudos',
        'mensagem': 'Ana: Vamos nos reunir amanhã às 14h.',
        'hora': 'Ontem',
      },
      {
        'nome': 'Suporte App',
        'mensagem': 'Bem-vindo ao seu novo aplicativo!',
        'hora': '22 Mai',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Mensagens'),
        backgroundColor: Colors.blue, 
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ListView.builder(
          itemCount: mensagens.length,
          itemBuilder: (context, index) {
            final item = mensagens[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.deepPurple.shade100,
                  child: const Icon(
                    Icons.person,
                    color: Colors.black,
                  ),
                ),
                title: Text(
                  item['nome']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(
                  item['mensagem']!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.grey),
                ),
                trailing: Text(
                  item['hora']!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                onTap: () {
                  debugPrint('Abrir conversa com ${item['nome']}');
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
