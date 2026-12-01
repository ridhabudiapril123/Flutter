// Latihan 3.1
// Membuat Class Kendaraan
// class Kendaraan {
//   String merk = "";
//   int tahun = 0;

// void jalan (){
//   print ("$merk sedang berjalan.");
// }
// }

// void main ()
// Membuat objek class kendaraan
// {
//   var mobil = Kendaraan ();
//   mobil.merk = "Toyota";
//   mobil.tahun = 2020;

//   mobil.jalan();
// }

// Latihan 3.2
// class Person {
//   String? name;
//   String? phone;
//   bool? isMarried;
//   int? age;

//   void displayInfo() {
//     print("Name: $name");
//     print("Phone: $phone");
//     print("Married: $isMarried");
//     print("Age: $age");
//   }
// }

// Latihan 3.3
// class Area {
//   double? length;
//   double? breadth;

//   double calculateArea() {
//     return length! * breadth!;
//   }
// }

// Latihan 3.4
// class Student {
//   String? name;
//   int? age;
//   int? grade;

//   void displayInfo() {
//     print("Name: $name");
//     print("Age: $age");
//     print("Grade: $grade");
//   }
// }

// Latihan 3.5 
// class Bicyle {
//   String? color;
//   int? size;
//   int? currentSpeed;

//   void changeGear(int newValue) {
//     currentSpeed = newValue;
//   }

// void display() {
//   print("Color: $color");
//   print("Size: $size");
//   print("Current Speed: $currentSpeed");
//   }
// }

// void main () {
//   Bicyle bicyle = Bicyle();
//   bicyle.color = "Red";
//   bicyle.size = 26;
//   bicyle.currentSpeed = 0;
//   bicyle.changeGear(5);
//   bicyle.display();
// }

// Latihan 3.6 
// class Animal {
//   String? name ;
//   int?numberOfLegs;
//   int? lifeSpan;

// void display(){
//   print("animal name: $name.");
//   print("number of legs: $numberOfLegs.");
//   print("life span: $lifeSpan.");
// }
// }

// void main(){
//   Animal animal = Animal();
//   animal.name = "Lion";
//   animal.numberOfLegs = 4;
//   animal.lifeSpan = 10;
//   animal.display();
// }

// Latihan 3.7
// class Car {
//   String? name;
//   String? color;
//   int? numberOfSeats;

//   void start(){
//     print("$name Car Started.");
//   }
// }

// void main(){
//   Car car = Car();
//   car.name = "BMW";
//   car.color = "Red";
//   car.numberOfSeats = 4;
//   car.start();
// }

// Latihan 3.8 
// class Mobil {
//   String? merk;
//   String? warna;
//   int? Kecepatan;

//   Mobil(this.merk, this.warna, this.Kecepatan);

//   void jalan() {
//     print("$merk mobil sedang berjalan dengan kecepatan $Kecepatan km/jam.");
//   }

//   void rem() {
//     print("$merk berhenti.");
//   }

//   void klakson() {
//     print("$merk membunyikan klakson: Beep Beep!");
//   }
// }

// void main(){
//   var avanza = Mobil("Avanza", "Hitam", 80);
//   avanza.jalan();
//   avanza.klakson();
//   avanza.rem();

//   var civic = Mobil("Civic", "Merah", 120);
//   civic.jalan();
// }

// Latihan 3.9 
// class Student {
//   String? _fristName;
//   String? _lastName;
//   int? _age;
// String get fullName => this._fristName! + " " + this._lastName!;
// int get age => this._age!;

// set fristName(String value) => this._fristName = value;
// set lastName(String value) => this._lastName = value;
// set age(int age) {
//   if (age < 0) {
//     throw new Exception("Age cannot be less than 0");
//   }
//   this._age = age;
// }
// }

// void main() {
//   Student st = new Student();
//   st.fristName = "John";
//   st.lastName = "Doe";
//   st.age = 20;

//   print("Full Name: ${st.fullName}");
//   print("Age: ${st.age}");
// }

// Latihan 3.10 
// class BankAccount {
//   double _balance = 0.0;
//   double get balance => _balance;

//   void deposit(double amount) {
//     this._balance += amount;
//   }

//   void withdraw(double amount) {
//     if (this._balance >= amount) {
//       this._balance -= amount;
//     } else {
//       throw new Exception("Insufficient balance");
//     }
//   }
// }

// void main() {
//   BankAccount account = new BankAccount();
//   account.deposit(1000.0);
//   print("Balance after deposit: ${account.balance}");
//   account.withdraw(500.0);
//   print("Balance after withdrawal: ${account.balance}");
// }


// Latihan 3.11 
// class kendaraan {
//   String merk;
//   int tahun;

