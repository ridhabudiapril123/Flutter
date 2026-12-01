import 'package:flutter/material.dart';

void main() => runApp(MyApp());

// MaterialApp tetap Stateless karena hanya bertugas sebagai wrapper konfigurasi global
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateful App',
      home: MyHomePage(), 
    );
  }
}

// Scaffold dan isinya dipisah ke dalam StatefulWidget agar bisa merespons perubahan data
class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Variabel state lokal
  int _counter = 0; 

  // Fungsi untuk memanipulasi state
  void _incrementCounter() {
    setState(() {
      _counter++; 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Belajar StatefulWidget'),
      ),
      body: Center(
        // Menggunakan Column karena kita tahu jumlah elemennya sedikit dan statis
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Tombol sudah ditekan sebanyak:'),
            Text(
              '$_counter',
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20), // Memberikan jarak (margin)
            
            // Menggunakan ElevatedButton (standar baru), BUKAN RaisedButton (usang)
            ElevatedButton(
              onPressed: _incrementCounter,
              child: Text('Tambah Angka'),
            ),
          ],
        ),
      ),
    );
  }
}