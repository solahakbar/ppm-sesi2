import 'package:flutter/material.dart';

// ====== ISI DATA ANDA DI SINI ======
const String namaMahasiswa = 'Solahudin Akbar';
const String nim = '20240040137';
const String prodi = 'Teknik Informatika';
const String kelas = 'TI24D';
// ===================================

void main() {
  runApp(const MyApp());
}

/// Mengubah angka menjadi format rupiah, contoh: 150000 -> Rp 150.000
String formatRupiah(int nilai) {
  final s = nilai.toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp $buf';
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PPM Sesi 2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Warna tema pilihan: indigo
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'PPM Sesi 2 - $namaMahasiswa ($nim)'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title, style: const TextStyle(fontSize: 16)),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ProfileCard(),
            SizedBox(height: 16),
            PromoBanner(),
            SizedBox(height: 16),
            ProductCard(),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// KARTU PROFIL (StatelessWidget)
// ============================================================
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: scheme.primaryContainer,
              child: Icon(Icons.person, size: 44, color: scheme.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    namaMahasiswa,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Row(
                    children: [
                      Icon(Icons.badge, size: 18),
                      SizedBox(width: 6),
                      Text('NIM: $nim'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      Icon(Icons.school, size: 18),
                      SizedBox(width: 6),
                      Expanded(child: Text('$prodi - $kelas')),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // 5 ikon bintang
                  const Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// BANNER PROMO (Stack + Positioned)
// ============================================================
class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 120,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [scheme.primary, scheme.tertiary]),
        ),
        child: Stack(
          children: [
            // Ikon dekoratif di kanan bawah
            Positioned(
              right: -10,
              bottom: -10,
              child: Icon(
                Icons.local_offer,
                size: 110,
                color: scheme.onPrimary.withValues(alpha: 0.25),
              ),
            ),
            // Label di pojok kiri atas
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'PROMO',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            // Teks utama di kiri bawah
            Positioned(
              left: 12,
              bottom: 14,
              child: Text(
                'Diskon 20% Semua Produk!',
                style: TextStyle(
                  color: scheme.onPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// KARTU PRODUK (StatefulWidget)
// ============================================================
class ProductCard extends StatefulWidget {
  const ProductCard({super.key});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  // Data produk
  static const String _namaProduk = 'Headphone Wireless X1';
  static const String _kategori = 'Elektronik';
  static const int _harga = 150000;

  // State
  bool _isFavorite = false;
  int _likeCount = 24;
  int _quantity = 1;

  int get _totalHarga => _harga * _quantity;

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
      _likeCount += _isFavorite ? 1 : -1;
    });
  }

  void _decrement() {
    // Jumlah minimal 1
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  void _increment() {
    setState(() {
      _quantity++;
    });
  }

  void _addToCart() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$_quantity x $_namaProduk ditambahkan ke keranjang '
          '(${formatRupiah(_totalHarga)})',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Placeholder gambar produk + label kategori (Stack)
          Stack(
            children: [
              Container(
                height: 160,
                width: double.infinity,
                color: scheme.primaryContainer,
                child: Icon(Icons.headphones, size: 90, color: scheme.primary),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _kategori,
                    style: TextStyle(
                      color: scheme.onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nama produk
                const Text(
                  _namaProduk,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                // Kategori
                Row(
                  children: [
                    const Icon(Icons.category, size: 16),
                    const SizedBox(width: 6),
                    Text('Kategori: $_kategori'),
                  ],
                ),
                const SizedBox(height: 8),
                // Harga satuan
                Text(
                  formatRupiah(_harga),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: scheme.primary,
                  ),
                ),

                const Divider(height: 28),

                // Tombol Favorite + jumlah like
                Row(
                  children: [
                    IconButton(
                      onPressed: _toggleFavorite,
                      tooltip: 'Favorite',
                      icon: Icon(
                        _isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: _isFavorite ? Colors.red : null,
                        size: 30,
                      ),
                    ),
                    Text(
                      '$_likeCount Like',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Pengatur jumlah produk
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Jumlah', style: TextStyle(fontSize: 16)),
                    Row(
                      children: [
                        IconButton.filledTonal(
                          // Nonaktif saat jumlah sudah 1
                          onPressed: _quantity > 1 ? _decrement : null,
                          icon: const Icon(Icons.remove),
                          tooltip: 'Kurangi',
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(
                            '$_quantity',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton.filledTonal(
                          onPressed: _increment,
                          icon: const Icon(Icons.add),
                          tooltip: 'Tambah',
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Total harga
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: scheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total harga', style: TextStyle(fontSize: 16)),
                      Text(
                        formatRupiah(_totalHarga),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Tombol Tambah ke Keranjang
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _addToCart,
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text('Tambah ke Keranjang'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
