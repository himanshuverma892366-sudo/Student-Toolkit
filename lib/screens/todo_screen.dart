import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class TodoScreen extends StatefulWidget{
  const TodoScreen({super.key});
  @override State<TodoScreen> createState()=>_TodoScreenState();
}
class _TodoScreenState extends State<TodoScreen>{
  final taskController=TextEditingController();
  List<Map<String,dynamic>> tasks=[];
  @override void initState(){super.initState();loadTasks();}
  Future<void> saveTasks() async{final p=await SharedPreferences.getInstance();await p.setString("tasks",jsonEncode(tasks));}
  Future<void> loadTasks() async{final p=await SharedPreferences.getInstance();final d=p.getString("tasks");if(d!=null){setState(()=>tasks=List<Map<String,dynamic>>.from(jsonDecode(d)));}}
  void addTask(){if(taskController.text.trim().isEmpty)return;setState((){tasks.add({"title":taskController.text.trim(),"done":false});taskController.clear();});saveTasks();}
  void clearAll(){setState(()=>tasks.clear());saveTasks();}
  @override Widget build(BuildContext c){
    return Scaffold(
        appBar:AppBar(title:const Text("📝 To-Do List"),centerTitle:true,actions:[IconButton(icon:const Icon(Icons.delete_forever),onPressed:(){
          showDialog(context:c,builder:(_)=>AlertDialog(title:const Text("Clear all tasks?"),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text("No")),ElevatedButton(onPressed:(){clearAll();Navigator.pop(c);},child:const Text("Yes"))]));
        })]),
        body:Padding(
            padding:const EdgeInsets.all(16),
            child:Column(children:[
              Container(decoration:BoxDecoration(color:Colors.blue,borderRadius:BorderRadius.circular(18)),padding:const EdgeInsets.all(16),child:const Row(children:[CircleAvatar(backgroundColor:Colors.white,child:Icon(Icons.checklist,color:Colors.blue)),SizedBox(width:12),Text("My Tasks",style:TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.bold))])),
              const SizedBox(height:16),
              TextField(controller:taskController,decoration:InputDecoration(hintText:"Enter Task",border:OutlineInputBorder(borderRadius:BorderRadius.circular(15)),suffixIcon:IconButton(icon:const Icon(Icons.add_circle,color:Colors.blue),onPressed:addTask))),
              const SizedBox(height:16),
              Expanded(child:tasks.isEmpty?const Center(child:Text("No Tasks Yet",style:TextStyle(fontSize:22,fontWeight:FontWeight.bold,color:Colors.grey))):ListView.builder(itemCount:tasks.length,itemBuilder:(ctx,i)=>Dismissible(
                  key:Key(tasks[i]["title"]+i.toString()),
                  background:Container(color:Colors.red),
                  onDismissed:(_){setState(()=>tasks.removeAt(i));saveTasks();},
                  child:Card(shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(15)),child:CheckboxListTile(value:tasks[i]["done"],onChanged:(v){setState(()=>tasks[i]["done"]=v);saveTasks();},title:Text(tasks[i]["title"],style:TextStyle(decoration:tasks[i]["done"]?TextDecoration.lineThrough:null)),secondary:const Icon(Icons.task_alt,color:Colors.green)))))),
            ])));
  }
}
