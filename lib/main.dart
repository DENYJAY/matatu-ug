import 'dart:math';
import 'package:flutter/material.dart';
void main()=>runApp(const MaterialApp(debugShowCheckedModeBanner:false,home:Game()));
class C{int r,s;C(this.r,this.s);String get label=>r==15?'JOKER':r==14?'A':r==13?'K':r==12?'Q':r==11?'J':'$r';String get suit=>['♠','♥','♦','♣','★'][s];bool get red=>s==1||s==2;}
class Game extends StatefulWidget{const Game({super.key});State<Game> createState()=>_G();}
class _G extends State<Game>{
List<C> deck=[],you=[],cpu=[],pile=[];int suit=0,pick=0;String msg='Your turn';bool busy=false;
initState(){super.initState();start();}
void start(){deck=[for(int s=0;s<4;s++)for(int r=2;r<=14;r++)C(r,s),C(15,4),C(15,4)]..shuffle();
you=deck.sublist(0,7);cpu=deck.sublist(7,14);deck.removeRange(0,14);
C first;do{first=deck.removeAt(0);}while(first.r==15||first.r==2||first.r==14);
pile=[first];suit=first.s;pick=0;msg='Your turn';busy=false;setState((){});}
C get top=>pile.last;
bool can(C c)=>pick>0?(c.r==2||c.r==15):(c.r==14||c.r==15||c.s==suit||c.r==top.r);
void draw(List<C> hand,int n){for(int i=0;i<n;i++){if(deck.isEmpty){deck=pile.sublist(0,pile.length-1)..shuffle();pile=[top];}if(deck.isNotEmpty)hand.add(deck.removeAt(0));}}
Future<void> play(C c,bool mine)async{
(mine?you:cpu).remove(c);pile.add(c);suit=c.s;
if(c.r==2)pick+=2; if(c.r==15)pick+=5;
if((mine?you:cpu).isEmpty){msg=mine?'🎉 YOU WIN!':'Computer wins';setState((){});return;}
if(c.r==14||c.r==15){
 if(mine){int? s=await showDialog<int>(context:context,builder:(_)=>AlertDialog(title:const Text('Choose suit'),content:Row(mainAxisAlignment:MainAxisAlignment.spaceEvenly,children:[for(int i=0;i<4;i++)TextButton(onPressed:()=>Navigator.pop(context,i),child:Text(['♠','♥','♦','♣'][i],style:TextStyle(fontSize:32,color:i==1||i==2?Colors.red:Colors.black)))])));
 suit=s??0;}
 else{var counts=[0,0,0,0];for(var x in cpu)if(x.s<4)counts[x.s]++;suit=counts.indexOf(counts.reduce(max));}
}
bool again=c.r==8||c.r==11;
msg=mine?(again?'Skip! Play again':'Computer thinking...'):(again?'Computer skips you!':'Your turn');
setState((){});
if(mine&&!again)cpuTurn();
if(!mine&&again){await Future.delayed(const Duration(seconds:1));cpuTurn();}
}
Future<void> cpuTurn()async{busy=true;setState((){});
await Future.delayed(const Duration(seconds:1));
var moves=cpu.where(can).toList();
if(moves.isEmpty){int n=pick>0?pick:1;draw(cpu,n);pick=0;msg='Computer picked $n. Your turn';busy=false;setState((){});return;}
moves.sort((a,b)=>b.r.compareTo(a.r));busy=false;play(moves.first,false);}
void myDraw(){if(busy||you.isEmpty)return;int n=pick>0?pick:1;draw(you,n);pick=0;msg='You picked $n';setState((){});cpuTurn();}
Widget card(C c,{bool tap=false})=>GestureDetector(onTap:tap&&can(c)&&!busy?()=>play(c,true):null,
child:Container(width:58,height:84,margin:const EdgeInsets.all(3),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(8),border:Border.all(color:tap&&can(c)?Colors.green:Colors.grey,width:tap&&can(c)?3:1)),
child:Center(child:Text('${c.label}\n${c.suit}',textAlign:TextAlign.center,style:TextStyle(fontSize:c.r==15?13:20,fontWeight:FontWeight.bold,color:c.red||c.r==15?Colors.red:Colors.black)))));
build(BuildContext context)=>Scaffold(backgroundColor:Colors.green.shade800,
appBar:AppBar(title:const Text('Matatu Card Game'),backgroundColor:Colors.green.shade900,actions:[IconButton(icon:const Icon(Icons.refresh),onPressed:start)]),
body:Column(children:[
const SizedBox(height:10),Text('Computer: ${cpu.length} cards',style:const TextStyle(color:Colors.white,fontSize:18)),
Row(mainAxisAlignment:MainAxisAlignment.center,children:[for(int i=0;i<min(cpu.length,10);i++)Container(width:34,height:50,margin:const EdgeInsets.all(2),decoration:BoxDecoration(color:Colors.blue.shade900,borderRadius:BorderRadius.circular(6),border:Border.all(color:Colors.white)))]),
const Spacer(),
Text(msg,style:const TextStyle(color:Colors.white,fontSize:20,fontWeight:FontWeight.bold)),
if(pick>0)Text('Pick $pick or play 2/Joker!',style:const TextStyle(color:Colors.yellow,fontSize:16)),
const SizedBox(height:10),
Row(mainAxisAlignment:MainAxisAlignment.center,children:[card(top),const SizedBox(width:20),
ElevatedButton(onPressed:myDraw,child:Text(pick>0?'Pick $pick':'Draw'))]),
Text('Suit: ${['♠','♥','♦','♣'][suit]}',style:const TextStyle(color:Colors.white,fontSize:18)),
const Spacer(),
Text('You: ${you.length} cards',style:const TextStyle(color:Colors.white,fontSize:18)),
SizedBox(height:110,child:SingleChildScrollView(scrollDirection:Axis.horizontal,child:Row(children:[for(var c in you)card(c,tap:true)]))),
const SizedBox(height:10)]));}
