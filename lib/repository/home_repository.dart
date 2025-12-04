import 'package:depd_mvvm_afl3/data/network/network_api_service.dart';
import 'package:depd_mvvm_afl3/model/model.dart';

class HomeRepository {
  final _apiServices = NetworkApiServices();

  // --- BAGIAN DOMESTIK (SUDAH ADA) ---

  Future<List<Province>> fetchProvinceList() async {
    final response = await _apiServices.getApiResponse('destination/province');
    final meta = response['meta'];
    if (meta == null || meta['status'] != 'success') {
      throw Exception("API Error: ${meta?['message'] ?? 'Unknown error'}");
    }
    final data = response['data'];
    if (data is! List) return [];
    return data.map((e) => Province.fromJson(e)).toList();
  }

  Future<List<City>> fetchCityList(var provId) async {
    final response = await _apiServices.getApiResponse('destination/city/$provId');
    final meta = response['meta'];
    if (meta == null || meta['status'] != 'success') {
      throw Exception("API Error: ${meta?['message'] ?? 'Unknown error'}");
    }
    final data = response['data'];
    if (data is! List) return [];
    return data.map((e) => City.fromJson(e)).toList();
  }

  Future<List<Costs>> checkShipmentCost(
    String origin,
    String originType,
    String destination,
    String destinationType,
    int weight,
    String courier,
  ) async {
    final response = await _apiServices.postApiResponse('calculate/district/domestic-cost', {
      "origin": origin,
      "destination": destination,
      "weight": weight.toString(),
      "courier": courier,
    });
    final meta = response['meta'];
    if (meta == null || meta['status'] != 'success') {
      throw Exception("API Error: ${meta?['message'] ?? 'Unknown error'}");
    }
    final data = response['data'];
    if (data is! List) return [];
    return data.map((e) => Costs.fromJson(e)).toList();
  }

  // --- TAMBAHAN UNTUK INTERNASIONAL (PERBAIKAN) ---

  // 1. Mengambil daftar Negara Tujuan
  Future<List<Destination>> fetchInternationalDestination() async {
    // Catatan: Endpoint disesuaikan dengan API wrapper komerce.id kamu. 
    // Jika menggunakan RajaOngkir asli biasanya 'v2/internationalDestination'.
    // Asumsi endpoint di wrapper kamu adalah 'destination/international'
    final response = await _apiServices.getApiResponse('v2/internationalDestination'); 

    final meta = response['meta'];
    if (meta == null || meta['status'] != 'success') {
      throw Exception("API Error: ${meta?['message'] ?? 'Unknown error'}");
    }

    final data = response['data'];
    if (data is! List) return [];

    // Mapping JSON ke model Destination
    return data.map((e) => Destination.fromJson(e)).toList();
  }

  // 2. Cek Ongkir Internasional
  Future<List<Costs>> checkInternationalCost(
    String origin,
    String destination,
    int weight,
    String courier,
  ) async {
    // Catatan: Endpoint disesuaikan dengan API wrapper.
    // Biasanya 'v2/internationalCost'
    final response = await _apiServices.postApiResponse('v2/internationalCost', {
      "origin": origin,
      "destination": destination, // ID Negara
      "weight": weight.toString(),
      "courier": courier,
    });

    final meta = response['meta'];
    if (meta == null || meta['status'] != 'success') {
      throw Exception("API Error: ${meta?['message'] ?? 'Unknown error'}");
    }

    final data = response['data'];
    if (data is! List) return [];

    return data.map((e) => Costs.fromJson(e)).toList();
  }
}