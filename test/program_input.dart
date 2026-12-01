import 'dart:io';

// Input dan Output dengan Angka
// main() {
//   stdout.write("Siapa Kamu");
//   var nama =stdin.readLineSync();
//   print ("Hello $nama!");

//   stdout.write("Masukkan Angka : ");
//   var input = stdin.readLineSync();

//   // mengubah string ke integer
//   var angka = int.parse(input!);

//   print("Angka yang kamu masukkan : $angka");
// }

//SINTAKS OPERATOR
// void main() {
//   stdout.write(" Nilai A : ");
//   var inputA = stdin.readLineSync();

//   // mengubah string ke integer
//   var nilaiA = double.parse(inputA!);

//   stdout.write(" Nilai B : ");
//   var inputB = stdin.readLineSync();

//   // mengubah string ke integer
//   var nilaiB = double.parse(inputB!);

//   double hasil = nilaiA + nilaiB;
//   print(" Hasil Penjumlahan : $hasil");
// }

// // PERCABANGAN (CONTROL FLOW)

// void main () {
//   print("### Program Kasir ###");
//   stdout.write(" Total Belanja : ");
//   int totalBelanja = int.parse(stdin.readLineSync()!);

//   if (totalBelanja >= 1000000) {
//     print("Selamat anda mendapat hadiah");
//   }
// }

// // PERCABANGAN IF ELSE (LOGIN)
// main (){
//   print ("### Login ###");
//   stdout.write(" Password: ");
//   String password = stdin.readLineSync()!.trim();

//   //cek password
//   if (password == "kopi") {
//     print("Selamat datang Bos!");
//   } else {
//     print("Kamu Siapa? Pergi sana!");
//   }
// }

// PERCABANGAN DENGAN OPERATOR TENARY
// main () {
//   print("Apakah Kamu Cinta Coding? ");
//   stdout.write(" Jawab (ya/tidak) : ");
//   String jawab = stdin.readLineSync()!.trim();

// //   //menggunakan operator tenary sebagai if/else
//   String hasil = (jawab == "ya")
//     ? "Kamu cocok jadi Programmer!"
//     : "Kamu memiliki kerertarikan di bidang lain";

//   print( "Ok Berarti hasil: $hasil");
// }}

// // PERULANGAN FOR
// main (){
//   stdout.write("Jumlah Perulangan  : ");
//   int n = int.parse(stdin.readLineSync()!);

//   for (int i = 1; i <= n; i++) {
//     print("Perulangan ke-$i");
//   }
// }

// PERULANGAN FORECH
// main (){
//   var languages = ["Dart", "Java", "Python", "PHP", "Javascript"];
//   for (var language in languages) {
//     print(" $language");
//   }
//   print ("Total Bahasa : ${languages.length}");
// }

// LIST
// void main () {
//membuat list kosong ukuran 10
// var list = List.filled(10, "");

// membuat list kosong
// var list2 = [];

// membuat list sekaligus mengisikannya
// var list3 = ["Belajar", "Dart", "Di", "Politeknik Negeri Subang"];

// print("List 1 : $list");
// print("List 2 : $list2");
// print("List 3 : $list3");
// }

// program list
// void main(){
//   // membuat list dengan ukuran 6
//   var languages = List.filled(6, "");

//   print ("sebutkan ${languages.length} bahasa pemrograman yang kamu ketahui : ");

//   for (int i = 1; i < languages.length; i++) {
//     stdout.write("$i. ");
//     languages[i] = stdin.readLineSync()!.trim();
//   }
//   print("Bahasa Pemrograman yang Kamu Ketahui : $languages");
// }

//FUNCTION
//Membuat Fungsi Luas Persegi
// int luasPersegi(int sisi){
//   return sisi * sisi;
// }

// main(){
//   print ("Program Luas Persegi ");
//   stdout.write("Masukkan Panjang Sisi : ");
//   int sisi = int.parse(stdin.readLineSync()!);

//memanggil fungsi luasPersegi
//   int luas = luasPersegi(sisi);
//   print ("Luas: $luas");
// }

