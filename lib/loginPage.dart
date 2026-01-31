import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import'signup.dart';
import 'homepage.dart';
import"dart:io";
import"package:path/path.dart" as path;
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
class loginPage extends StatefulWidget {
   loginPage({super.key});
  @override
  State<loginPage> createState() => _loginPageState();
}
class _loginPageState extends State<loginPage> {
final TextEditingController usercotrollre=TextEditingController();
final TextEditingController passrcotrollre=TextEditingController();
void initState(){
  super.initState();
  laodSaveImage();
}
Future<void>laodSaveImage()async{
  final prefs=await SharedPreferences.getInstance();
 String? saveimage=prefs.getString("profil");
 setState(() {
   SelectedImage=File(saveimage!);
 });
}
Future <String>saveImage(XFile image)async{
final Directory=await getApplicationDocumentsDirectory();
final filename=path.basename(image.path);
final SavedImage=await File(image.path).copy('${Directory.path}/$filename');
return SavedImage.path;
}
final ImagePicker? picker=ImagePicker();
Future<void> pickImage(ImageSource source)async{
final XFile? image=await picker!. pickImage(source:source);
final imagepath=await saveImage(image!);
if(imagepath==null) return;
final prefs=await SharedPreferences.getInstance();
prefs.setString("profil",imagepath);
setState(() {
  SelectedImage=File(imagepath);
});
  }
File?SelectedImage;
void  showImagesource(){
showModalBottomSheet(context: context, builder: (context){
return Column(
   mainAxisSize: MainAxisSize.min,
  children: [
    ListTile(
    onTap: ()  {
  Navigator.pop(context);
  pickImage(ImageSource.camera);
    },
    leading:  Icon(Icons.camera),
    title: Text(
      "Camer"
    ),),
    ListTile(
    onTap: (){
Navigator.pop(context);
  pickImage(ImageSource.gallery);     },
    leading:  Icon(Icons.phone),
    title: Text("gemally"),)],);});}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body :  Padding(
      padding: const EdgeInsets.all(20),child:Center(child:SingleChildScrollView(
      child:SingleChildScrollView(
        child: Form(
          child: Column(                
            
            mainAxisAlignment:MainAxisAlignment.center ,
            crossAxisAlignment: CrossAxisAlignment.center,
            children:[
            SizedBox(height: 50,),
            GestureDetector(
            onTap: showImagesource,
         child: CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage("img/tt.jpg"),
                backgroundColor: Colors.grey,
              ),
       ),
            Row(
          
            mainAxisAlignment:MainAxisAlignment.center , 
            crossAxisAlignment: CrossAxisAlignment.center,
              children: [Text('HELLO',
            
            style:TextStyle(
             color:Colors.black,
             fontSize:32,fontWeight:  
             FontWeight.bold),),
             Text('.',style:TextStyle(
             color:Color.fromARGB(215, 162, 10, 10),
             fontSize:32,fontWeight:
             FontWeight.bold),),
            ],),
            SizedBox(height:20),
            TextFormField( 
            controller:usercotrollre,
              decoration :InputDecoration(
              labelText: 'user name',
              prefixIcon: Icon(Icons.person),
              border:OutlineInputBorder()
            ),),
            SizedBox(height:20),
            TextFormField(
              controller:passrcotrollre, 
              decoration :InputDecoration(
              labelText: 'password',
              prefixIcon: Icon(Icons.remove_red_eye),
              border:OutlineInputBorder()
            ),),
            const SizedBox(height:20,),
            SizedBox(
              width:double.infinity,
              child:ElevatedButton(onPressed: ()async{
                final prefs=await SharedPreferences.getInstance();
                String? name=prefs.getString("username");
                String? pa=prefs.getString("pass");
                print(name);
                print(pa);
                if(usercotrollre.text==name&& passrcotrollre.text==pa){
                  if(!context.mounted) return;
             Navigator.push(context, MaterialPageRoute(builder: (context)=>Homepage()));

              }
              else{
                showDialog(context:context,builder:(context){
                  return AlertDialog(
                    title: Text("this not correct"),
                    content: Text("not good"),
                    actions:[
                  TextButton(onPressed: (){
                    Navigator.of(context).pop(); },
                      child:Text("ok"),
                   ) ]
                  );                                                              
                }
                );
              }
              },
              child: const Text('home page'))),
               SizedBox(
              width:double.infinity,
              child:ElevatedButton(onPressed: ()async{
                final prefs=await SharedPreferences.getInstance();
                String? name=prefs.getString("username");
                String? pa=prefs.getString("pass");
                if(usercotrollre.text==name&& passrcotrollre.text==pa){
                  if(!context.mounted) return;
             Navigator.push(context, MaterialPageRoute(builder: (context)=>Signup()));

              }
              else{
                showDialog(context:context,builder:(context){
                  return AlertDialog(
                    title: Text("this not correct"),
                    content: Text("not good"),
                    actions:[
                  TextButton(onPressed: (){
                    Navigator.of(context).pop(); },
                      child:Text("ok"),
                   ) ]);});}},
              child: const Text('login in')),),
             Row( 
              mainAxisAlignment: MainAxisAlignment.end,
              children: [   
               TextButton(onPressed:(){}, child: Text('Forgot password'))   
              ],)
            ],),
        ),
      ),
    ),),));
  }
}