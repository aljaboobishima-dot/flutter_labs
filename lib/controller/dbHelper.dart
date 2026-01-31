import "package:sqflite/sqflite.dart";
import"package:path/path.dart";
import"../model/book.dart";
class Dbhelper {
  static Database?_db;
  static Future<Database>get database async{
        if(_db!=null)
        return _db!;
        _db=await initDB();
   return _db!;
  }
  static Future<Database>initDB()async{
String path=join(await getDatabasesPath(),"b.db");
return openDatabase(path,version: 1,onCreate: (db,version){
return db.execute('''
create table books(
id integer primary key AUTOINCREMENT,
name text,
authoe text,
price real,
imagePath text)''');
}); }

  static Future<int>insertBook(Book book)async{
 final db=await database;
 int id=await db.insert("books", book.toMap());
 print('Book inserted with I= $id');
 return id;
  }
  static Future<List<Book>> getBooks()async{
final db=await database;
final List<Map<String,dynamic>>maps=await db.query("books");
return List.generate(maps.length, (i) {
  return Book(
  id:maps[i]['id'],
  name:maps[i]['name'],
  author:maps[i]['authoe'],
  price:maps[i]['price'],
  imagePath:maps[i]['imagePath'],);
}
);
  }
static Future<void>deleteBook(int id)async{
 final db=await database;
 await db.delete('books', 
 where: 'id=?'
 ,whereArgs: [id],);
  }
static Future<void>updateBook(Book book)async{
 final db=await database;
await db.update(
  'books',
  book.toMap(),
  where: 'id=?'
 ,whereArgs: [book.id],);
  }
}