import 'package:flutter/material.dart';
void main()=>runApp(const MyApp());
class MyApp extends StatelessWidget{const MyApp({super.key});
@override Widget build(BuildContext c)=>const MaterialApp(debugShowCheckedModeBanner:false,home:Home());}
class Home extends StatefulWidget{const Home({super.key});
@override State<Home> createState()=>_Home();}
class _Home extends State<Home>{
String city='All';String q='';
final routes=[
['Kampala','Kampala - Entebbe','Old Taxi Park','UGX 5,000','Kampala, Kajjansi, Entebbe'],
['Kampala','Kampala - Mukono','New Taxi Park','UGX 3,000','Kampala, Banda, Bweyogerere, Mukono'],
['Kampala','Kampala - Wakiso','Old Taxi Park','UGX 2,500','Kampala, Nansana, Wakiso'],
['Gulu','Gulu - Kampala','Gulu Bus Park','UGX 30,000*','Gulu, Karuma, Nakasongola, Kampala'],
['Gulu','Gulu - Lira','Gulu Bus Park','UGX 15,000*','Gulu, Kamdini, Lira'],
['Gulu','Gulu - Kitgum','Gulu Taxi Park','UGX 20,000*','Gulu, Pader, Kitgum'],
['Gulu','Gulu - Pader','Gulu Taxi Park','UGX 12,000*','Gulu, Awere, Pader'],
];
@override Widget build(BuildContext c){
final list=routes.where((r)=>(city=='All'||r[0]==city)&&r[1].toLowerCase().contains(q.toLowerCase())).toList();
return Scaffold(appBar:AppBar(title:const Text('Matatu UG'),backgroundColor:Colors.amber),
body:Column(children:[
Padding(padding:const EdgeInsets.all(12),child:TextField(decoration:const InputDecoration(hintText:'Search town, e.g. Gulu',prefixIcon:Icon(Icons.search),border:OutlineInputBorder()),onChanged:(v)=>setState(()=>q=v))),
Wrap(spacing:8,children:['All','Kampala','Gulu'].map((x)=>ChoiceChip(label:Text(x),selected:city==x,onSelected:(_)=>setState(()=>city=x))).toList()),
Expanded(child:list.isEmpty?const Center(child:Text('No route found')):ListView.builder(itemCount:list.length,itemBuilder:(c,i){final r=list[i];
return Card(margin:const EdgeInsets.all(8),child:ListTile(leading:const Icon(Icons.directions_bus,color:Colors.orange),title:Text(r[1],style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text('Stage: ${r[2]}'),trailing:Text(r[3]),
onTap:()=>showDialog(context:c,builder:(_)=>AlertDialog(title:Text(r[1]),content:Text('Stage: ${r[2]}\nFare: ${r[3]}\nStops: ${r[4]}\n\n* fare to confirm'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('Close'))]))));})),
]));}}
