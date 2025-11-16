import 'package:reader_traceker/models/book.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
 static const _databaseName = "books_database2.db";
 static const _databaseVersion =2;
 static const _tableName = "bookstable";


 DatabaseHelper._privateConstructor();
 static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
 static  Database? _database;


 Future<Database> get database async{
  _database ??= await _initDatabase();
  return _database!;
 }

 _initDatabase() async{

  String path=await getDatabasesPath();
  String dbPath=path + _databaseName;
  return await openDatabase(dbPath,version: _databaseVersion,onCreate: _onCreate);
 }

    Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        authors TEXT NOT NULL,
        publisher TEXT,
        publishedDate TEXT,
        description TEXT,
        industryIdentifiers TEXT,
        pageCount INTEGER,
        favorite INTEGER DEFAULT 0,
        language TEXT,
        imageLinks TEXT,
        previewLink TEXT,
        infoLink TEXT
      )
    ''');
  }


  Future<int> insert(Book book) async {
    Database db = await instance.database;
    return await db.insert(_tableName, book.toJson());
  }
  Future<List<Book>> readAllBooks() async {
    Database db = await instance.database;
    var books = await db.query(_tableName);
    List<Book> bookList = books.isNotEmpty
        ? books.map((c) => Book.fromJsonDatabase(c)).toList()
        : [];
    return bookList;
  }


  Future<int> toggleFavoriteStatus(String id,bool isFavorite) async {
    Database db = await instance.database;
    return await db.update(_tableName,{"favorite": isFavorite ? 1 : 0},where : "id=?", whereArgs: [id]);
    
  }

  Future<int> deleteBook(String id) async {
    Database db = await instance.database;
    return await db.delete(_tableName, where: "id=?", whereArgs: [id]);
  }


  Future<List<Book>> getFavoriteBook() async {
    Database db = await instance.database;
    var books = await db.query(_tableName, where: "favorite=?", whereArgs: [1]);
    return  books.isNotEmpty 
    ? books.map((book)=>Book.fromJsonDatabase(book)).toList()
    :[];
    
  }
}
