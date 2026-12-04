import 'dart:math' as math;
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../../data/repositories/media_repository.dart';
import '../../domain/models/card_data.dart';
import '../details_page/detaols_page.dart';

part 'card.dart';

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final repository = MediaRepository();
  final loginController = TextEditingController(text: 'user');
  final passwordController = TextEditingController();
  final searchController = TextEditingController();
  Future<List<CardData>?>? dataFuture;
  bool loggedIn = false;
  bool loggingIn = false;
  String? loginError;

  Future<void> signIn() async {
    setState(() { loggingIn = true; loginError = null; });
    try {
      await repository.login(loginController.text, passwordController.text);
      if (!mounted) return;
      setState(() {
        loggedIn = true;
        dataFuture = repository.loadData();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loginError = e is DioException
          ? 'Не удалось войти: HTTP ${e.response?.statusCode ?? "нет соединения"}'
          : 'Не удалось войти: $e');
    } finally {
      if (mounted) setState(() => loggingIn = false);
    }
  }

  void search(String text) => setState(() {
    dataFuture = repository.loadData(q: text);
  });

  void showLike(String title, bool liked) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('$title: ${liked ? "лайк" : "лайк убран"}'),
      duration: const Duration(seconds: 1),
    ));
  }

  @override
  void dispose() {
    loginController.dispose();
    passwordController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: !loggedIn
          ? Padding(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                const Text('Вход в каталог фильмов'),
                TextField(controller: loginController,
                    decoration: const InputDecoration(labelText: 'Логин')),
                TextField(controller: passwordController, obscureText: true,
                    decoration: const InputDecoration(labelText: 'Пароль')),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: loggingIn ? null : signIn,
                    child: const Text('Войти')),
                if (loggingIn) const CircularProgressIndicator(),
                if (loginError != null) Text(loginError!,
                    style: const TextStyle(color: Colors.red)),
              ]),
            )
          : Column(children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: searchController,
                  onChanged: search,
                  decoration: const InputDecoration(
                    labelText: 'Поиск по названию',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Expanded(child: FutureBuilder<List<CardData>?>( 
                future: dataFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Ошибка загрузки: ${snapshot.error}'));
                  }
                  final items = snapshot.data ?? [];
                  if (items.isEmpty) {
                    return const Center(child: Text('Ничего не найдено'));
                  }
                  return ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final data = items[index];
                      return Card1(
                        key: ValueKey(data.id),
                        data: data,
                        onLike: showLike,
                        onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (_) => DetailsPage(data))),
                      );
                    },
                  );
                },
              )),
            ]),
    );
  }
}
