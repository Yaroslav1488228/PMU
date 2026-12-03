import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/presentation/details_page/detaols_page.dart';
import 'dart:math' as math;
part 'card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Color _color = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _color,
        title: Text(widget.title),
      ),
      body: const MyWidget(),
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  void _navToDetails(BuildContext context, CardData data) {
    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (context) => DetailsPage(data),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String title, bool isLiked) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          'privetiki-pistoletiki $title ${isLiked ? 'Liked:)' : 'neLiked :('}',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        backgroundColor: Colors.orangeAccent,
        duration: const Duration (seconds: 1),
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = [
      CardData(
        text: 'Hello',
        descriptionText: 'World',
        imageUrl:
        'https://avatars.mds.yandex.net/i?id=57d231704ca9d7a898233afd697d06d4_l-4478399-images-thumbs&n=13',
      ),
      CardData(
        text: 'Anime',
        descriptionText: 'lolkek',
        icon: Icons.icecream_sharp,
        imageUrl:
        'https://avatars.mds.yandex.net/i?id=9aec12c4f92857ecb98727b912ad4a86_l-5284430-images-thumbs&n=13',
      ),
      CardData(
        text: 'Ohaiyo',
        descriptionText: 'Onichan',
        icon: Icons.indeterminate_check_box_outlined,
        imageUrl:
        'https://dota2.ru/img/esport/player/307.webp?1656522062',
      ),
    ];

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: data.map((e) {
            return Card1.fromData(
              e,
              onLike: (title, isLiked) =>
                  _showSnackBar(context, title, isLiked),
              onTap: () => _navToDetails(context, e),
            );
          }).toList(),

        ),
      )
    );
  }
}
