import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_youtube_downloader/flutter_youtube_downloader.dart';
import 'package:youkeep/widgets/input.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  final urlController = TextEditingController();


  Future<void> downloadVideo() async {
    
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsetsGeometry.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InputWidget(
                  hint: 'Введите адрес видео с YouTube',
                  controller: urlController,
                ),
                SizedBox(height: 20),
                ElevatedButton(onPressed: downloadVideo, child: Text('Скачать'))
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Недавние', style: theme.textTheme.titleLarge)
              ],
            ),
          )
        ],
      ),
    );
  }
}