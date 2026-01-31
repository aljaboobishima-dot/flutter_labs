import 'package:flutter/material.dart';
import 'package:flutter_labs/loginPage.dart';
// ignore: unused_import
import'signup.dart';
import"homepage.dart";
// import 'test.dart';
void main()=>runApp(MyApp());
class MyApp extends StatelessWidget{
@override
Widget build(BuildContext context){
  return MaterialApp(
    title:'My App',
    home:loginPage());
}}
                                 