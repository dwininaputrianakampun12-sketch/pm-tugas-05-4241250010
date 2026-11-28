
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const DapurRasaApp());
}

class DapurRasaApp extends StatelessWidget {
  const DapurRasaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dapur Rasa Medan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8D4E27),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8D4E27),
          brightness: Brightness.dark,
        ),
      ),
      home: const HalamanMenu(),
    );
  }
}

class HalamanMenu extends StatelessWidget {
  const HalamanMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dapur Rasa Medan'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header usaha
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/medan_food.jpeg',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: warna.surfaceContainerHighest,
                  child: Icon(
                    Icons.restaurant,
                    size: 70,
                    color: warna.primary,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          Text(
            'Dapur Rasa Medan',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),

          const SizedBox(height: 8),

          Text(
            'Nikmati aneka makanan khas Medan '
            'dengan cita rasa rumahan, lezat, '
            'dan harga bersahabat.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),

          const SizedBox(height: 16),

          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Terima kasih sudah mengunjungi kami!'),
                ),
              );
            },
            icon: const Icon(Icons.restaurant_menu),
            label: const Text('Lihat Menu Kami'),
          ),

          const SizedBox(height: 20),

          // Informasi kontak
          Text(
            'Informasi Usaha',
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 8),

          Card(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.location_on_outlined),
                  title: Text('Alamat'),
                  subtitle: Text('Medan, Sumatera Utara'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.phone_outlined),
                  title: Text('Telepon'),
                  subtitle: Text('0812 3456 7890'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.email_outlined),
                  title: Text('Email'),
                  subtitle: Text('dapurrasamedan@example.com'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Daftar menu
          Text(
            'Daftar Menu',
            style: Theme.of(context).textTheme.titleLarge,
          ),

          const SizedBox(height: 8),

          KartuMenu(
            nama: 'Soto Medan',
            harga: 'Rp25.000',
            kategori: 'Makanan',
          ),

          KartuMenu(
            nama: 'Lontong Sayur Medan',
            harga: 'Rp18.000',
            kategori: 'Makanan',
          ),

          KartuMenu(
            nama: 'Nasi Goreng Teri Medan',
            harga: 'Rp22.000',
            kategori: 'Makanan',
          ),

          KartuMenu(
            nama: 'Mie Gomak',
            harga: 'Rp20.000',
            kategori: 'Makanan',
          ),

          KartuMenu(
            nama: 'Teh Tarik',
            harga: 'Rp10.000',
            kategori: 'Minuman',
          ),

          KartuMenu(
            nama: 'Mandi (Teh Manis Dingin)',
            harga: 'Rp6.000',
            kategori: 'Minuman',
          ),

          KartuMenu(
            nama: 'Kopi Medan',
            harga: 'Rp8.000',
            kategori: 'Minuman',
          ),

          const SizedBox(height: 16),

          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Silakan datang dan pesan menu favoritmu!'),
                ),
              );
            },
            icon: const Icon(Icons.storefront),
            label: const Text('Kunjungi Dapur Rasa Medan'),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// Widget kartu menu bersifat Stateless
class KartuMenu extends StatelessWidget {
  final String nama;
  final String harga;
  final String kategori;

  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
  });

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        title: Text(
          nama,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Chip(
                label: Text(kategori),
                visualDensity: VisualDensity.compact,
              ),
              Text(
                harga,
                style: TextStyle(
                  color: warna.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        trailing: TombolFavorit(namaMenu: nama),
      ),
    );
  }
}

// Widget favorit bersifat Stateful
class TombolFavorit extends StatefulWidget {
  final String namaMenu;

  const TombolFavorit({
    super.key,
    required this.namaMenu,
  });

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _isFavorit = false;

  void _ubahFavorit() {
    setState(() {
      _isFavorit = !_isFavorit;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorit
              ? '${widget.namaMenu} ditambahkan ke favorit!'
              : '${widget.namaMenu} dihapus dari favorit!',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      key: ValueKey('favorit-${widget.namaMenu}'),
      tooltip: _isFavorit ? 'Hapus favorit' : 'Tambah favorit',
      onPressed: _ubahFavorit,
      icon: Icon(
        _isFavorit ? Icons.favorite : Icons.favorite_border,
      ),
    );
  }
}
