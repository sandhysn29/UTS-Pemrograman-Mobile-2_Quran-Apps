import 'package:flutter/material.dart';
import 'package:quran_library/quran_library.dart';

class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => QuranPageState();
}

class QuranPageState extends State<QuranPage> {
  @override
  Widget build(BuildContext context) {
    return QuranLibraryScreen(
      parentContext: context,

      // Tampilan bar bawaan library
      useDefaultAppBar: true,

      // Bisa swipe halaman seperti mushaf asli
      withPageView: true,

      // Menampilkan slider audio MP3
      isShowAudioSlider: true,

      // Mode dark/light otomatis
      isDark: Theme.of(context).brightness == Brightness.dark,

      // Warna dasar
      backgroundColor: Theme.of(context).colorScheme.surface,

      // Warna teks
      textColor: Theme.of(context).colorScheme.onSurface,
    );
  }
}
