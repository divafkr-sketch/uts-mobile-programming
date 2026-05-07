import 'dart:async';
import 'package:flutter/material.dart';

// ════════════════════════════════════════════════════════════════════════════
//  ENTRY POINT
// ════════════════════════════════════════════════════════════════════════════
void main() {
  runApp(const WorkshopApp());
}

// ════════════════════════════════════════════════════════════════════════════
//  MODEL
// ════════════════════════════════════════════════════════════════════════════
class Workshop {
  final String id;
  final String judul;
  final String kategori;
  final String tanggal;
  final String jam;
  final String lokasi;
  int kuotaTerisi; // mutable — bisa di-update via setState
  final int kuotaTotal;
  final Color warna;
  final IconData ikon;
  final String deskripsi;
  final String pembicara;

  Workshop({
    required this.id,
    required this.judul,
    required this.kategori,
    required this.tanggal,
    required this.jam,
    required this.lokasi,
    required this.kuotaTerisi,
    required this.kuotaTotal,
    required this.warna,
    required this.ikon,
    required this.deskripsi,
    required this.pembicara,
  });

  double get persentaseKuota => kuotaTerisi / kuotaTotal;
  int get sisaKuota => kuotaTotal - kuotaTerisi;
  bool get hampirPenuh => sisaKuota > 0 && sisaKuota <= 5;
  bool get kuotaPenuh => sisaKuota <= 0;
}

// ════════════════════════════════════════════════════════════════════════════
//  DATA SOURCE  — simulasi async / Future loading  (#9)
// ════════════════════════════════════════════════════════════════════════════
Future<List<Workshop>> fetchWorkshops() async {
  await Future.delayed(const Duration(milliseconds: 1400)); // fake network
  return [
    Workshop(
      id: 'ws-001',
      judul: 'Flutter & Dart untuk Pemula',
      kategori: 'Mobile Dev',
      tanggal: '15 Mei 2025',
      jam: '09.00 – 12.00',
      lokasi: 'Aula Gedung A',
      kuotaTerisi: 28,
      kuotaTotal: 40,
      warna: const Color(0xFF1565C0),
      ikon: Icons.phone_android_rounded,
      pembicara: 'Budi Santoso, S.Kom',
      deskripsi:
          'Workshop ini memperkenalkan dasar-dasar pemrograman Flutter dan Dart. '
          'Peserta akan belajar membuat UI pertama mereka, memahami widget tree, '
          'serta konsep state management sederhana menggunakan setState.',
    ),
    Workshop(
      id: 'ws-002',
      judul: 'UI/UX Design Thinking',
      kategori: 'Design',
      tanggal: '20 Mei 2025',
      jam: '13.00 – 16.00',
      lokasi: 'Lab Komputer B',
      kuotaTerisi: 25,
      kuotaTotal: 30,
      warna: const Color(0xFFE65100),
      ikon: Icons.palette_rounded,
      pembicara: 'Sari Dewi, M.Des',
      deskripsi:
          'Pelajari proses design thinking dari empathize hingga prototype. '
          'Workshop ini mencakup user research, wireframing, dan cara membuat '
          'desain yang berpusat pada pengguna menggunakan Figma.',
    ),
    Workshop(
      id: 'ws-003',
      judul: 'Machine Learning dengan Python',
      kategori: 'Data Science',
      tanggal: '27 Mei 2025',
      jam: '09.00 – 15.00',
      lokasi: 'Ruang Seminar Lt. 3',
      kuotaTerisi: 10,
      kuotaTotal: 35,
      warna: const Color(0xFF2E7D32),
      ikon: Icons.psychology_rounded,
      pembicara: 'Dr. Rahmat Hidayat',
      deskripsi:
          'Mulai perjalananmu di dunia Machine Learning! Workshop ini membahas '
          'konsep supervised learning, linear regression, klasifikasi, serta '
          'implementasi praktis menggunakan library scikit-learn dan pandas.',
    ),
    Workshop(
      id: 'ws-004',
      judul: 'Keamanan Siber & Ethical Hacking',
      kategori: 'Cyber Security',
      tanggal: '3 Juni 2025',
      jam: '10.00 – 13.00',
      lokasi: 'Lab Jaringan C',
      kuotaTerisi: 25,
      kuotaTotal: 25,
      warna: const Color(0xFF6A1B9A),
      ikon: Icons.security_rounded,
      pembicara: 'Rizal Fauzi, CEH',
      deskripsi:
          'Workshop intensif tentang keamanan siber. Peserta akan mempelajari '
          'teknik-teknik penetration testing secara etis, vulnerability scanning, '
          'serta cara melindungi sistem dari serangan umum.',
    ),
    Workshop(
      id: 'ws-005',
      judul: 'Cloud Computing dengan AWS',
      kategori: 'Cloud',
      tanggal: '10 Juni 2025',
      jam: '08.00 – 12.00',
      lokasi: 'Aula Gedung B',
      kuotaTerisi: 5,
      kuotaTotal: 50,
      warna: const Color(0xFF00838F),
      ikon: Icons.cloud_rounded,
      pembicara: 'Anita Wijaya, AWS-SAA',
      deskripsi:
          'Kenali layanan-layanan utama AWS seperti EC2, S3, RDS, dan Lambda. '
          'Workshop ini cocok untuk pemula yang ingin memahami konsep cloud '
          'dan mulai menggunakan infrastruktur berbasis cloud.',
    ),
    Workshop(
      id: 'ws-006',
      judul: 'React Native Cross-Platform',
      kategori: 'Mobile Dev',
      tanggal: '17 Juni 2025',
      jam: '13.00 – 17.00',
      lokasi: 'Lab Komputer A',
      kuotaTerisi: 12,
      kuotaTotal: 30,
      warna: const Color(0xFF1565C0),
      ikon: Icons.devices_rounded,
      pembicara: 'Hendra Kusuma, S.T',
      deskripsi:
          'Buat aplikasi mobile Android dan iOS dari satu codebase menggunakan '
          'React Native. Workshop mencakup komponen dasar, navigasi, dan cara '
          'mengonsumsi REST API dari aplikasi mobile.',
    ),
  ];
}