// Constructor
//   kendaraan(this.merk, this.tahun);

//   void info (){
//     print("kendaraan: $merk, Tahun: $tahun");
//   }
// }
// void main() {
//   var mobil = kendaraan("Toyota", 2020);
//   mobil.info();
// }

// Latihan 3.12 
// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
  
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomeScreen(merk: "Yamaha", tahun: 2021),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   final String merk;
//   final int tahun;

//   const HomeScreen({
//     super.key,
//     required this.merk,
//     required this.tahun,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Kendaraan Info"),
//       ),
//       body: Center(
//         child: Text(
//           "Merek: $merk, Tahun: $tahun",
//           style: const TextStyle(fontSize: 24),
//         ),
//       ),
//     );
//   }
// }


// Latihan 3.13 
// class Student {
//   String? name;
//   int? age;
//   int? rollNumber;

// // Constructor
//   Student(String name, int age, int rollNumber) {
//     print("Constructor called");
//     this.name = name;
//     this.age = age;
//     this.rollNumber = rollNumber;
//   }
// }

// void main() {
//   Student student = Student("John", 20, 1);
//   print("Name: ${student.name}");
//   print("Age: ${student.age}");
//   print("Roll Number: ${student.rollNumber}");
// }

// Latihan 3.14 
// class Teacher {
//   String? name;
//   int? age;
//   String? subject;
//   double? salary;

  // Constructor
  // Teacher(String name, int age, String subject, double salary) {
  //   this.name = name;
  //   this.age = age;
  //   this.subject = subject;
  //   this.salary = salary;
  // }
  //method
//   void displayInfo() {
//     print("Name : $name");
//     print("Age : $age");
//     print("Subject : $subject");
//     print("Salary : $salary");
//   }
// }
// void main() {
//   //Create teacher1 object of class Teacher
//   Teacher teacher1 = Teacher("Rida", 21, "Mathematics", 50000.0);
//   teacher1.displayInfo();
// }

// Latihan 3.15
// import 'dart:io';

// class BankAccount {
//   double _saldo = 0;
//   int deposit_saldo = 0;
//   int ambil_saldo = 0;

//   void deposit(int jumlah) {
//     _saldo += jumlah;
//     print("Saldo bertambah menjadi: $_saldo");
//   }

//   void withdraw(int jumlah) {
//     if (jumlah <= _saldo) {
//       _saldo -= jumlah;
//       print("Berhasil menarik $jumlah. Saldo sekarang: $_saldo");
//     } else {
//       print("Saldo tidak cukup!");
//     }
//   }

//   double getSaldo() {
//     return _saldo;
//   }
// }

// void main() {
//   var rekening = BankAccount();

//   stdout.write("Input saldo yang akan disimpan : ");
//   rekening.deposit_saldo = int.parse(stdin.readLineSync()!);

//   rekening.deposit(rekening.deposit_saldo);

//   stdout.write("Input saldo yang akan diambil : ");
//   rekening.ambil_saldo = int.parse(stdin.readLineSync()!);

//   rekening.withdraw(rekening.ambil_saldo);
// }

// Latihan 3.16
// Class induk
// class Kendaraan {
//   String merk;

//   Kendaraan(this.merk);

//   void jalan() {
//     print("$merk sedang berjalan...");
//   }
// }

// class Motor extends Kendaraan {
//   int cc; // Motor punya tambahan atribut: kapasitas mesin (cc)

//   Motor(
//     super.merk,
//     this.cc,
//   ); // Memanggil constructor Kendaraan dan menambah atribut cc

//   void infoMotor() {
//     print("Motor $merk dengan mesin $cc cc.");
//   }
// }

// void main() {
//   Motor motor1 = Motor("Honda", 150);
//   motor1.jalan();
//   motor1.infoMotor();
// }

// Latihan 3.17
// class Hewan {
//   void bersuara() {
//     print("Hewan bersuara...");
//   }
// }

// class Burung extends Hewan {
//   @override
//   void bersuara() {
//     print("Burung berkicau...");
//   }
// }

// class Ayam extends Hewan {
//   @override
//   void bersuara() {
//     print("Ayam berkokok...");
//   }
// }

// class Kucing extends Hewan {
//   @override
//   void bersuara() {
//     print("Kucing mengeong...");
//   }
// }

// void main() {
//   Hewan burung = Burung();
//   Hewan ayam = Ayam();
//   Hewan kucing = Kucing();

//   kucing.bersuara(); // Output: Kucing mengeong...
//   burung.bersuara(); // Output: Burung berkicau...
//   ayam.bersuara(); // Output: Ayam berkokok...
// }

// Latihan 3.18 
// Abstract class
// abstract class Hewan {
//   String nama;

