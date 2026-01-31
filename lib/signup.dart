import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'loginPage.dart';
import"package:path/path.dart" as path;
import "package:shared_preferences/shared_preferences.dart";
import'package:image_picker/image_picker.dart';
import"dart:io";
class Signup extends StatefulWidget {
   Signup({super.key});
  @override
  State<Signup> createState() => _SignupState();}
class _SignupState extends State<Signup> {
final GlobalKey<FormState>formkey=GlobalKey();
String? gender = "male";
final TextEditingController passwordController=TextEditingController();
final TextEditingController userCOntoller =TextEditingController();
final TextEditingController cpass=TextEditingController();
bool flag=true;
@ override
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
  pickImage(ImageSource.gallery);
    },
    leading:  Icon(Icons.phone),
    title: Text(
      "gemally"
    ),
    )
  ],
);

});

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: Padding(
    padding: EdgeInsets.all(20),
   child: SingleChildScrollView(
   child: Form(
    key: formkey,
     child: Column(

     mainAxisAlignment: MainAxisAlignment.center,
     crossAxisAlignment: CrossAxisAlignment.center,

     children: [
       GestureDetector(
        onTap: showImagesource,
         child: CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage("img/tt.jpg"),
                backgroundColor: Colors.grey,
              ),
       ),
       SizedBox(height: 20),
       Row(
      mainAxisAlignment: MainAxisAlignment.center,
     crossAxisAlignment: CrossAxisAlignment.center,
       children: [
       Text("sign",
       style: TextStyle(
       color: Colors.black,
       fontSize: 32,
      fontWeight: FontWeight.bold,),),
      Text("up",
     style: TextStyle(
     color: Colors.red,
     fontSize: 32,
     fontWeight: FontWeight.bold,)),],),
     SizedBox(height: 20),
      Row( children: [ Expanded( child: TextFormField(
       
        controller: userCOntoller,
       validator: (value) {
        if(value!.isEmpty) {
      return "must be filles"; } },
       decoration: InputDecoration(

     labelText: "fname",
     prefixIcon: Icon(Icons.person),
     border: OutlineInputBorder(),),)),
       SizedBox(width: 10),
       Expanded(
      child: TextField(
       decoration: InputDecoration(
     labelText: "lname",
       prefixIcon: Icon(Icons.person),
       border: OutlineInputBorder(), ), ),), ],),SizedBox(height: 10),
       TextField(decoration: InputDecoration(
       labelText: "EMAIL",
       prefixIcon: Icon(Icons.email),
      border: OutlineInputBorder(),),),
     SizedBox(height: 10),
     TextFormField( 
      controller: passwordController,
      validator: (value){
       // if(value!.length!=8){
         // return "the eight message"; }
          },
      obscureText: flag,
      decoration: InputDecoration(
         border: OutlineInputBorder(),
     suffixIcon: IconButton(onPressed:(){
     setState((){
      flag=!flag; });}
     ,icon:Icon(flag?Icons.visibility:Icons.visibility_off)),
        labelText: "password",  ),), SizedBox(height: 10),
     TextFormField( 
      validator: (value) {
if (value !=passwordController.text){
  return"not match";}} ,
      decoration: InputDecoration(
     labelText: "confirm password",
     suffixIcon: Icon(Icons.visibility_off),
     border: OutlineInputBorder(),),),
     SizedBox(height: 10),
     Row( children: [Expanded( child: RadioListTile( title: Text("male"), value: "male", groupValue: gender, onChanged: (val) {
     setState(() {
       gender = val; });},),),
       Expanded(child: RadioListTile( title: Text("female"),value: "female", groupValue: gender, onChanged: (val) {
       setState(() {
       gender = val;});},),),], ),
       TextButton( onPressed: () {
      showDialog(
        barrierDismissible: false,
        context: context, builder: (context ){
          return AlertDialog(
            title:Text("PRIVACCY ploicy"),
            content:Text("PRIVACCY datial"), 
            actions: [
              TextButton(onPressed: (){
                Navigator.of(context).pop();
              }, child: Text("ok"))],  );});
       },child: Text("privacy policy",
      style: TextStyle(
      color: Colors.blue,
      decoration: TextDecoration.underline,),),),
       SizedBox( width: double.infinity,child: ElevatedButton(onPressed: ()async {
        if (formkey.currentState!.validate()){
          final prefs=await SharedPreferences.getInstance(); 
          await prefs.setString("username", userCOntoller.text);
          await prefs.setString("pass", passwordController.text);

        }},
     child: const Text('sign up'),),), SizedBox(height: 20),
      Row( mainAxisAlignment: MainAxisAlignment.center, children: [TextButton(onPressed: () {},child: Text('have an account?'),),
      TextButton( onPressed: () {
        Navigator.pop(context, MaterialPageRoute(builder: (context)=>loginPage()));
      },child: Text("login",style: TextStyle(
      color: Colors.blue,
      fontSize: 16,
       fontWeight: FontWeight.bold,))),],),],),),),));}}
      
