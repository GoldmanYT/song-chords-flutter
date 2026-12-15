import 'package:flutter/material.dart';

class ContentScreen extends StatefulWidget {
  final String contentId;

  const ContentScreen({super.key, required this.contentId});

  @override
  State<ContentScreen> createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Картинка по центру
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/kino.webp',
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Заголовок по центру
            Text(
              'Title ${widget.contentId}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),

            // Текст карточки — по левому краю, моноширинный
            Text(
              'Описание карточки. Здесь может быть длинный текст, \n'
              'который прокручивается вместе с картинкой и заголовком. \n'
              'Моноширинный шрифт выбран для наглядности отображения аккордов.\n'
              'Вступление: Dm7 Am\n'
              '       Am\n'
              'Белый снег, серый лёд\n'
              '        C\n'
              'На растрескавшейся земле,\n'
              '   Dm\n'
              'Одеялом лоскутным на ней\n'
              ' G\n'
              'Город в дорожной петле.\n',
              textAlign: TextAlign.left,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontFamily: 'RobotoMono',
                  ),
            ),
          ],
        ),
      ),
    );
  }
}