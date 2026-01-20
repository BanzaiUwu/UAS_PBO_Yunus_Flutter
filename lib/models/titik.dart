class Titik {
  final int no;
  final String alamat;
  final String kabupaten;
  final String kacamatan;
  final String kelurahan;
  final String link_sherloc;
  final String tingkatBahaya;
  final int total_posko;

  Titik({
    required this.no,
    required this.alamat,
    required this.kabupaten,
    required this.kacamatan,
    required this.kelurahan,
    required this.link_sherloc,
    required this.tingkatBahaya,
    required this.total_posko,
  });

  factory Titik.fromJson(Map<String, dynamic> json) {
    return Titik(
      no: json['no'] as int? ?? 0,
      alamat: json['alamat'] as String? ?? '',
      kabupaten: json['kabupaten'] as String? ?? '',
      kacamatan: json['kacamatan'] as String? ?? '',
      kelurahan: json['kelurahan'] as String? ?? '',
      link_sherloc: json['link_sherloc'] as String? ?? '',
      tingkatBahaya: json['tingkat_bahaya'] as String? ?? '',
      total_posko: json['total_posko'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'no': no,
      'alamat': alamat,
      'kabupaten': kabupaten,
      'kacamatan': kacamatan,
      'kelurahan': kelurahan,
      'link_sherloc': link_sherloc,
      'tingkat_bahaya': tingkatBahaya,
      'total_posko': total_posko,
    };
  }
}
