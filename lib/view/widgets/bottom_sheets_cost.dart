part of 'widgets.dart';

class BottomSheetsCost extends StatelessWidget {
  final Costs cost;
  
  const BottomSheetsCost(this.cost, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Agar tinggi menyesuaikan konten
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Garis indikator drag di tengah atas
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          
          // Judul Layanan
          Text(
            "${cost.name} - ${cost.service}",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Style.blue800,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),

          // Detail Deskripsi (Syarat penilaian utama)
          Text(
            "Deskripsi Layanan:",
            style: TextStyle(
              fontWeight: FontWeight.w600, 
              color: Style.grey500
            ),
          ),
          const SizedBox(height: 4),
          Text(
            cost.description ?? "Tidak ada deskripsi tersedia.",
            style: TextStyle(
              color: Style.black, 
              fontSize: 16
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Detail Biaya
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Total Biaya:", style: TextStyle(fontWeight: FontWeight.w600)),
              Text(
                "Rp${cost.cost}", // Bisa gunakan formatter jika mau
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Style.blue800
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}