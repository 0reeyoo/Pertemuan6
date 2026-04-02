import 'package:flutter/material.dart';

void main() {
  runApp(const BookApp());
}

class Book {
  const Book({
    required this.title,
    required this.author,
    required this.description,
  });

  final String title;
  final String author;
  final String description;
}

const List<Book> books = <Book>[
  Book(
    title: 'Algorithms to Live By: The Computer Science of Human Decisions',
    author: 'Brian Christian',
    description:
        'A practical exploration of how computer science ideas can help people '
        'make better decisions in daily life.',
  ),
  Book(
    title: 'Beginning Programming All-in-One Desk Reference for Dummies',
    author: 'Wallace Wang',
    description:
        'Beginning Programming All In One Desk Reference For Dummies shows you '
        'how to decide what you want your program to do, turn your instructions '
        'into “machine language” that the computer understands, use programming '
        'best practices, explore the “how” and “why” of data structuring, and '
        'more. You’ll even get a look into various applications like database '
        'management, bioinformatics, computer security, and artificial '
        'intelligence. Soon you’ll realize that — wow! You’re a programmer!',
  ),
  Book(
    title: 'Streamlit for Data Science: Create interactive data apps in Python',
    author: 'Tyler Richards',
    description:
        'A hands-on guide to building interactive data science apps quickly '
        'using Python and Streamlit.',
  ),
  Book(
    title: 'Clean Code: A Handbook of Agile Software Craftsmanship',
    author: 'Robert C. Martin',
    description:
        'Classic software engineering book on writing readable, maintainable, '
        'and reliable code.',
  ),
  Book(
    title: 'The Pragmatic Programmer: Your Journey to Mastery',
    author: 'David Thomas, Andrew Hunt',
    description:
        'Timeless advice on software craftsmanship, habits, and practical '
        'thinking for developers.',
  ),
  Book(
    title: 'Code Complete: A Practical Handbook of Software Construction',
    author: 'Steve McConnell',
    description:
        'Comprehensive guide covering software construction practices from '
        'design to debugging.',
  ),
  Book(
    title: 'The Art of War',
    author: 'Sun Tzu',
    description:
        'Ancient strategy text with lessons on planning, leadership, and '
        'decision-making.',
  ),
  Book(
    title: 'On War',
    author: 'Carl von Clausewitz',
    description:
        'A foundational work on military strategy and theory with broad '
        'applications to complex planning.',
  ),
  Book(
    title: 'Band of Brothers',
    author: 'Stephen E. Ambrose',
    description:
        'Historical narrative about Easy Company in World War II, based on '
        'veteran accounts.',
  ),
  Book(
    title: 'Ghost Fleet: A Novel of the Next World War',
    author: 'P.W. Singer, August Cole',
    description:
        'A techno-thriller imagining future warfare, defense technology, and '
        'global conflict.',
  ),
];

class BookApp extends StatelessWidget {
  const BookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book List',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const BookListPage(),
    );
  }
}

class BookListPage extends StatelessWidget {
  const BookListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book List'),
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (BuildContext context, int index) {
          final Book book = books[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            title: Text(book.title),
            subtitle: Text(book.author),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<BookDetailPage>(
                  builder: (_) => BookDetailPage(book: book),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class BookDetailPage extends StatelessWidget {
  const BookDetailPage({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          book.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Title: ${book.title}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Author: ${book.author}',
              style: const TextStyle(
                fontSize: 22,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Description:',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              book.description,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Back'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Read the book'),
            ),
          ],
        ),
      ),
    );
  }
}
