import 'package:flutter/material.dart';
import '../models/titik.dart';
import '../services/titik_service.dart';

class TitikForm extends StatefulWidget {
  final Titik? titik;
  const TitikForm({super.key, this.titik});

  @override
  State<TitikForm> createState() => _TitikFormState();
}

class _TitikFormState extends State<TitikForm> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk semua field
  final _alamat = TextEditingController();
  final _kabupaten = TextEditingController();
  final _kacamatan = TextEditingController();
  final _kelurahan = TextEditingController();
  final _sherloc = TextEditingController();
  String? _selectedTingkatBahaya;
  final _totalPosko = TextEditingController();

  final _service = TitikService();

  @override
  void initState() {
    super.initState();
    if (widget.titik != null) {
      _alamat.text = widget.titik!.alamat;
      _kabupaten.text = widget.titik!.kabupaten;
      _kacamatan.text = widget.titik!.kacamatan;
      _kelurahan.text = widget.titik!.kelurahan;
      _sherloc.text = widget.titik!.link_sherloc;
      _selectedTingkatBahaya = widget.titik!.tingkatBahaya;
      _totalPosko.text = widget.titik!.total_posko.toString();
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final titik = Titik(
        no: widget.titik?.no ?? 0,
        alamat: _alamat.text,
        kabupaten: _kabupaten.text,
        kacamatan: _kacamatan.text,
        kelurahan: _kelurahan.text,
        link_sherloc: _sherloc.text,
        tingkatBahaya: _selectedTingkatBahaya ?? '',
        total_posko: int.tryParse(_totalPosko.text) ?? 0,
      );
      try {
        if (widget.titik == null) {
          await _service.create(titik);
        } else {
          await _service.update(titik.no, titik);
        }
        Navigator.pop(context, true);
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Gagal simpan: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.titik == null ? 'Tambah Titik Banjir' : 'Edit Titik Banjir',
        ),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section: Informasi Lokasi
              Text(
                'Informasi Lokasi',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.blue.shade800,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _alamat,
                decoration: const InputDecoration(
                  labelText: 'Alamat Lengkap',
                  hintText: 'Masukkan alamat lengkap titik banjir',
                  prefixIcon: Icon(Icons.home),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Alamat wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _kabupaten,
                decoration: const InputDecoration(
                  labelText: 'Kabupaten',
                  hintText: 'Masukkan nama kabupaten',
                  prefixIcon: Icon(Icons.location_city),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Kabupaten wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _kacamatan,
                decoration: const InputDecoration(
                  labelText: 'Kecamatan',
                  hintText: 'Masukkan nama kecamatan',
                  prefixIcon: Icon(Icons.location_on),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _kelurahan,
                decoration: const InputDecoration(
                  labelText: 'Kelurahan/Desa',
                  hintText: 'Masukkan nama kelurahan atau desa',
                  prefixIcon: Icon(Icons.place),
                ),
              ),
              const SizedBox(height: 24),

              // Section: Informasi Tambahan
              Text(
                'Informasi Tambahan',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.blue.shade800,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _sherloc,
                decoration: const InputDecoration(
                  labelText: 'Link Google Maps',
                  hintText: 'Masukkan link lokasi dari Google Maps',
                  prefixIcon: Icon(Icons.map),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedTingkatBahaya,
                decoration: const InputDecoration(
                  labelText: 'Tingkat Bahaya',
                  hintText: 'Pilih tingkat bahaya banjir',
                  prefixIcon: Icon(Icons.warning),
                ),
                items: const [
                  DropdownMenuItem<String>(
                    value: null,
                    child: Text('Pilih Tingkat Bahaya'),
                  ),
                  DropdownMenuItem<String>(
                    value: 'Waspada',
                    child: Row(
                      children: [
                        Icon(Icons.warning, color: Colors.orange),
                        SizedBox(width: 8),
                        Text('Waspada'),
                      ],
                    ),
                  ),
                  DropdownMenuItem<String>(
                    value: 'Bahaya',
                    child: Row(
                      children: [
                        Icon(Icons.dangerous, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Bahaya'),
                      ],
                    ),
                  ),
                  DropdownMenuItem<String>(
                    value: 'Evakuasi',
                    child: Row(
                      children: [
                        Icon(Icons.run_circle, color: Colors.purple),
                        SizedBox(width: 8),
                        Text('Evakuasi'),
                      ],
                    ),
                  ),
                ],
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedTingkatBahaya = newValue;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _totalPosko,
                decoration: const InputDecoration(
                  labelText: 'Total Posko',
                  hintText: 'Masukkan jumlah posko yang tersedia',
                  prefixIcon: Icon(Icons.house),
                ),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Total posko wajib diisi';
                  final num = int.tryParse(v);
                  if (num == null) return 'Harus berupa angka';
                  if (num < 0) return 'Tidak boleh negatif';
                  return null;
                },
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.save),
                  label: const Text('Simpan Data'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