//   Hewan(this.nama);

//   void bersuara(); // Method abstrak (harus diimplementasikan)
// }

// class Kucing extends Hewan {
//   Kucing(String nama) : super(nama);

//   @override
//   void bersuara() {
//     print("$nama: Meong!");
//   }
// }

// class Anjing extends Hewan {
//   Anjing(String nama) : super(nama);

//   @override
//   void bersuara() {
//     print("$nama: Guk guk!");
//   }
// }

// void main() {
//   Kucing kucing1 = Kucing("Kitty");
//   Anjing anjing1 = Anjing("Buddy");

//   anjing1.bersuara(); // Output: Buddy: Guk guk!
//   kucing1.bersuara(); // Output: Kitty: Meong!
// }

// STUDI KASUS 
import 'dart:io';

// 1. Class Barang dengan konsep Encapsulation
class Barang {
  String _nama;
  int _harga;
  int _stok; // Private property

  // Constructor yang ringkas
  Barang(this._nama, this._harga, this._stok);

  // Getters untuk membaca data dari luar class tanpa bisa mengubahnya langsung
  String get nama => _nama;
  int get harga => _harga;
  int get stok => _stok;

  // Method khusus untuk memodifikasi stok (Encapsulation)
  bool kurangiStok(int jumlah) {
    if (jumlah > 0 && jumlah <= _stok) {
      _stok -= jumlah;
      return true;
    }
    return false; // Mengembalikan false jika stok tidak cukup
  }
}

// Class bantuan untuk menyimpan detail keranjang
class ItemKeranjang {
  Barang barang;
  int jumlah;

  ItemKeranjang(this.barang, this.jumlah);
  
  int get subTotal => barang.harga * jumlah;
}

// 2. Class Transaksi
class Transaksi {
  // Menyimpan daftar barang yang dibeli
  List<ItemKeranjang> _daftarBelanja = [];

  void tambahKeKeranjang(Barang barang, int jumlah) {
    // Memanggil method validasi dari class Barang
    if (barang.kurangiStok(jumlah)) {
      _daftarBelanja.add(ItemKeranjang(barang, jumlah));
    } else {
      print("-> Gagal: Stok '${barang.nama}' tidak mencukupi atau jumlah tidak valid!");
    }
  }

  void cetakRekapan() {
    print("\n=== Rekapan Belanja ===");
    int totalBayar = 0;
    
    if (_daftarBelanja.isEmpty) {
      print("Tidak ada transaksi.");
      return;
    }

    for (var item in _daftarBelanja) {
      print("- ${item.barang.nama} x${item.jumlah} = ${item.subTotal}");
      totalBayar += item.subTotal;
    }
    print("Total Bayar: $totalBayar");
  }
}

void main() {
  // Inisialisasi daftar barang
  List<Barang> katalog = [
    Barang("Susu UHT", 10000, 10),
    Barang("Roti Tawar", 15000, 5),
    Barang("Air Mineral", 5000, 20),
  ];

  Transaksi transaksi = Transaksi();
  bool lanjutBelanja = true;

  print("=== Toko AMCC ===");

  // Looping transaksi interaktif
  while (lanjutBelanja) {
    print("\nBarang Tersedia:");
    for (int i = 0; i < katalog.length; i++) {
      print("${i + 1}. ${katalog[i].nama} - Harga: ${katalog[i].harga}, Stok: ${katalog[i].stok}");
    }

    stdout.write("\nPilih nomor barang yang ingin dibeli: ");
    int? nomorPilihan = int.tryParse(stdin.readLineSync() ?? "");

    // Validasi input nomor barang
    if (nomorPilihan != null && nomorPilihan > 0 && nomorPilihan <= katalog.length) {
      stdout.write("Jumlah beli: ");
      int? jumlahBeli = int.tryParse(stdin.readLineSync() ?? "");

      if (jumlahBeli != null) {
        Barang barangDipilih = katalog[nomorPilihan - 1];
        transaksi.tambahKeKeranjang(barangDipilih, jumlahBeli);
      } else {
        print("-> Gagal: Input jumlah harus berupa angka!");
      }
    } else {
      print("-> Gagal: Pilihan barang tidak valid!");
    }

    // Konfirmasi perulangan
    stdout.write("Apakah ingin membeli lagi? (y/n): ");
    String? jawaban = stdin.readLineSync();
    if (jawaban?.toLowerCase() != 'y') {
      lanjutBelanja = false;
    }
  }

  // Menampilkan hasil akhir
  transaksi.cetakRekapan();

  print("\nStok tersisa:");
  for (var barang in katalog) {
    print("- ${barang.nama}: ${barang.stok}");
  }
}