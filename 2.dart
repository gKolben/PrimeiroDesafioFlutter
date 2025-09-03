import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Book {
  String title;
  String author;

  Book({required this.title, required this.author});
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Livros',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: BookScreen(),
    );
  }
}

class BookScreen extends StatefulWidget {
  @override
  _BookScreenState createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  final List<Book> books = [];
  final TextEditingController titleController = TextEditingController();
  final TextEditingController authorController = TextEditingController();

  void _addBook() {
    if (titleController.text.isNotEmpty && authorController.text.isNotEmpty) {
      setState(() {
        books.add(Book(
          title: titleController.text,
          author: authorController.text,
        ));
        titleController.clear();
        authorController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cadastro de Livros'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Título do Livro',
              ),
            ),
            TextField(
              controller: authorController,
              decoration: InputDecoration(
                labelText: 'Autor do Livro',
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _addBook,
              child: Text('Cadastrar Livro'),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(books[index].title),
                    subtitle: Text('Autor: ${books[index].author}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}