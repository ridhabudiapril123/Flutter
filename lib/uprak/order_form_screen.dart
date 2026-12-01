import 'package:flutter/material.dart';

class OrderFormScreen extends StatefulWidget {
  final Map<String, dynamic> produk;

  const OrderFormScreen({super.key, required this.produk});

  @override
  State<OrderFormScreen> createState() => _OrderFormScreenState();
}

class _OrderFormScreenState extends State<OrderFormScreen> {
  static const Color _maroonColor = Color(0xFF800020);

  String _metodePengiriman = 'Reguler';
  final List<String> _layananEkstra = [];

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  double _diskonMember = 0.0;
  bool _isDropship = false;

  void _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2027),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: _maroonColor,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: _maroonColor,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  void _showBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.receipt_long, color: _maroonColor, size: 24),
                  SizedBox(width: 8),
                  Text(
                    'Rincian Transaksi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _maroonColor,
                    ),
                  ),
                ],
              ),
              const Divider(height: 20),
              _buildSummaryRow(Icons.shopping_bag_outlined, 'Produk', widget.produk['nama']),
              _buildSummaryRow(Icons.local_shipping_outlined, 'Pengiriman', _metodePengiriman),
              _buildSummaryRow(
                Icons.verified_outlined,
                'Ekstra',
                _layananEkstra.isEmpty ? 'Tidak Ada' : _layananEkstra.join(', '),
              ),
              _buildSummaryRow(Icons.card_membership, 'Diskon Member', '${_diskonMember.round()}%'),
              _buildSummaryRow(
                Icons.card_giftcard,
                'Opsi Dropship/Kado',
                _isDropship ? 'Ya' : 'Tidak',
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _showConfirmationDialog();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _maroonColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Konfirmasi Transaksi', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSummaryRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[700]),
          const SizedBox(width: 8),
          Text('$title: ', style: const TextStyle(fontWeight: FontWeight.w500)),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: const [
            Icon(Icons.help_outline, color: _maroonColor),
            SizedBox(width: 8),
            Text('Persetujuan Transaksi', style: TextStyle(color: _maroonColor)),
          ],
        ),
        content: const Text('Apakah Anda yakin ingin memproses transaksi ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(
                context,
                'Transaksi ${widget.produk['nama']} Berhasil Diproses!',
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _maroonColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Setujui'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pemesanan'),
        backgroundColor: _maroonColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner Nama Produk
            Card(
              elevation: 2,
              color: _maroonColor.withOpacity(0.08),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    const Icon(Icons.shopping_cart_checkout, color: _maroonColor, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Produk Dipilih:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          Text(
                            widget.produk['nama'] ?? '-',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _maroonColor),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Section 1: Metode Pengiriman
            _buildSectionHeader(Icons.local_shipping, 'Metode Pengiriman:'),
            RadioListTile<String>(
              secondary: const Icon(Icons.flash_on, color: _maroonColor),
              activeColor: _maroonColor,
              title: const Text('Instan (Express 2-3 Jam)'),
              value: 'Instan',
              groupValue: _metodePengiriman,
              onChanged: (val) => setState(() => _metodePengiriman = val!),
            ),
            RadioListTile<String>(
              secondary: const Icon(Icons.local_shipping_outlined, color: _maroonColor),
              activeColor: _maroonColor,
              title: const Text('Reguler (Standar 2-3 Hari)'),
              value: 'Reguler',
              groupValue: _metodePengiriman,
              onChanged: (val) => setState(() => _metodePengiriman = val!),
            ),
            RadioListTile<String>(
              secondary: const Icon(Icons.fire_truck_outlined, color: _maroonColor),
              activeColor: _maroonColor,
              title: const Text('Kargo (Muatan Besar)'),
              value: 'Kargo',
              groupValue: _metodePengiriman,
              onChanged: (val) => setState(() => _metodePengiriman = val!),
            ),
            const Divider(),

            // Section 2: Layanan Ekstra
            _buildSectionHeader(Icons.add_moderator, 'Layanan Ekstra:'),
            CheckboxListTile(
              secondary: const Icon(Icons.shield_outlined, color: _maroonColor),
              activeColor: _maroonColor,
              title: const Text('Asuransi Pengiriman'),
              value: _layananEkstra.contains('Asuransi'),
              onChanged: (val) {
                setState(() {
                  val! ? _layananEkstra.add('Asuransi') : _layananEkstra.remove('Asuransi');
                });
              },
            ),
            CheckboxListTile(
              secondary: const Icon(Icons.layers_outlined, color: _maroonColor),
              activeColor: _maroonColor,
              title: const Text('Bubble Wrap Ekstra'),
              value: _layananEkstra.contains('Bubble Wrap'),
              onChanged: (val) {
                setState(() {
                  val! ? _layananEkstra.add('Bubble Wrap') : _layananEkstra.remove('Bubble Wrap');
                });
              },
            ),
            CheckboxListTile(
              secondary: const Icon(Icons.inventory_2_outlined, color: _maroonColor),
              activeColor: _maroonColor,
              title: const Text('Packing Kayu Aman'),
              value: _layananEkstra.contains('Packing Kayu'),
              onChanged: (val) {
                setState(() {
                  val! ? _layananEkstra.add('Packing Kayu') : _layananEkstra.remove('Packing Kayu');
                });
              },
            ),
            const Divider(),

            // Section 3: Jadwal Pengambilan
            _buildSectionHeader(Icons.edit_calendar, 'Jadwal Penjemputan / Pengambilan:'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _selectDate,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[100],
                      foregroundColor: _maroonColor,
                      elevation: 1,
                      side: const BorderSide(color: _maroonColor),
                    ),
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Text(
                      _selectedDate == null
                          ? 'Pilih Tanggal'
                          : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _selectTime,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[100],
                      foregroundColor: _maroonColor,
                      elevation: 1,
                      side: const BorderSide(color: _maroonColor),
                    ),
                    icon: const Icon(Icons.access_time, size: 18),
                    label: Text(
                      _selectedTime == null ? 'Pilih Jam' : _selectedTime!.format(context),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
            const Divider(),

            // Section 4: Diskon Member (Slider)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionHeader(Icons.card_membership, 'Diskon Member:'),
                Text(
                  '${_diskonMember.round()}%',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _maroonColor),
                ),
              ],
            ),
            Slider(
              value: _diskonMember,
              min: 0,
              max: 25,
              divisions: 5,
              activeColor: _maroonColor,
              inactiveColor: _maroonColor.withOpacity(0.2),
              label: '${_diskonMember.round()}%',
              onChanged: (val) => setState(() => _diskonMember = val),
            ),
            const Divider(),

            // Section 5: Opsi Dropship / Kado (Switch)
            SwitchListTile(
              secondary: const Icon(Icons.card_giftcard, color: _maroonColor),
              activeColor: _maroonColor,
              title: const Text('Kirim sebagai Dropship / Bungkus Kado'),
              value: _isDropship,
              onChanged: (val) => setState(() => _isDropship = val),
            ),
            const SizedBox(height: 24),

            // Tombol Utama Submit
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _showBottomSheet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _maroonColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                ),
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                label: const Text(
                  'PROSES TRANSAKSI',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: _maroonColor),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}