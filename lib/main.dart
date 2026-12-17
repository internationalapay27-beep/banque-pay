import 'package:flutter/material.dart';

void main() => runApp(const BanquePayApp());

class BanquePayApp extends StatelessWidget {
  const BanquePayApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Banque Pay',
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double balance = 12500.0;
  int index = 0;
  final List<String> history = ['+ 5000 MRU - Virement recu', '- 1200 MRU - Paiement Boutique'];

  void addMoney(double v, String label) {
    setState(() { balance += v; history.insert(0, label); });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Banque Pay'), centerTitle: true, backgroundColor: Colors.green),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity, padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(20)),
              child: Column(children: [
                const Text('Solde Total', style: TextStyle(color: Colors.white)),
                Text('${balance.toStringAsFixed(0)} MRU', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                const Text('internationalapay27-beep', style: TextStyle(color: Colors.white70)),
              ]),
            ),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: ElevatedButton(onPressed: () { addMoney(1000, '+ 1000 MRU - Recharge'); }, child: const Text('Recharger'))),
              const SizedBox(width: 10),
              Expanded(child: ElevatedButton(onPressed: () { addMoney(-500, '- 500 MRU - Envoyer'); }, child: const Text('Envoyer'))),
            ]),
            const SizedBox(height: 16),
            const Align(alignment: Alignment.centerLeft, child: Text('Historique', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            const SizedBox(height: 8),
            Expanded(child: ListView(children: history.map((e) => Card(child: ListTile(title: Text(e)))).toList())),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.send), label: 'Envoyer'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
