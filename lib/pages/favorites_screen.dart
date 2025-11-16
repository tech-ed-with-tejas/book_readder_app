import 'package:flutter/material.dart';
import 'package:reader_traceker/db/database_helper.dart';
import 'package:reader_traceker/models/book.dart';
import 'package:sqflite/sqflite.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body : FutureBuilder(future: DatabaseHelper.instance.getFavoriteBook(), builder: (context,snapshot){

        if (snapshot.connectionState== ConnectionState.waiting) {

          return Center(child: CircularProgressIndicator());


        }
        else if (snapshot.hasError){
;                    return Center(child: CircularProgressIndicator());


        }
        else if (snapshot.hasData && snapshot.data!.isNotEmpty) {

          List<Book> favBooks = snapshot.data!;

          return  ListView.builder(
            itemCount: favBooks.length,
            
            itemBuilder: (context,index){
              Book book = favBooks[index];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(child: ListTile(
                  leading: Image.network(book.imageLinks['thumbnail'] ?? "",fit:BoxFit.cover),
                  title: Text(book.authors.join(", ")),
                  trailing: const Icon(Icons.favorite,color: Colors.red)
                  ,
                
                ),),
              );
            });

        }
        else {
          return Center(child: Text("No favarite book availabe"));
        }
      })

            
    );
  }
}