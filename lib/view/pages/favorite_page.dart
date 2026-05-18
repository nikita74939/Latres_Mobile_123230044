import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/favorite_controller.dart';
import '../../routes/app_routes.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteController favCtrl = Get.find<FavoriteController>();

    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      appBar: AppBar(
        backgroundColor: const Color(0xFF141414),
        elevation: 0,
        title: const Text(
          'Daftar Favorit',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Obx(() {
        if (favCtrl.favorites.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border,
                    color: Colors.grey[700], size: 64),
                const SizedBox(height: 16),
                Text(
                  'Belum ada favorit',
                  style: TextStyle(color: Colors.grey[600], fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tambahkan show favoritmu dari halaman detail',
                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          itemCount: favCtrl.favorites.length,
          itemBuilder: (context, index) {
            final show = favCtrl.favorites[index];
            return Dismissible(
              key: Key(show.id.toString()),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.red[800],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.delete_outline,
                    color: Colors.white, size: 28),
              ),
              onDismissed: (_) => favCtrl.removeFavorite(show.id),
              child: GestureDetector(
                onTap: () =>
                    Get.toNamed(AppRoutes.detail, arguments: show.id),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E1E),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      // Thumbnail
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: show.image != null
                            ? Image.network(
                                show.image!,
                                width: 60,
                                height: 80,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 60,
                                  height: 80,
                                  color: const Color(0xFF2A2A2A),
                                  child: const Icon(Icons.tv,
                                      color: Colors.white38),
                                ),
                              )
                            : Container(
                                width: 60,
                                height: 80,
                                color: const Color(0xFF2A2A2A),
                                child: const Icon(Icons.tv,
                                    color: Colors.white38),
                              ),
                      ),
                      const SizedBox(width: 14),

                      // Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              show.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            if (show.genres.isNotEmpty)
                              Text(
                                show.genres.take(3).join(', '),
                                style: TextStyle(
                                    color: Colors.grey[500], fontSize: 12),
                              ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(Icons.star_rounded,
                                    color: Colors.amber, size: 15),
                                const SizedBox(width: 4),
                                Text(
                                  show.rating != null
                                      ? show.rating!.toStringAsFixed(1)
                                      : 'N/A',
                                  style: const TextStyle(
                                      color: Colors.amber, fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Delete button
                      IconButton(
                        icon: const Icon(Icons.delete_outline,
                            color: Color(0xFFE50914)),
                        onPressed: () => favCtrl.removeFavorite(show.id),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
