import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Movie {
  String title;
  String director;
  int year;
  String synopsis;

  Movie({
    required this.title,
    required this.director,
    required this.year,
    required this.synopsis,
  });
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Informações do Filme',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MovieScreen(),
    );
  }
}

class MovieScreen extends StatelessWidget {
  final Movie movie = Movie(
    title: 'Inception',
    director: 'Christopher Nolan',
    year: 2010,
    synopsis:
        'Um ladrão especializado em roubar segredos do subconsciente das pessoas é oferecido a chance de apagar seu passado em troca de realizar um roubo ainda mais desafiador: plantar uma ideia na mente de um CEO.',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalhes do Filme'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              movie.title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Diretor: ${movie.director}',
              style: TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Ano de Lançamento: ${movie.year}',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 16),
            Text(
              'Sinopse:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              movie.synopsis,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}