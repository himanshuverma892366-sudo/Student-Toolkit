import 'package:flutter/material.dart';

class CgpaCalculatorScreen extends StatefulWidget {
  const CgpaCalculatorScreen({super.key});

  @override
  State<CgpaCalculatorScreen> createState() => _CgpaCalculatorScreenState();
}

class _CgpaCalculatorScreenState extends State<CgpaCalculatorScreen> {
  final controllers = List.generate(5, (_) => TextEditingController());
  String cgpa = "";
  String percentage = "";

  void calculate() {
    double sum = 0;
    for (final c in controllers) {
      sum += double.tryParse(c.text) ?? 0;
    }
    final result = sum / 5;
    setState(() {
      cgpa = result.toStringAsFixed(2);
      percentage = (result * 9.5).toStringAsFixed(2);
    });
  }

  void clearAll() {
    for (final c in controllers) c.clear();
    setState(() {
      cgpa = "";
      percentage = "";
    });
  }

  Widget field(String label, TextEditingController c) => Padding(
    padding: const EdgeInsets.only(bottom:12),
    child: TextField(
      controller: c,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.school),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    ),
  );

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text("🎓 CGPA Calculator"),centerTitle:true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(children:[
              CircleAvatar(radius:35,backgroundColor:Colors.white,child:Icon(Icons.school,size:40,color:Colors.indigo)),
              SizedBox(height:12),
              Text("CGPA Calculator",style:TextStyle(color:Colors.white,fontSize:24,fontWeight:FontWeight.bold)),
            ]),
          ),
          const SizedBox(height:20),
          for(int i=0;i<5;i++) field("Subject ${i+1} GPA",controllers[i]),
          const SizedBox(height:10),
          SizedBox(width:double.infinity,height:50,child:ElevatedButton(onPressed:calculate,child:const Text("Calculate"))),
          const SizedBox(height:10),
          SizedBox(width:double.infinity,height:50,child:ElevatedButton(onPressed:clearAll,style:ElevatedButton.styleFrom(backgroundColor:Colors.red),child:const Text("Clear"))),
          const SizedBox(height:20),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation:5,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(children:[
                const Text("CGPA",style:TextStyle(fontSize:18)),
                Text(cgpa.isEmpty?"--":cgpa,style:const TextStyle(fontSize:34,fontWeight:FontWeight.bold,color:Colors.indigo)),
                const SizedBox(height:10),
                const Text("Percentage",style:TextStyle(fontSize:18)),
                Text(percentage.isEmpty?"--":"$percentage%",style:const TextStyle(fontSize:30,fontWeight:FontWeight.bold,color:Colors.green)),
              ]),
            ),
          )
        ]),
      ),
    );
  }
}
