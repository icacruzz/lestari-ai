import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class _LaporanLingkungan {
  _LaporanLingkungan({
    required this.judul,
    required this.deskripsi,
    required this.kategori,
    required this.lokasi,
  });
  final String judul;
  final String deskripsi;
  final String kategori;
  final LatLng lokasi;
}

class PetaPage extends StatefulWidget {
  const PetaPage({super.key});

  @override
  State<PetaPage> createState() => _PetaPageState();
}

class _PetaPageState extends State<PetaPage> {
  static const _pusatAwal = LatLng(-5.4295, 105.2625);
  final _controller = MapController();
  final List<_LaporanLingkungan> _laporan = [];
  LatLng? _posisi;
  bool _memuatLokasi = false;

  Future<void> _ambilLokasi() async {
    setState(() => _memuatLokasi = true);
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw Exception(
          'GPS belum aktif. Aktifkan layanan lokasi lalu coba lagi.',
        );
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied) {
        throw Exception('Izin lokasi ditolak.');
      }
      if (permission == LocationPermission.deniedForever) {
        throw Exception(
          'Izin lokasi ditolak permanen. Ubah izin melalui Pengaturan aplikasi.',
        );
      }
      final position = await Geolocator.getCurrentPosition();
      if (!mounted) return;
      setState(() => _posisi = LatLng(position.latitude, position.longitude));
      _controller.move(_posisi!, 16);
    } catch (e) {
      if (mounted) {
        final message = e.toString().replaceFirst('Exception: ', '');
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }
    } finally {
      if (mounted) setState(() => _memuatLokasi = false);
    }
  }

  Future<void> _buatLaporan(LatLng lokasi) async {
    final formKey = GlobalKey<FormState>();
    final judul = TextEditingController();
    final deskripsi = TextEditingController();
    var kategori = 'Sampah liar';
    final hasil = await showModalBottomSheet<_LaporanLingkungan>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Laporkan masalah lingkungan',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children:
                        [
                              'Sampah liar',
                              'Genangan',
                              'Pohon tumbang',
                              'Polusi udara',
                              'Pencemaran air',
                            ]
                            .map(
                              (item) => ChoiceChip(
                                label: Text(item),
                                selected: kategori == item,
                                onSelected: (_) =>
                                    setSheetState(() => kategori = item),
                              ),
                            )
                            .toList(),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: judul,
                    decoration: const InputDecoration(
                      labelText: 'Judul laporan',
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Judul wajib diisi'
                        : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: deskripsi,
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Deskripsi'),
                    validator: (v) => v == null || v.trim().length < 8
                        ? 'Deskripsi minimal 8 karakter'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          Navigator.pop(
                            sheetContext,
                            _LaporanLingkungan(
                              judul: judul.text.trim(),
                              deskripsi: deskripsi.text.trim(),
                              kategori: kategori,
                              lokasi: lokasi,
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.send_rounded),
                      label: const Text('Simpan laporan'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    judul.dispose();
    deskripsi.dispose();
    if (hasil != null && mounted) setState(() => _laporan.add(hasil));
  }

  void _detail(_LaporanLingkungan item) {
    final meters = _posisi == null
        ? null
        : Geolocator.distanceBetween(
            _posisi!.latitude,
            _posisi!.longitude,
            item.lokasi.latitude,
            item.lokasi.longitude,
          );
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.judul, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(item.deskripsi),
            const SizedBox(height: 8),
            Text('Kategori: ${item.kategori}'),
            if (meters != null)
              Text(
                'Jarak dari Anda: ${meters < 1000 ? '${meters.round()} m' : '${(meters / 1000).toStringAsFixed(1)} km'}',
              ),
            TextButton.icon(
              onPressed: () {
                setState(() => _laporan.remove(item));
                Navigator.pop(context);
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus laporan'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Peta Lingkungan'),
      actions: [
        IconButton(
          tooltip: 'Lokasi saya',
          onPressed: _memuatLokasi ? null : _ambilLokasi,
          icon: _memuatLokasi
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.my_location_rounded),
        ),
      ],
    ),
    body: Stack(
      children: [
        FlutterMap(
          mapController: _controller,
          options: MapOptions(
            initialCenter: _pusatAwal,
            initialZoom: 13,
            onTap: (_, point) => _buatLaporan(point),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'id.ac.teknokrat.peduli_lingkungan',
            ),
            if (_posisi != null)
              MarkerLayer(
                markers: [
                  Marker(
                    point: _posisi!,
                    width: 42,
                    height: 42,
                    child: const Icon(
                      Icons.my_location,
                      color: Colors.blue,
                      size: 34,
                    ),
                  ),
                ],
              ),
            MarkerLayer(
              markers: _laporan
                  .map(
                    (item) => Marker(
                      point: item.lokasi,
                      width: 44,
                      height: 44,
                      child: GestureDetector(
                        onTap: () => _detail(item),
                        child: const Icon(
                          Icons.location_on,
                          color: Color(0xFFD1495B),
                          size: 40,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
        Positioned(
          left: 12,
          right: 12,
          top: 12,
          child: Card(
            color: Colors.white.withOpacity(.94),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                _laporan.isEmpty
                    ? 'Ketuk peta untuk menambahkan laporan lingkungan.'
                    : '${_laporan.length} laporan lokal · ketuk titik untuk melihat detail',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        const Positioned(
          left: 8,
          bottom: 8,
          child: DecoratedBox(
            decoration: BoxDecoration(color: Colors.white70),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              child: Text(
                '© OpenStreetMap contributors',
                style: TextStyle(fontSize: 10),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
