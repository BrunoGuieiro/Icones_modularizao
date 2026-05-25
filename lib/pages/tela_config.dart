import 'package:flutter/material.dart';

class TelaConfig extends StatefulWidget {
  const TelaConfig({super.key});

  @override
  State<TelaConfig> createState() => _TelaConfigState();
}

class _TelaConfigState extends State<TelaConfig> {
  bool _notificacoesAtivas = true;
  bool _modoEscuro = false;
  bool _salvarDados = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        backgroundColor: Colors.blue, 
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 12, bottom: 8, top: 8),
            child: Text(
              'Preferências',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.notifications, color: Colors.blue),
              title: const Text('Notificações Push'),
              subtitle: const Text('Receber alertas de novas mensagens'),
              value: _notificacoesAtivas,
              activeColor: Colors.blue,
              onChanged: (bool value) {
                setState(() {
                  _notificacoesAtivas = value;
                });
              },
            ),
          ),
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode, color: Colors.blue),
              title: const Text('Modo Escuro'),
              subtitle: const Text('Ativar tema escuro no aplicativo'),
              value: _modoEscuro,
              activeColor: Colors.blue,
              onChanged: (bool value) {
                setState(() {
                  _modoEscuro = value;
                });
              },
            ),
          ),

          const SizedBox(height: 16),

          const Padding(
            padding: EdgeInsets.only(left: 12, bottom: 8),
            child: Text(
              'Privacidade e Dados',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.data_usage, color: Colors.blue),
              title: const Text('Economia de Dados'),
              subtitle: const Text('Carregar imagens apenas no Wi-Fi'),
              value: _salvarDados,
              activeColor: Colors.blue,
              onChanged: (bool value) {
                setState(() {
                  _salvarDados = value;
                });
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.lock, color: Colors.blue),
              title: const Text('Alterar Senha'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                debugPrint('Navegar para alterar senha');
              },
            ),
          ),

          const SizedBox(height: 16),

          const Padding(
            padding: EdgeInsets.only(left: 12, bottom: 8),
            child: Text(
              'Conta',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Sair da Conta',
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
              onTap: () {
                debugPrint('Fazer logout');
              },
            ),
          ),
        ],
      ),
    );
  }
}
