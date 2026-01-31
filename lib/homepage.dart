import 'package:flutter/material.dart';
import 'package:flutter_labs/controller/dbHelper.dart';
import 'package:flutter_labs/model/book.dart';
import 'package:flutter_labs/subscreens/bookpage.dart';
import"package:path/path.dart" as path;
import "package:shared_preferences/shared_preferences.dart";
import'package:image_picker/image_picker.dart';
import"dart:io";
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';  
class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _HomepageState();
} 

class _HomepageState extends State<Homepage> {
  List<Widget> pages=[
     Bookpage(),
    Center(child:Text("search")),
    Center(child:Text("account")),
  ];
  int  currentIndex=0;
  final ImagePicker? picker=ImagePicker();
Future<void> pickImage(ImageSource source)async{
final XFile? image=await picker!. pickImage(source:source);

setState(() {
  SelectedImage=File(image!.path);
});
  }
  final TextEditingController nameController=TextEditingController();
  final TextEditingController authorController=TextEditingController();
  final TextEditingController priceController=TextEditingController();

  void saveBook()async{
print("saveBookCAALLED");
if(SelectedImage==null){

  print("image is null");

}
Book book =Book(
name:nameController.text,
author:authorController.text,
price:double.tryParse(priceController.text) ??0,
imagePath:SelectedImage!.path,
);
int id=await Dbhelper.insertBook(book);
if(id>0){

  print("insert ");

}
else{
  print("insert falid");
}

  }
File?SelectedImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer:Drawer(
child:ListView(
  children: [
    UserAccountsDrawerHeader(accountName: Text("shima"), accountEmail: Text("emal.com"),
    currentAccountPicture: CircleAvatar(backgroundImage: AssetImage("img/tt.jpg"),),),
    ListTile(
leading: Icon(Icons.settings),
onTap: () {} ,
title:Text("setting")
    ),
    ListTile(
leading: Icon(Icons.phone),
onTap: () {} ,
title:Text("phone")
    ),
    ListTile(
leading: Icon(Icons.abc),
onTap: () {} ,
title:Text("cntact us"    ),)
  ],
),
      ),
appBar: AppBar(title: Text("pagehome"),
 backgroundColor: Colors.purple,
     ),
    body:pages[currentIndex],
     floatingActionButton: FloatingActionButton(onPressed: (){
      showDialog(      
        barrierDismissible: false,
        context: context, builder: (context ){
          return AlertDialog(
             title:Text("AddBook"),
            content:Column(
               mainAxisSize: MainAxisSize.min,children: [
            
    TextField(
      controller: nameController,
      decoration: InputDecoration(
border: OutlineInputBorder())),
TextField(
  controller: authorController,
  decoration: InputDecoration(
border: OutlineInputBorder()),),
TextField(
  controller: priceController,
  decoration: InputDecoration(
border: OutlineInputBorder()),),
ElevatedButton(onPressed:(){

  pickImage(ImageSource.gallery);
}, child: Text("pikimagr"),)
]),
actions: [
              TextButton(onPressed: (){
                saveBook();
                Navigator.of(context).pop();
              }, child: Text("ok"))], 
               )
              ;
 
        });},child: Icon(Icons.add),),
    
            
     bottomNavigationBar:BottomNavigationBar(
      currentIndex:currentIndex,
     selectedItemColor :Colors.purple,
     onTap:(index){
      setState(() {
        currentIndex=index;
      });
     },
    items:[
BottomNavigationBarItem(icon: Icon(Icons.home),label:"home"),
BottomNavigationBarItem(icon: Icon(Icons.search),label:"search"),
BottomNavigationBarItem(icon: Icon(Icons.person),label:"account")
]
    )); 
  }
}