// ════════════════════════════════════════════════════════════════════════════
//  ROOT APP  — Named Routes  (#8)
// ════════════════════════════════════════════════════════════════════════════
class WorkshopApp extends StatelessWidget {
  const WorkshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workshop Kampus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1565C0),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HalamanUtama(),
        '/detail': (context) => const HalamanDetail(),
      },
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
//  HALAMAN UTAMA
// ════════════════════════════════════════════════════════════════════════════
class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  List<Workshop> _semuaWorkshop = [];
  bool _isLoading = true;
  String _querySearch = '';
  String _filterKategori = 'Semua';
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // Future simulation (#9)
  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final data = await fetchWorkshops();
    if (mounted) {
      setState(() {
        _semuaWorkshop = data;
        _isLoading = false;
      });
    }
  }

  // State management — kuotaTerisi++ (#2)
  void _daftarWorkshop(String id) {
    setState(() {
      final ws = _semuaWorkshop.firstWhere((w) => w.id == id);
      if (ws.sisaKuota > 0) ws.kuotaTerisi++;
    });
  }

  List<String> get _kategoriList {
    final cats = _semuaWorkshop.map((w) => w.kategori).toSet().toList()..sort();
    return ['Semua', ...cats];
  }

  // Filter (#4 search + #5 chip)
  List<Workshop> get _workshopTerfilter {
    return _semuaWorkshop.where((w) {
      final cocokKat =
          _filterKategori == 'Semua' || w.kategori == _filterKategori;
      final cocokSearch =
          w.judul.toLowerCase().contains(_querySearch.toLowerCase()) ||
          w.kategori.toLowerCase().contains(_querySearch.toLowerCase());
      return cocokKat && cocokSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Column(
        children: [
          _buildHeader(),
          if (!_isLoading) _buildFilterChips(),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  // ── Header + Search (#4) ──────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1565C0),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Selamat datang 👋',
                          style:
                              TextStyle(fontSize: 12, color: Colors.white70)),
                      SizedBox(height: 2),
                      Text('Workshop Kampus',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ],
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.notifications_outlined,
                        color: Colors.white, size: 22),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Search bar real (#4)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    const Icon(Icons.search,
                        color: Color(0xFF9E9E9E), size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _searchCtrl,
                        style: const TextStyle(fontSize: 14),
                        decoration: const InputDecoration(
                          hintText: 'Cari workshop...',
                          hintStyle: TextStyle(
                              fontSize: 14, color: Color(0xFFBDBDBD)),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding:
                              EdgeInsets.symmetric(vertical: 10),
                        ),
                        onChanged: (v) => setState(() => _querySearch = v),
                      ),
                    ),
                    if (_querySearch.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          _searchCtrl.clear();
                          setState(() => _querySearch = '');
                        },
                        child: const Icon(Icons.close,
                            color: Color(0xFF9E9E9E), size: 18),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Filter Chips (#5) ─────────────────────────────────────────────────────
  Widget _buildFilterChips() {
    return SizedBox(
      height: 52,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: _kategoriList.length,
        itemBuilder: (context, i) {
          final kat = _kategoriList[i];
          final aktif = kat == _filterKategori;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _filterKategori = kat),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: aktif
                      ? const Color(0xFF1565C0)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: aktif
                        ? const Color(0xFF1565C0)
                        : const Color(0xFFE0E0E0),
                  ),
                ),
                child: Text(
                  kat,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: aktif
                        ? Colors.white
                        : const Color(0xFF757575),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Body ──────────────────────────────────────────────────────────────────
  Widget _buildBody() {
    if (_isLoading) return _buildLoading();   // (#9)
    final filtered = _workshopTerfilter;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _filterKategori == 'Semua'
                    ? 'Semua Workshop'
                    : _filterKategori,
                style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A1A2E)),
              ),
              Text('${filtered.length} tersedia',
                  style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF1565C0),
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? _buildEmptyState()   // (#7)
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) => WorkshopCard(
                    workshop: filtered[index],
                    onDaftar: () =>
                        _daftarWorkshop(filtered[index].id),
                  ),
                ),
        ),
      ],
    );
  }

  // ── Skeleton Loading (#9) ─────────────────────────────────────────────────
  Widget _buildLoading() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      itemCount: 3,
      itemBuilder: (_, __) => const _SkeletonCard(),
    );
  }

  // ── Empty State (#7) ──────────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
                color: const Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(20)),
            child: const Icon(Icons.search_off_rounded,
                size: 40, color: Color(0xFF1565C0)),
          ),
          const SizedBox(height: 16),
          const Text('Workshop tidak ditemukan',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E))),
          const SizedBox(height: 6),
          Text(
            _querySearch.isNotEmpty
                ? 'Tidak ada hasil untuk "$_querySearch"'
                : 'Tidak ada workshop di kategori ini',
            style: const TextStyle(
                fontSize: 13, color: Color(0xFF9E9E9E)),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          TextButton.icon(
            onPressed: () {
              _searchCtrl.clear();
              setState(() {
                _querySearch = '';
                _filterKategori = 'Semua';
              });
            },
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Reset pencarian'),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
//  SKELETON CARD  (#9)
// ════════════════════════════════════════════════════════════════════════════
class _SkeletonCard extends StatefulWidget {
  const _SkeletonCard();

  @override
  State<_SkeletonCard> createState() => _SkeletonCardState();
}

class _SkeletonCardState extends State<_SkeletonCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.4, end: 0.9).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Opacity(
        opacity: _anim.value,
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border:
                  Border.all(color: const Color(0xFFEEEEEE))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _box(h: 14, w: 200),
              const SizedBox(height: 8),
              _box(h: 10, w: 100),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(child: _box(h: 10, w: double.infinity)),
                const SizedBox(width: 12),
                Expanded(child: _box(h: 10, w: double.infinity)),
              ]),
              const SizedBox(height: 6),
              _box(h: 10, w: 180),
              const SizedBox(height: 14),
              _box(h: 6, w: double.infinity, r: 4),
              const SizedBox(height: 14),
              _box(h: 40, w: double.infinity, r: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _box({required double h, required double w, double r = 6}) =>
      Container(
          height: h,
          width: w,
          decoration: BoxDecoration(
              color: const Color(0xFFEEEEEE),
              borderRadius: BorderRadius.circular(r)));
}

