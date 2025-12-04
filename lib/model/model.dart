import 'package:equatable/equatable.dart';

part 'province.dart';
part 'city.dart';
part 'costs.dart';

// Tambahkan class Destination untuk International
class Destination extends Equatable {
  final int? id;
  final String? name;

  const Destination({this.id, this.name});

  factory Destination.fromJson(Map<String, dynamic> json) =>
      Destination(
        id: json['destination_id'] is String 
            ? int.tryParse(json['destination_id']) 
            : json['destination_id'] as int?, 
        name: json['destination_name'] as String?
      );
      // Catatan: Saya menambahkan pengecekan tipe data untuk ID karena kadang API mengembalikan String

  @override
  List<Object?> get props => [id, name];
}