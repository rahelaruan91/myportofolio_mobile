import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  Widget _field(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            SelectableText(value),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final thumbnail = experience.thumbnail;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pengalaman')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (thumbnail != null && thumbnail.isNotEmpty)
            Image.network(
              thumbnail,
              errorBuilder: (_, __, ___) =>
                  const Text('Gambar tidak dapat dimuat.'),
            ),
          _field('ID', experience.id ?? '—'),
          _field('Judul', experience.title),
          _field('Deskripsi', experience.description),
          _field('Kategori', experience.category),
          _field('Label kategori', experience.categoryLabel),
          _field('Thumbnail', thumbnail ?? '—'),
          _field(
            'Tanggal mulai',
            experience.startedAt?.toLocal().toString() ?? '—',
          ),
          _field(
            'Tanggal selesai',
            experience.endedAt?.toLocal().toString() ?? 'Masih berlangsung',
          ),
          _field('Masih berlangsung', experience.isOngoing.toString()),
          _field('Jumlah star', experience.starCount.toString()),
          _field('Saya memberi star', experience.isStarred.toString()),
          _field('Star dari', experience.starredByNames),
        ],
      ),
    );
  }
}