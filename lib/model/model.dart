import 'package:equatable/equatable.dart';

part 'province.dart';
part 'city.dart';
part 'costs.dart';

// Tambahkan class Destination untuk International
class Destination extends Equatable {
  final int? id;
  final String? name;

  const Destination({this.id, this.name});

  factory Destination.fromJson(Map<String, dynamic> json) {
    // Logika: Cek apakah key-nya 'destination_id' (biasa) atau 'country_id' (international)
    final idData = json['destination_id'] ?? json['country_id'];
    final nameData = json['destination_name'] ?? json['country_name'];

    return Destination(
      id: idData is String ? int.tryParse(idData) : idData as int?,
      name: nameData as String?,
    );
  }

  @override
  List<Object?> get props => [id, name];
}