part of 'pages.dart';

class InternationalPage extends StatefulWidget {
  const InternationalPage({super.key});

  @override
  State<InternationalPage> createState() => _InternationalPageState();
}

class _InternationalPageState extends State<InternationalPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("International Rates"),
        backgroundColor: Style.blue800,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.airplanemode_active, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text("Fitur Cek Ongkir Internasional", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("(Akan diimplementasikan)", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}