// ════════════════════════════════════════════════════════════════════════════
//  WORKSHOP CARD  — Hero (#6), Navigasi (#1), Disable button (#3)
// ════════════════════════════════════════════════════════════════════════════
class WorkshopCard extends StatelessWidget {
  final Workshop workshop;
  final VoidCallback onDaftar;

  const WorkshopCard({
    super.key,
    required this.workshop,
    required this.onDaftar,
  });

  void _keDetail(BuildContext context) {
    // Named route + arguments (#1 & #8)
    Navigator.pushNamed(context, '/detail', arguments: {
      'workshop': workshop,
      'onDaftar': onDaftar,
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _keDetail(context),
      child: Card(
        margin: const EdgeInsets.only(bottom: 14),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey.withOpacity(0.15)),
        ),
        color: Colors.white,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(height: 5, color: workshop.warna),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context),
                    const SizedBox(height: 12),
                    _buildInfoGrid(),
                    const SizedBox(height: 12),
                    _buildProgressBar(),
                    const SizedBox(height: 14),
                    _buildTombol(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(workshop.judul,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E),
                      height: 1.3)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                    color: workshop.warna.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20)),
                child: Text(workshop.kategori,
                    style: TextStyle(
                        fontSize: 11,
                        color: workshop.warna,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // Hero animation tag (#6)
        Hero(
          tag: 'icon_${workshop.id}',
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
                color: workshop.warna.withOpacity(0.1),
                borderRadius: BorderRadius.circular(13)),
            child:
                Icon(workshop.ikon, color: workshop.warna, size: 24),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoGrid() {
    return Column(
      children: [
        Row(children: [
          Expanded(
              child: _infoItem(
                  Icons.calendar_today_rounded, workshop.tanggal)),
          Expanded(
              child: _infoItem(
                  Icons.location_on_rounded, workshop.lokasi)),
        ]),
        const SizedBox(height: 5),
        _infoItem(
          Icons.group_rounded,
          'Kuota: ${workshop.kuotaTerisi} / ${workshop.kuotaTotal} peserta',
          warnaTeks: workshop.kuotaPenuh
              ? const Color(0xFFC62828)
              : workshop.hampirPenuh
                  ? const Color(0xFFE65100)
                  : const Color(0xFF2E7D32),
        ),
      ],
    );
  }

  Widget _infoItem(IconData ikon, String teks, {Color? warnaTeks}) {
    return Row(
      children: [
        Icon(ikon, size: 13, color: const Color(0xFF9E9E9E)),
        const SizedBox(width: 5),
        Expanded(
          child: Text(teks,
              style: TextStyle(
                  fontSize: 12,
                  color: warnaTeks ?? const Color(0xFF757575),
                  fontWeight: warnaTeks != null
                      ? FontWeight.w600
                      : FontWeight.normal),
              overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              workshop.kuotaPenuh
                  ? '🔴 Kuota penuh'
                  : workshop.hampirPenuh
                      ? '⚠ Hampir penuh!'
                      : 'Ketersediaan kursi',
              style: TextStyle(
                  fontSize: 11,
                  color: workshop.kuotaPenuh
                      ? const Color(0xFFC62828)
                      : workshop.hampirPenuh
                          ? const Color(0xFFE65100)
                          : const Color(0xFF9E9E9E),
                  fontWeight:
                      (workshop.kuotaPenuh || workshop.hampirPenuh)
                          ? FontWeight.w600
                          : FontWeight.normal),
            ),
            Text(
              workshop.kuotaPenuh ? 'Penuh' : '${workshop.sisaKuota} sisa',
              style: TextStyle(
                  fontSize: 11,
                  color: workshop.kuotaPenuh
                      ? const Color(0xFFC62828)
                      : workshop.warna,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: workshop.persentaseKuota,
            backgroundColor: workshop.warna.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(
                workshop.kuotaPenuh
                    ? const Color(0xFFE53935)
                    : workshop.warna),
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  Widget _buildTombol() {
    // Disable kalau kuota penuh (#3)
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: workshop.kuotaPenuh ? null : onDaftar,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              workshop.kuotaPenuh ? const Color(0xFFEEEEEE) : workshop.warna,
          foregroundColor:
              workshop.kuotaPenuh ? const Color(0xFF9E9E9E) : Colors.white,
          disabledBackgroundColor: const Color(0xFFEEEEEE),
          disabledForegroundColor: const Color(0xFF9E9E9E),
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(
          workshop.kuotaPenuh ? 'Kuota Penuh' : 'Daftar Sekarang',
          style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════
//  HALAMAN DETAIL  (#1, #6)
// ════════════════════════════════════════════════════════════════════════════
class HalamanDetail extends StatefulWidget {
  const HalamanDetail({super.key});

  @override
  State<HalamanDetail> createState() => _HalamanDetailState();
}

class _HalamanDetailState extends State<HalamanDetail> {
  bool _sudahDaftar = false;

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments
        as Map<String, dynamic>;
    final Workshop ws = args['workshop'] as Workshop;
    final VoidCallback onDaftar = args['onDaftar'] as VoidCallback;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context, ws),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoCard(ws),
                  const SizedBox(height: 16),
                  _buildDeskripsi(ws),
                  const SizedBox(height: 16),
                  _buildKuotaCard(ws),
                  const SizedBox(height: 24),
                  _buildTombolDaftar(context, ws, onDaftar),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, Workshop ws) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: ws.warna,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          color: ws.warna,
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                // Hero animation (#6)
                Hero(
                  tag: 'icon_${ws.id}',
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20)),
                    child: Icon(ws.ikon, color: Colors.white, size: 36),
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    ws.judul,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(Workshop ws) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEEEEEE))),
      child: Column(
        children: [
          _detailRow(Icons.calendar_today_rounded, 'Tanggal', ws.tanggal),
          const Divider(height: 20, color: Color(0xFFF5F5F5)),
          _detailRow(Icons.access_time_rounded, 'Waktu', ws.jam),
          const Divider(height: 20, color: Color(0xFFF5F5F5)),
          _detailRow(Icons.location_on_rounded, 'Lokasi', ws.lokasi),
          const Divider(height: 20, color: Color(0xFFF5F5F5)),
          _detailRow(Icons.person_rounded, 'Pembicara', ws.pembicara),
          const Divider(height: 20, color: Color(0xFFF5F5F5)),
          _detailRow(Icons.label_rounded, 'Kategori', ws.kategori),
        ],
      ),
    );
  }

  Widget _detailRow(IconData ikon, String label, String nilai) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
              color: const Color(0xFFF5F7FA),
              borderRadius: BorderRadius.circular(10)),
          child: Icon(ikon, size: 18, color: const Color(0xFF1565C0)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF9E9E9E))),
              Text(nilai,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A2E))),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDeskripsi(Workshop ws) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEEEEEE))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Tentang Workshop',
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E))),
          const SizedBox(height: 10),
          Text(ws.deskripsi,
              style: const TextStyle(
                  fontSize: 13, color: Color(0xFF616161), height: 1.6)),
        ],
      ),
    );
  }

  Widget _buildKuotaCard(Workshop ws) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEEEEEE))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Ketersediaan Kursi',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E))),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: ws.kuotaPenuh
                        ? const Color(0xFFFFEBEE)
                        : ws.hampirPenuh
                            ? const Color(0xFFFFF3E0)
                            : const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(20)),
                child: Text(
                  ws.kuotaPenuh
                      ? 'Penuh'
                      : ws.hampirPenuh
                          ? 'Hampir Penuh'
                          : 'Tersedia',
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: ws.kuotaPenuh
                          ? const Color(0xFFC62828)
                          : ws.hampirPenuh
                              ? const Color(0xFFE65100)
                              : const Color(0xFF2E7D32)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                  child: _statBox(
                      '${ws.kuotaTotal}',
                      'Total Kursi',
                      const Color(0xFF1565C0))),
              const SizedBox(width: 12),
              Expanded(
                  child: _statBox(
                      '${ws.kuotaTerisi}',
                      'Terdaftar',
                      const Color(0xFF757575))),
              const SizedBox(width: 12),
              Expanded(
                  child: _statBox(
                      '${ws.sisaKuota}',
                      'Sisa Kursi',
                      ws.kuotaPenuh
                          ? const Color(0xFFC62828)
                          : const Color(0xFF2E7D32))),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: ws.persentaseKuota,
              backgroundColor: ws.warna.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(
                  ws.kuotaPenuh
                      ? const Color(0xFFE53935)
                      : ws.warna),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statBox(String nilai, String label, Color warna) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
          color: warna.withOpacity(0.07),
          borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Text(nilai,
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: warna)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 10, color: Color(0xFF9E9E9E)),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }

  // Tombol daftar — disable jika penuh (#2 & #3)
  Widget _buildTombolDaftar(
      BuildContext context, Workshop ws, VoidCallback onDaftar) {
    if (_sudahDaftar) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF2E7D32))),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_rounded,
                color: Color(0xFF2E7D32), size: 20),
            SizedBox(width: 8),
            Text('Kamu sudah terdaftar!',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32))),
          ],
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: ws.kuotaPenuh
            ? null
            : () {
                onDaftar(); // setState kuotaTerisi++ (#2)
                setState(() => _sudahDaftar = true);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        'Berhasil mendaftar "${ws.judul}"! 🎉'),
                    backgroundColor: ws.warna,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                );
              },
        style: ElevatedButton.styleFrom(
          backgroundColor:
              ws.kuotaPenuh ? const Color(0xFFEEEEEE) : ws.warna,
          foregroundColor:
              ws.kuotaPenuh ? const Color(0xFF9E9E9E) : Colors.white,
          disabledBackgroundColor: const Color(0xFFEEEEEE),
          disabledForegroundColor: const Color(0xFF9E9E9E),
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(
          ws.kuotaPenuh ? 'Kuota Penuh' : 'Daftar Workshop Ini',
          style: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}