part of 'pages.dart';

class InternationalPage extends StatefulWidget {
  const InternationalPage({super.key});

  @override
  State<InternationalPage> createState() => _InternationalPageState();
}

class _InternationalPageState extends State<InternationalPage> {
  late HomeViewModel homeViewModel;
  final weightController = TextEditingController();
  
  // Opsi kurir internasional (biasanya pos/tiki untuk basic)
  final List<String> courierOptions = ["pos", "tiki", "jne", "expedito"];
  String selectedCourier = "pos";

  // Variabel pilihan user
  int? selectedProvinceOriginId;
  int? selectedCityOriginId;
  int? selectedDestinationCountryId; // ID Negara

  @override
  void initState() {
    super.initState();
    homeViewModel = Provider.of<HomeViewModel>(context, listen: false);
    
    // Load data Provinsi jika belum ada
    if (homeViewModel.provinceList.status == Status.notStarted) {
      homeViewModel.getProvinceList();
    }
    
    // Load data Negara Tujuan (Langsung panggil saat halaman dibuka -> Direct Search Concept)
    if (homeViewModel.internationalDestinationList.status == Status.notStarted) {
      homeViewModel.getInternationalDestinationList();
    }
  }

  @override
  void dispose() {
    weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("International Rates"),
        backgroundColor: Style.blue800,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // === FORM INPUT ===
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // BAGIAN ASAL (INDONESIA)
                        Text("Asal Pengiriman", style: TextStyle(color: Style.blue800, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        
                        // Dropdown Provinsi
                        Consumer<HomeViewModel>(
                          builder: (context, vm, _) {
                            return DropdownButtonFormField<int>(
                              decoration: const InputDecoration(labelText: "Provinsi Asal"),
                              isExpanded: true,
                              value: selectedProvinceOriginId,
                              items: (vm.provinceList.data ?? []).map((e) => DropdownMenuItem(value: e.id, child: Text(e.name ?? ""))).toList(),
                              onChanged: (val) {
                                setState(() {
                                  selectedProvinceOriginId = val;
                                  selectedCityOriginId = null;
                                });
                                if (val != null) vm.getCityOriginList(val);
                              },
                            );
                          },
                        ),
                        const SizedBox(height: 10),
                        
                        // Dropdown Kota
                        Consumer<HomeViewModel>(
                          builder: (context, vm, _) {
                            var cities = vm.cityOriginList.data ?? [];
                            // Reset value jika tidak ada di list baru
                            var validValue = cities.any((e) => e.id == selectedCityOriginId) ? selectedCityOriginId : null;
                            
                            return DropdownButtonFormField<int>(
                              decoration: const InputDecoration(labelText: "Kota Asal"),
                              isExpanded: true,
                              value: validValue,
                              items: cities.map((e) => DropdownMenuItem(value: e.id, child: Text(e.name ?? ""))).toList(),
                              onChanged: (val) => setState(() => selectedCityOriginId = val),
                            );
                          },
                        ),

                        const Divider(height: 30),

                        // BAGIAN TUJUAN (INTERNATIONAL)
                        Text("Tujuan (Luar Negeri)", style: TextStyle(color: Style.blue800, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        
                        // Dropdown Negara (Direct Search Data)
                        Consumer<HomeViewModel>(
                          builder: (context, vm, _) {
                            if (vm.internationalDestinationList.status == Status.loading) {
                              return const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: LinearProgressIndicator(),
                              );
                            }
                            
                            var countries = vm.internationalDestinationList.data ?? [];
                            return DropdownButtonFormField<int>(
                              decoration: const InputDecoration(labelText: "Pilih Negara Tujuan"),
                              isExpanded: true,
                              value: selectedDestinationCountryId,
                              // Searchable dropdown concept (basic implementation)
                              items: countries.map((e) => DropdownMenuItem(
                                value: e.id, 
                                child: Text(
                                  e.name ?? "Unknown", 
                                  overflow: TextOverflow.ellipsis
                                )
                              )).toList(),
                              onChanged: (val) => setState(() => selectedDestinationCountryId = val),
                            );
                          },
                        ),

                        const SizedBox(height: 16),

                        // Input Berat & Kurir
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: TextField(
                                controller: weightController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(labelText: "Berat (gram)", suffixText: "gr"),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 4,
                              child: DropdownButtonFormField<String>(
                                value: selectedCourier,
                                decoration: const InputDecoration(labelText: "Kurir"),
                                items: courierOptions.map((e) => DropdownMenuItem(value: e, child: Text(e.toUpperCase()))).toList(),
                                onChanged: (val) => setState(() => selectedCourier = val!),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Tombol Cek Ongkir
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (selectedCityOriginId != null && 
                                  selectedDestinationCountryId != null && 
                                  weightController.text.isNotEmpty) {
                                
                                homeViewModel.checkInternationalCost(
                                  selectedCityOriginId.toString(),
                                  selectedDestinationCountryId.toString(),
                                  int.parse(weightController.text),
                                  selectedCourier,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Mohon lengkapi data asal, tujuan, dan berat!"))
                                );
                              }
                            },
                            child: const Text("Cek Ongkir Internasional"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // === HASIL OUTPUT ===
                Consumer<HomeViewModel>(
                  builder: (context, vm, _) {
                    if (vm.internationalCostList.status == Status.loading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (vm.internationalCostList.status == Status.error) {
                      return Center(
                        child: Text(
                          "Gagal mengambil data.\nPastikan API Key mendukung International.\n\nError: ${vm.internationalCostList.message}",
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    } else if (vm.internationalCostList.status == Status.completed) {
                      var costs = vm.internationalCostList.data ?? [];
                      if (costs.isEmpty) return const Center(child: Text("Tidak ada layanan pengiriman tersedia."));
                      
                      // Reuse CardCost widget
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: costs.length,
                        itemBuilder: (context, index) => CardCost(costs[index]),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
          
          // Loading Overlay
          Consumer<HomeViewModel>(
            builder: (context, vm, _) => vm.isLoading 
              ? Container(color: Colors.black45, child: const Center(child: CircularProgressIndicator())) 
              : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}