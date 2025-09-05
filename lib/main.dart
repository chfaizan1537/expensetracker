import 'package:flutter/material.dart';
import 'addexpense.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: home());
  }
}

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  List recieveddata = [];
  int tota = 0;
  void calculate() {
    tota = 0;
    for (var iteam in recieveddata) {
      final model totalexpense = iteam as model;
      tota += totalexpense.expense;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          List result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => addexp()),
          );
          if (result != null && result != '') {
            setState(() {
              recieveddata.addAll(result);
              calculate();
            });
          }
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(title: Text('Expense Tracker')),
      body: Column(
        children: [
          SizedBox(height: 30),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo, Colors.deepPurple],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            height: 200,
            width: 350,
            child: Column(
              children: [
                SizedBox(height: 40),
                Text(
                  'Total Expense ',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // SizedBox(width: 5,),
                    Text(
                      '$tota\$',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Image(image: AssetImage('assets/img1.png'),height: 80,width: 100,)
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          Expanded(
            child: ListView.builder(
              itemCount: recieveddata.length,
              itemBuilder: (context, index) {
                final iteam = recieveddata[index] as model;

                return Dismissible(
                  key: ValueKey(iteam.name), // better key than index
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) {
                    final removedItem = recieveddata[index] as model;

                    setState(() {
                      recieveddata.removeAt(index); // remove from list
                      tota -= removedItem.expense; // deduct from total
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${removedItem.name} deleted')),
                    );
                  },
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Icon(Icons.delete, color: Colors.white, size: 30),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Card(
                      elevation: 16,
                      shadowColor: Colors.black,
                      color: Colors.grey.shade300,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: ListTile(
                          title: Text(iteam.name.toUpperCase()),
                          leading: CircleAvatar(
                            child: Text('${iteam.category[0]}'),
                          ),
                          trailing: Text(
                            '${iteam.expense}\$',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                              fontSize: 15,
                            ),
                          ),
                          subtitle: Text('${iteam.category}'),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
