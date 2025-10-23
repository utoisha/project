import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Profile App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 33, 243, 173)),
        useMaterial3: true,
      ),
      home: const UserProfilePage(),
    );
  }
}

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar с названием страницы
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      
      // Основное содержимое с возможностью прокрутки
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              
              // Аватарка пользователя
              const CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage('https://sun9-23.userapi.com/s/v1/ig2/Zwm8LDoi1SgeAEDkQmh4Hacp5RIe6XmyAasvV6mB3LbebhInt2QqSo-VSQ2lqlTOUE0QlhTvwbOa3G-zr4jn3yiq.jpg?quality=95&as=32x57,48x85,72x128,108x192,160x284,240x427,360x640,480x853,540x960,640x1138,720x1280,1080x1920,1152x2048&from=bu&cs=1152x0'),
              ),
              
              const SizedBox(height: 20),
              
              const Text(
                'Креветка',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              
              const SizedBox(height: 10),
     
              Text(
                'Старшая креветка',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              
              const SizedBox(height: 20),
            
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color.fromARGB(255, 33, 243, 173),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Text(
                  'Привет ! !! !',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Статистика профиля в контейнере
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 240, 255, 250),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.teal,
                    width: 1,
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(
                          '125',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        Text(
                          'Постов',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          '1.2K',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        Text(
                          'Подписчиков',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          '347',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        Text(
                          'Подписок',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Ряд с кнопками действий
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Кнопка "Редактировать профиль"
                  ElevatedButton(
                    onPressed: () {
                      print('Нажата кнопка редактирования профиля');
                      _showSnackBar(context, 'Редактирование профиля');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 33, 243, 173),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    child: const Text(
                      'Редактировать',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  
                  // Кнопка "Сообщение"
                  OutlinedButton(
                    onPressed: () {
                      print('Нажата кнопка сообщения');
                      _showSnackBar(context, 'Отправка сообщения');
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      side: const BorderSide(
                        color: Color.fromARGB(255, 33, 243, 173),
                        width: 2,
                      ),
                    ),
                    child: const Text(
                      'Сообщение',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color.fromARGB(255, 33, 243, 173),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Иконки действий
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {
                      print('Лайк профилю');
                      _showSnackBar(context, 'Лайк поставлен!');
                    },
                    icon: const Icon(
                      Icons.thumb_up,
                      size: 30,
                      color: Color.fromARGB(255, 134, 76, 175),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      print('Комментарий к профилю');
                      _showSnackBar(context, 'Комментарий добавлен');
                    },
                    icon: const Icon(
                      Icons.comment,
                      size: 30,
                      color: Color.fromARGB(255, 134, 76, 175),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      print('Поделиться профилем');
                      _showSnackBar(context, 'Профиль расшарен');
                    },
                    icon: const Icon(
                      Icons.share,
                      size: 30,
                      color: Color.fromARGB(255, 134, 76, 175),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Сохранено в избранные');
          _showSnackBar(context, 'Добавлено в избранное!');
        },
        backgroundColor: const Color.fromARGB(255, 33, 243, 173),
        child: const Icon(
          Icons.favorite,
          color: Colors.white,
        ),
      ),
    );
  }

 
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color.fromARGB(255, 33, 243, 173),
      ),
    );
  }
}