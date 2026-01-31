class Book {
int? id;
String name;
String author;
double price;
String imagePath;
Book({
this.id,
required this.name, 
required this.author,
required this.price,
required this.imagePath
});
Map<String,dynamic>toMap(){
return{
  "id":id,
  "name":name,
  "authoe":author,
  "price":price,     
  "imagePath":imagePath
};
}}   