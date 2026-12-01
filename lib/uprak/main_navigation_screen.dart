import 'package:flutter/material.dart';
import 'order_form_screen.dart';
import 'login_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final String kasirName;

  const MainNavigationScreen({super.key, required this.kasirName});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  static const Color _maroonColor = Color(0xFF800020);

  final List<Map<String, dynamic>> _produkList = [
    {
      'nama': 'Laptop Kantor Pro',
      'harga': 8500000,
      'stok': 12,
      'diskon': '10%',
      'gambar': 'assets/lp.jpg',
    },
    {
      'nama': 'Printer Multifungsi',
      'harga': 2100000,
      'stok': 5,
      'diskon': '5%',
      'gambar': 'assets/printer.jpg',
    },
    {
      'nama': 'Kertas A4 80gsm (1 Rim)',
      'harga': 55000,
      'stok': 50,
      'diskon': 'Promo',
      'gambar': 'assets/kertas.jpg',
    },
  ];

  final List<Map<String, dynamic>> _promoList = [
    {
      'judul': 'Voucher Diskon Member 15%',
      'deskripsi': 'Berlaku khusus pengguna member aktif dengan minimal pembelian Rp 500.000.',
      'isExpanded': false,
    },
    {
      'judul': 'Gratis Ongkir Instan',
      'deskripsi': 'Minimal belanja Rp 1.000.000 untuk pengiriman area perkotaan.',
      'isExpanded': false,
    },
  ];

  final List<Map<String, dynamic>> _riwayatTransaksi = [
    {'id': 'TRX-001', 'tanggal': '2026-10-01', 'total': 'Rp 8.500.000', 'status': 'Selesai', 'item': 'Laptop Kantor Pro'},
    {'id': 'TRX-002', 'tanggal': '2026-10-02', 'total': 'Rp 2.100.000', 'status': 'Proses', 'item': 'Printer Multifungsi'},
    {'id': 'TRX-003', 'tanggal': '2026-10-05', 'total': 'Rp 110.000', 'status': 'Selesai', 'item': 'Kertas A4 80gsm (2 Rim)'},
  ];

  void _navigateToOrder(Map<String, dynamic> produk) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OrderFormScreen(produk: produk),
      ),
    );

    if (result != null && result is String) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result),
            backgroundColor: _maroonColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      _buildKatalogTab(),
      _buildRiwayatTab(),
      _buildInfoTokoTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartRetail POS April'),
        backgroundColor: _maroonColor,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: _maroonColor),
              accountName: Text('Kasir: ${widget.kasirName}'),
              accountEmail: const Text('kasir@smartretail.id'),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: _maroonColor, size: 40),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.store, color: _maroonColor),
              title: const Text('Katalog & Promo'),
              onTap: () {
                setState(() => _selectedIndex = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.history, color: _maroonColor),
              title: const Text('Riwayat Transaksi'),
              onTap: () {
                setState(() => _selectedIndex = 1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: _maroonColor),
              title: const Text('Informasi Toko'),
              onTap: () {
                setState(() => _selectedIndex = 2);
                Navigator.pop(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Keluar', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: _maroonColor,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.inventory), label: 'Katalog'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.storefront), label: 'Info Toko'),
        ],
      ),
    );
  }

  Widget _buildKatalogTab() {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            labelColor: _maroonColor,
            indicatorColor: _maroonColor,
            tabs: [
              Tab(icon: Icon(Icons.grid_view), text: 'Produk'),
              Tab(icon: Icon(Icons.local_offer), text: 'Ketentuan Promo'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView.builder(
                  itemCount: _produkList.length,
                  itemBuilder: (context, index) {
                    final item = _produkList[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(
                                    item['gambar'],
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    errorBuilder: (ctx, err, stack) => Container(
                                      width: 80,
                                      height: 80,
                                      color: Colors.grey[300],
                                      child: const Icon(Icons.image_not_supported),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    color: _maroonColor,
                                    child: Text(
                                      item['diskon'],
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['nama'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  Text('Harga: Rp ${item['harga']}'),
                                  Text('Stok: ${item['stok']}'),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () => _navigateToOrder(item),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _maroonColor,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('Pesan'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                SingleChildScrollView(
                  child: ExpansionPanelList(
                    expansionCallback: (index, isExpanded) {
                      setState(() {
                        _promoList[index]['isExpanded'] = isExpanded;
                      });
                    },
                    children: _promoList.map<ExpansionPanel>((item) {
                      return ExpansionPanel(
                        headerBuilder: (context, isExpanded) {
                          return ListTile(
                            title: Text(
                              item['judul'],
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          );
                        },
                        body: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(item['deskripsi']),
                        ),
                        isExpanded: item['isExpanded'],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- HALAMAN RIWAYAT TRANSAKSI TERPERBARUI ---
  Widget _buildRiwayatTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rekapitulasi Penjualan',
            style: TextStyle(
              fontSize: 20, 
              fontWeight: FontWeight.bold,
              color: _maroonColor,
            ),
          ),
          const SizedBox(height: 12),

          // Ringkasan Statistik Penjualan
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard('Total omset', 'Rp 10.710.000', Icons.payments, Colors.green),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildSummaryCard('Total TRX', '3 Transaksi', Icons.receipt_long, _maroonColor),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Tabel Data Penjualan (DataTable)
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(_maroonColor.withOpacity(0.1)),
                  columns: const [
                    DataColumn(label: Text('ID TRX', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Tanggal', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Total', style: TextStyle(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Status', style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                  rows: _riwayatTransaksi.map((trx) {
                    return DataRow(cells: [
                      DataCell(Text(trx['id']!, style: const TextStyle(fontWeight: FontWeight.w600))),
                      DataCell(Text(trx['tanggal']!)),
                      DataCell(Text(trx['total']!)),
                      DataCell(
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: trx['status'] == 'Selesai' 
                                ? Colors.green.shade100 
                                : Colors.orange.shade100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            trx['status']!,
                            style: TextStyle(
                              color: trx['status'] == 'Selesai' ? Colors.green.shade900 : Colors.orange.shade900,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ]);
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color iconColor) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Icon(icon, size: 32, color: iconColor),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // --- HALAMAN INFORMASI TOKO / PROFIL TERPERBARUI ---
  Widget _buildInfoTokoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar Header Toko dari assets/beg.jpeg
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Stack(
              children: [
                Image.asset(
                  'assets/beg.jpeg',
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 180,
                    color: _maroonColor.withOpacity(0.2),
                    child: const Center(child: Icon(Icons.store, size: 60, color: _maroonColor)),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Toko Buka',
                      style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Rating dan Penjualan Terjual
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.amber.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    SizedBox(width: 4),
                    Text(
                      '4,9 / 5.0',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: _maroonColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.shopping_bag, color: _maroonColor, size: 20),
                    SizedBox(width: 4),
                    Text(
                      '1.250+ Terjual',
                      style: TextStyle(fontWeight: FontWeight.bold, color: _maroonColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Profil Toko & Lisensi
          const Text(
            'Profil Resmi Toko',
            style: TextStyle(
              fontSize: 18, 
              fontWeight: FontWeight.bold,
              color: _maroonColor,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: const Padding(
              padding: EdgeInsets.all(14.0),
              child: SelectableText(
                'Nama Toko : SmartRetail Office & Electronics\n'
                'Pemilik    : April Retail Group\n'
                'Alamat     : Jl. Tekno Raya No. 123, Subang\n'
                'Kontak     : +62 812-3456-7890\n'
                'Email      : support@smartretail.id\n'
                'Lisensi    : SR-POS-2026-X99283-OFFICIAL',
                style: TextStyle(fontSize: 14, height: 1.6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}