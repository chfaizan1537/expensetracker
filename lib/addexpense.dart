import 'package:flutter/material.dart';
import 'curvedhader.dart';
class model {
  String name;
  int expense;
  String category;
  model({required this.category, required this.expense, required this.name});
}

class addexp extends StatefulWidget {
  const addexp({super.key});

  @override
  State<addexp> createState() => _addexpState();
}

class _addexpState extends State<addexp> {
  TextEditingController name = TextEditingController();
  TextEditingController expense = TextEditingController();
  TextEditingController category = TextEditingController();
  List<model> data = [];
  void addexpense() {
    if(name==null &&expense==null &&category==null){
      AlertDialog(
        title: Text('Please enter valid information'),
      );
    }
    setState(() {
      data.add(
        model(
          category: category.text,
          expense: int.tryParse(expense.text) ?? 0,
          name: name.text,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SingleChildScrollView(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CurvedHeader(),
            SizedBox(height: 20,),
          Stack(
            clipBehavior: Clip.none,
            children: [
        
              Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(colors: [Colors.purpleAccent,Colors.deepPurpleAccent],begin: Alignment.topCenter,end: Alignment.bottomCenter)
              ),
              margin: EdgeInsetsGeometry.all(10),
              child: Padding(
                padding: EdgeInsetsGeometry.only(top: 80,bottom: 30),
                child: Column(
                  children: [
                    // SizedBox(height: 300,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 300,
                          child: TextField(
        
                            controller: name,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              prefixIcon: Icon(Icons.person_rounded,color: Colors.blue,),
                              hintText: 'Enter Name of Expense',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 300,
                          child: TextField(
                            keyboardType: TextInputType.number,
                            controller: expense,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
        
                              prefixIcon: Icon(Icons.monetization_on_outlined,color: Colors.green,),
                              hintText: 'Enter Amount of Expense',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 300,
                          child: TextField(
        
                            controller: category,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              prefixIcon: Icon(Icons.category,color: Colors.black,),
                              hintText: 'Enter Category',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 80),
                    SizedBox(
                     height: 50,
                      width: 150,
                      child: ElevatedButton(

                          onPressed: () {
                        addexpense();
                        Navigator.pop(context,data);
                      }, child: Text('Add Expense',style: TextStyle(color: Colors.black),)),
                    ),
                  ],
                ),
              ),
            ),
              Positioned(
        
        top: -20,
                  child: Image(image: AssetImage('assets/p.png'),height: 100,))
            ],
          )
          ],
        ),
      ),
    );
  }
}
