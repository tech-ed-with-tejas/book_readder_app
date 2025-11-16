import 'package:flutter/material.dart';
import 'package:reader_traceker/db/database_helper.dart';
import 'package:reader_traceker/models/book.dart' show Book;
import 'package:reader_traceker/utils/book_details_arguments.dart';
import 'package:sqflite/sqlite_api.dart';

class BookDetailsScreen extends StatefulWidget {
  const BookDetailsScreen({super.key});

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {



  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as BookDetailsArguments;
    final bool isFromSavedScreen = args.isFromSavedScreen;
    final Book book = args.itemBook;
    final theme = Theme.of(context).textTheme;
    return  Scaffold(
      appBar: AppBar(title: Text(book.title),backgroundColor: Theme.of(context).colorScheme.inversePrimary,),
      body: SingleChildScrollView(
        child: Column(
          children: [
          if (book.imageLinks.isNotEmpty)
          Padding (
                              padding: const EdgeInsets.all(18.0),
                              child: Image.network(
                                book.imageLinks['thumbnail'] ?? "", fit :BoxFit.cover
                              ),
                             
                            ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(book.title,style: theme.headlineSmall,),
                  Text(book.authors.join(", "),style: theme.labelLarge,),
                  Text("Published: ${book.publishedDate}",style: theme.bodySmall,),
                  Text("Page count: ${book.pageCount}",style: theme.bodySmall,),
              
                ],
              ),
            ),
          ),
          SizedBox(
            child: !isFromSavedScreen 
            ? ElevatedButton(onPressed: () async {
                  try{
                    int savedInt = await DatabaseHelper.instance.insert(book);
                    SnackBar scnackbar = SnackBar(content: Text("Book saved $savedInt"));
                    ScaffoldMessenger.of(context).showSnackBar(scnackbar);

                  }catch(e) {
                    print("Error saving book: $e");
                  }
                }, child: Text("Save")) 
            :  ElevatedButton.icon(onPressed: () async {

                      try{
                        book.isFavorite =!book.isFavorite;
                        await DatabaseHelper.instance.toggleFavoriteStatus(book.id, book.isFavorite).then((value)=>{
                          setState(() {
                            
                          })
                        });
                      }catch(e){
                        print("Erro $e");
                        
                      }
                }, icon: Icon(book.isFavorite ? Icons.favorite : Icons.favorite_outline,color:book.isFavorite ? Colors.red: null),label: Text("Favorites"),),
          ),
          
          SizedBox(height: 10,),

          Text("Description",style: theme.titleMedium,),
                    SizedBox(height: 10,),

          Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              border: Border.all(color: Theme.of(context).colorScheme.secondary),
              color: Theme.of(context).colorScheme.secondary.withAlpha(4),
            ),
            child: Text(book.description),
          )

          ],
        ),
      ),
    );
  }
}