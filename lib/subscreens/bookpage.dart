import 'dart:io' as image;
import 'dart:io';

import 'package:flutter/material.dart';
import '../controller/dbHelper.dart';
import '../model/book.dart';

class Bookpage extends StatefulWidget {
  const Bookpage({super.key});

  @override
  State<Bookpage> createState() => _BookpageState();
}

class _BookpageState extends State<Bookpage> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(future: Dbhelper.getBooks(),
     builder: (context,snapshot){
      if(! snapshot.hasData){
        return CircularProgressIndicator();
      }
      final books=snapshot.data;
      if (books!.isEmpty){
        return Center(child: Text('No books yet'),);
      }
      return GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.65),
        itemCount: books.length,
         itemBuilder: (context,index){
          return _cardBuilder(books[index]);
         }
         );
     }
     );
  }
  Widget _cardBuilder(Book book){
    return Card(
      elevation: 3,
      child: Column(children: [
        Expanded(child: Image.file(File(book.imagePath),fit: BoxFit.cover,width: double.infinity,)),
        Text(book.name),
        Text('${book.price.toString()}\$'),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(onPressed: (){
              updateBook(book);
              setState(() {
                
              });
            }, icon: Icon(Icons.edit,color: Colors.green,)),
            IconButton(onPressed: ()async{
              await Dbhelper.deleteBook(book.id!);
              setState(() {});
            }, icon: Icon(Icons.delete,color: Colors.red,)),
          ],
        )
      ],),
    );
  }
  void updateBook(Book book){
    TextEditingController nameController=TextEditingController(text: book.name);
    TextEditingController authorController=TextEditingController(text: book.author);
    TextEditingController priceController=TextEditingController(text: book.price.toString());
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text('update book'),
        content: Column(children: [
          TextField(controller: nameController,),
          TextField(controller: authorController,),
          TextField(controller: priceController,),
        ],
        ),
        actions: [
          TextButton(onPressed: () async{
            book.name=nameController.text;
            book.author=authorController.text;
            book.price=double.tryParse(priceController.text)??0;
            await Dbhelper.updateBook(book);
            Navigator.pop(context);
            setState(() {
            });
          }, child: Text('update')),
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('Cancel')),
        ],
      );
    });
  }
}