import 'package:flutter/material.dart';

void main() { runApp(BanquePayApp()); }

class BanquePayApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Banque Pay',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  final phone = TextEditingController();
  final pass = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A2540),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_balance, size: 90, color: Colors.white),
            SizedBox(height: 16),
            Text('Banque Pay', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
            Text('InternationalaPay', style: TextStyle(color: Colors.white70, fontSize: 16)),
            SizedBox(height: 40),
            TextField(controller: phone, keyboardType: TextInputType.phone, style: TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'رقم الهاتف', hintStyle: TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white12, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
            SizedBox(height: 12),
            TextField(controller: pass, obscureText: true, style: TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'كلمة السر', hintStyle: TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white12, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none))),
            SizedBox(height: 20),
            SizedBox(width: double.infinity, height: 50, child: ElevatedButton(onPressed: () { Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage())); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: Text('دخول', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)))),
            SizedBox(height: 12),
            Text('إنشاء حساب جديد', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Banque Pay'), backgroundColor: Color(0xFF0A2540), foregroundColor: Colors.white),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(width: double.infinity, padding: EdgeInsets.all(20), decoration: BoxDecoration(color: Color(0xFF0A2540), borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('الرصيد الإجمالي', style: TextStyle(color: Colors.white70)), SizedBox(height: 8), Text('125,000 MRU', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)), SizedBox(height: 8), Text('MR123456789 - Ahmed Mohamed', style: TextStyle(color: Colors.white70)) ])),
            SizedBox(height: 20),
            Row(children: [
              Expanded(child: _Btn(context, Icons.send, 'تحويل', Colors.blue)),
              SizedBox(width: 12),
              Expanded(child: _Btn(context, Icons.add, 'شحن', Colors.green)),
              SizedBox(width: 12),
              Expanded(child: _Btn(context, Icons.receipt, 'الفواتير', Colors.orange)),
            ]),
            SizedBox(height: 20),
            Align(alignment: Alignment.centerLeft, child: Text('آخر العمليات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            SizedBox(height: 10),
            ListTile(leading: CircleAvatar(child: Icon(Icons.arrow_downward)), title: Text('استلام من Mohamed'), subtitle: Text('اليوم - 10:30'), trailing: Text('+5,000', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
            ListTile(leading: CircleAvatar(child: Icon(Icons.arrow_upward)), title: Text('تحويل إلى Fatima'), subtitle: Text('أمس - 14:20'), trailing: Text('-2,500', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
            ListTile(leading: CircleAvatar(child: Icon(Icons.phone)), title: Text('شحن رصيد'), subtitle: Text('أمس - 09:15'), trailing: Text('-500', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }
  Widget _Btn(BuildContext c, IconData i, String t, Color col) {
    return InkWell(onTap: () { ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text('$t - قريبا'))); }, child: Container(padding: EdgeInsets.symmetric(vertical: 16), decoration: BoxDecoration(color: col.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Column(children: [Icon(i, color: col), SizedBox(height: 6), Text(t)])));
  }
}
