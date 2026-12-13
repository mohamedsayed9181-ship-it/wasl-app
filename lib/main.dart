import 'package:flutter/material.dart';
void main()=>runApp(const MyApp());
class MyApp extends StatelessWidget{
 const MyApp({super.key});
 @override Widget build(BuildContext c)=>MaterialApp(
  debugShowCheckedModeBanner:false,
  home:Directionality(textDirection:TextDirection.rtl,child:Scaffold(
   appBar:AppBar(title:const Text('وصل المدينة'),backgroundColor:Colors.green),
   body:Center(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
    const Icon(Icons.delivery_dining,size:100,color:Colors.green),
    const SizedBox(height:20),
    const Text('وصل المدينة',style:TextStyle(fontSize:36,fontWeight:FontWeight.bold)),
    const SizedBox(height:10),
    const Text('اطلب اللي انت عايزه وهنوصلهولك لحد البيت',style:TextStyle(fontSize:18)),
    const SizedBox(height:30),
    ElevatedButton(onPressed:(){},child:const Text('اطلب دلوقتي')),
   ])),
  )),
 );
}
