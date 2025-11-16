import 'package:flutter/material.dart';
import 'package:reader_traceker/components/grid_widget.dart';
import 'package:reader_traceker/models/book.dart' show Book;
import 'package:reader_traceker/network/network.dart' show Network;
import 'package:reader_traceker/pages/detail_screen.dart';
import 'package:reader_traceker/utils/book_details_arguments.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Network network = Network();
  List<Book> _books = [];

  Future<void> _searchBooks(String query) async {
    try {
      List<Book> books = await network.searchBooks(query);
      setState(() {
        _books = books;
      });
    } catch (e) {
      throw Exception("Failed to load books");
    }
    // setState(() {

    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsGeometry.all(9),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search for a book",
                  suffixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                onSubmitted: (query) => _searchBooks(query),
              ),
            ),

            GridViewWidget(books: _books),
            // Expanded(child:
            //     SizedBox(
            //       width: double.infinity,
            //       child: ListView.builder(
            //         itemCount: _books.length,
            //         itemBuilder: (context,index){
            //           Book book =_books[index];
            //           return ListTile(
            //             title: Text(book.title),
            //         subtitle: Text((book.authors).join(", & ")),                  );

            //       }),
            //     )
            // )
          ],
        ),
      ),
    );
  }
}

