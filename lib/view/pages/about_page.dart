part of 'pages.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About App"),
        backgroundColor: Style.blue800,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Style.blue800.withOpacity(0.1),
                ),
                child: Icon(Icons.local_shipping_outlined, size: 80, color: Style.blue800),
              ),
              const SizedBox(height: 24),
              Text(
                "DEPD MVVM AFL3",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Style.blue800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Aplikasi Cek Ongkos Kirim Domestik & Internasional menggunakan RajaOngkir API.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),
              const Divider(),
              const SizedBox(height: 16),
              const Text("Developed by:", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text("Probo Krishna Cahya"),
              const Text("Universitas Ciputra"),
            ],
          ),
        ),
      ),
    );
  }
}