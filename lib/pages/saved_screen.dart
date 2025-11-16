import 'package:flutter/material.dart';
import 'package:reader_traceker/db/database_helper.dart';
import 'package:reader_traceker/models/book.dart';
import 'package:reader_traceker/utils/book_details_arguments.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text("Saved")

      // ),
      body: FutureBuilder(future: DatabaseHelper.instance.readAllBooks(), 
      builder: (context,snapshot) => snapshot.hasData 
      ? ListView.builder(itemCount: snapshot.data!.length,
        itemBuilder: (context,index){
          Book book = snapshot.data![index];

          return InkWell(
            onTap: ()  {
              Navigator.pushNamed(context, "/details",arguments:BookDetailsArguments(itemBook: book,isFromSavedScreen: true) );
            },
            child: Card(
              child: ListTile(
                title: Text(book.title),
                subtitle: Column(children: [Text(book.authors.join(", ")),
                            ElevatedButton.icon(onPressed:()async{
              
                      try{
                        book.isFavorite =!book.isFavorite;
                        await DatabaseHelper.instance.toggleFavoriteStatus(book.id, book.isFavorite).then((value)=>{
                          setState(() {
                            
                          })
                        });
                      }catch(e){
                        print("Erro $e");
                        
                      }},icon:   Icon(book.isFavorite ? Icons.favorite : Icons.favorite_outline ,color:book.isFavorite ? Colors.red: null) , label: Text(book.isFavorite ? "Favorite":"Add to Favorites" ))
              ]),
                trailing:  IconButton(icon: Icon(Icons.delete),onPressed: (){
                  DatabaseHelper.instance.deleteBook(book.id).then((value)=>{
                    setState((){
                      
                    })
                  });
                },),
                leading: Image.network(book.imageLinks['thumbnail'] ?? "",fit: BoxFit.cover,),
                
              ),
            ),
          );
        }) 
      : const CircularProgressIndicator()),

      );

            
    
  }
}