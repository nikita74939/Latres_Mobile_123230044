import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/detail_controller.dart';
import '../../controller/favorite_controller.dart';

// Halaman detail untuk menampilkan informasi lengkap satu TV show.
class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  // Menghapus tag HTML sederhana dari summary API agar teks lebih bersih.
  String _stripHtml(String html) {
    return html
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .trim();
  }

  @override
  Widget build(BuildContext context) {
    // DetailController mengambil data detail berdasarkan id dari arguments.
    final DetailController detailCtrl = Get.find<DetailController>();

    // FavoriteController dipakai untuk toggle icon favorit di halaman detail.
    final FavoriteController favCtrl = Get.find<FavoriteController>();

    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      // Obx memantau state loading, error, dan data show.
      body: Obx(() {
        // Loading state saat detail masih diambil dari API.
        if (detailCtrl.isLoading.value) {
          return const Scaffold(
            backgroundColor: Color(0xFF141414),
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFFE50914)),
            ),
          );
        }

        // Error state jika detail gagal dimuat.
        if (detailCtrl.errorMessage.isNotEmpty) {
          return Scaffold(
            backgroundColor: const Color(0xFF141414),
            appBar: AppBar(
              backgroundColor: const Color(0xFF141414),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: Get.back,
              ),
            ),
            body: Center(
              child: Text(
                detailCtrl.errorMessage.value,
                style: const TextStyle(color: Colors.white70),
              ),
            ),
          );
        }

        // Ambil data show dari Rx nullable.
        final show = detailCtrl.show.value;

        // Jika data belum ada dan tidak loading/error, tampilkan widget kosong.
        if (show == null) return const SizedBox.shrink();

        // CustomScrollView dipakai agar header poster bisa menjadi SliverAppBar.
        return CustomScrollView(
          slivers: [
            // SliverAppBar dengan poster besar di bagian atas.
            SliverAppBar(
              expandedHeight: 350,
              pinned: true,
              backgroundColor: const Color(0xFF141414),
              leading: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.arrow_back,
                      color: Colors.white, size: 20),
                ),
                onPressed: Get.back,
              ),
              flexibleSpace: FlexibleSpaceBar(
                // Background poster memakai gambar show atau placeholder jika tidak ada.
                background: show.image != null
                    ? Image.network(
                        show.image!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFF2A2A2A),
                          child: const Icon(Icons.tv,
                              color: Colors.white38, size: 80),
                        ),
                      )
                    : Container(
                        color: const Color(0xFF2A2A2A),
                        child: const Icon(Icons.tv,
                            color: Colors.white38, size: 80),
                      ),
              ),
            ),

            // SliverToBoxAdapter mengubah widget biasa menjadi bagian dari sliver list.
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Baris judul dan tombol favorit.
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            show.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // Icon favorit reaktif berdasarkan isi FavoriteController.
                        Obx(() => IconButton(
                              onPressed: () => favCtrl.toggleFavorite(show),
                              icon: Icon(
                                favCtrl.isFavorite(show.id)
                                    ? Icons.favorite
                                    : Icons.favorite_outline,
                                color: favCtrl.isFavorite(show.id)
                                    ? const Color(0xFFE50914)
                                    : Colors.white,
                                size: 28,
                              ),
                            )),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Rating show.
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          show.rating != null
                              ? show.rating!.toStringAsFixed(1)
                              : 'N/A',
                          style: const TextStyle(
                            color: Colors.amber,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Genre ditampilkan sebagai chip kecil.
                    if (show.genres.isNotEmpty)
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: show.genres
                            .map((g) => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: const Color(0xFFE50914)),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    g,
                                    style: const TextStyle(
                                      color: Color(0xFFE50914),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                    const SizedBox(height: 14),

                    // Informasi tambahan seperti bahasa, status, dan tanggal tayang.
                    _metaRow(Icons.public, 'Bahasa', show.language ?? '-'),
                    const SizedBox(height: 6),
                    _metaRow(Icons.info_outline, 'Status', show.status ?? '-'),
                    if (show.premiered != null) ...[
                      const SizedBox(height: 6),
                      _metaRow(Icons.calendar_today_outlined, 'Premiered',
                          show.premiered!),
                    ],
                    const SizedBox(height: 16),

                    // Ringkasan atau deskripsi show.
                    const Text(
                      'Overview',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      show.summary != null
                          ? _stripHtml(show.summary!)
                          : 'Tidak ada deskripsi',
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 14,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  // Helper widget untuk menampilkan satu baris informasi metadata.
  Widget _metaRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[500], size: 16),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: TextStyle(color: Colors.grey[500], fontSize: 13),
        ),
        Text(
          value,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ],
    );
  }
}
