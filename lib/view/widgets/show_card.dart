import 'package:flutter/material.dart';
import '../../model/show_model.dart';

// Widget reusable untuk menampilkan satu item show dalam bentuk kartu poster.
class ShowCard extends StatelessWidget {
  const ShowCard({
    super.key,
    required this.show,
    required this.onTap,
  });

  // Data show yang akan ditampilkan di kartu.
  final ShowModel show;

  // Callback saat kartu ditekan, biasanya untuk pindah ke halaman detail.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // GestureDetector membuat seluruh kartu bisa ditekan.
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // Tampilan dasar kartu: warna gelap dan sudut membulat.
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(12),
        ),
        // Memotong isi kartu agar gambar mengikuti border radius.
        clipBehavior: Clip.hardEdge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Area poster mengambil porsi lebih besar dari info teks.
            Expanded(
              flex: 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Jika image tersedia, tampilkan poster dari URL.
                  show.image != null
                      ? Image.network(
                          show.image!,
                          fit: BoxFit.cover,
                          // Loading builder menampilkan spinner selama gambar dimuat.
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              color: const Color(0xFF2A2A2A),
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: Color(0xFFE50914),
                                  strokeWidth: 2,
                                ),
                              ),
                            );
                          },
                          // Jika gambar gagal dimuat, tampilkan placeholder ikon TV.
                          errorBuilder: (_, __, ___) => Container(
                            color: const Color(0xFF2A2A2A),
                            child: const Icon(Icons.tv,
                                color: Colors.white38, size: 40),
                          ),
                        )
                      // Placeholder ketika show tidak memiliki gambar.
                      : Container(
                          color: const Color(0xFF2A2A2A),
                          child: const Icon(Icons.tv,
                              color: Colors.white38, size: 40),
                        ),

                  // Badge rating ditempatkan di kanan atas poster.
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded,
                              color: Colors.amber, size: 12),
                          const SizedBox(width: 3),
                          Text(
                            // Rating ditampilkan satu angka desimal; jika null tampilkan N/A.
                            show.rating != null
                                ? show.rating!.toStringAsFixed(1)
                                : 'N/A',
                            style: const TextStyle(
                              color: Colors.amber,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Area informasi berisi judul dan genre pertama.
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      show.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      // Ellipsis mencegah judul panjang merusak layout kartu.
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Genre hanya ditampilkan jika list genre tidak kosong.
                    if (show.genres.isNotEmpty)
                      Text(
                        show.genres.first,
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 11,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
