import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double solde = 9988.8;
  double benef = 0.2;
  int count = 1;
  List<String> history = ["Memma -> Oussa - 11.2 MRU"];

  TextEditingController nameCtrl = TextEditingController();
  TextEditingController amountCtrl = TextEditingController();

  void envoyer() {
    double m = double.tryParse(amountCtrl.text) ?? 0;
    if (m <= 0 || nameCtrl.text.isEmpty) return;
    setState(() {
      solde -= m;
      benef += 0.2;
      count++;
      history.add("${nameCtrl.text} - $m MRU");
      nameCtrl.clear();
      amountCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("🌍 Transfert International"),
        backgroundColor: Colors.blue[900],
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: ListView(
          children: [
            Card(
              color: Colors.blue[900],
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text("Memma - Nouakchott",
                        style: TextStyle(color: Colors.white)),
                    SizedBox(height: 8),
                    Text("Solde Total: $solde MRU",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold)),
                    Text("💰 الربح: $benef MRU - Transferts: $count",
                        style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(
                  labelText: "اسم المستقبل", border: OutlineInputBorder()),
            ),
            SizedBox(height: 8),
            TextField(
              controller: amountCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  labelText: "المبلغ MRU", border: OutlineInputBorder()),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: envoyer,
              child: Text("Envoyer - إرسال"),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.all(14)),
            ),
            SizedBox(height: 15),
            Text("📋 التحويلات:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ...history.map((h) => Card(
                  child: ListTile(title: Text(h)),
                )),
          ],
        ),
      ),
    );
  }
}
