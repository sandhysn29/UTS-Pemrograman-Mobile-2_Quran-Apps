import 'package:flutter/material.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        "title": "Belajar Tajwid",
        "subtitle": "Panduan membaca Al-Qur'an dengan benar",
        "icon": Icons.menu_book_rounded,
        "route": "/tajwid",
      },
      {
        "title": "Jadwal Sholat",
        "subtitle": "Lihat jadwal sholat sesuai lokasi",
        "icon": Icons.access_time_filled,
        "route": "/sholat",
      },
      {
        "title": "Doa Sehari-hari",
        "subtitle": "Kumpulan doa harian lengkap",
        "icon": Icons.favorite_rounded,
        "route": "/doa",
      },
      {
        "title": "Juz Amma",
        "subtitle": "Surah-surah pendek untuk hafalan",
        "icon": Icons.menu_book_outlined,
        "route": "/juzamma",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Fitur Islami"),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = items[index];
          return InkWell(
            onTap: () {
              Navigator.pushNamed(context, item["route"] as String);
            },
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    item["icon"] as IconData,
                    size: 34,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["title"] as String,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item["subtitle"] as String,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.grey[700],
                              ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}