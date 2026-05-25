import 'package:flutter/material.dart';
import '../widgets/card_icone.dart';
import 'tela_perfil.dart';
import 'tela_mens.dart';
import 'tela_config.dart';

class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  String mensagem = 'Escolha uma opção: ';

  void mudarMensagem(String novaMensagem) {
    setState(() {
      mensagem = novaMensagem;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bruno Guieiro Lessa'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        titleTextStyle: const TextStyle(
          fontSize: 26,
        ),
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [     
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                mensagem,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            CardIcone(
              icone: Icons.messenger_sharp,
              titulo: 'Mensagens',
              descricao: 'Veja as mensagens do usuário.',
              textoBotao: 'Ver',
              cor: Colors.blue,
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => TelaMensagens()));
              },
            ),
             CardIcone(
              icone: Icons.favorite,
              titulo: 'Favoritos',
              descricao: 'Veja seus itens favoritos.',
              textoBotao: 'Abrir',
              cor: Colors.red,
              onPressed: () {
                mudarMensagem('Você clicou em Favoritos');
              },
            ),
            CardIcone(
              icone: Icons.settings,
              titulo: 'Configurações',
              descricao: 'Altere as preferências do aplicativo.',
              textoBotao: 'Configurar',
              cor: Colors.green,
               onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => TelaConfig()));
              },
            ),
            CardIcone(
              icone: Icons.fit_screen,
              titulo: 'Perfil',
              descricao: 'Veja as informações do usuário.',
              textoBotao: 'Ver perfil',
              cor: Colors.blue,
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => TelaPerfil()));
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          mudarMensagem('Você clicou no botão flutuante');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
