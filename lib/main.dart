import "package:flutter/material.dart";

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<String> imageList =[
      "https://imgs.search.brave.com/5nLBLCrVTAvOHypqy7wNlXoHBxeaebCFNhbwScT6YRA/rs:fit:500:0:0:0/g:ce/aHR0cHM6Ly90aW1l/c29maW5kaWEuaW5k/aWF0aW1lcy5jb20v/cGhvdG8vNjkyNTQ5/NDcuY21z",
      "https://imgs.search.brave.com/smemZIBb5Ag1KfT32uRelwIehW_qdiJKILY4dGg0atY/rs:fit:500:0:0:0/g:ce/aHR0cHM6Ly9pbWFn/ZXMuaWNjLWNyaWNr/ZXQuY29tL2ltYWdl/L3VwbG9hZC90X3Jh/dGlvM180LXNpemUy/MC92MTc0MTkwNDQ5/MC9wcmQvYWtmbTlj/bjl2bGQwanFwOHF1/ZzU.jpeg",
      "https://imgs.search.brave.com/MG_eoRggmwuxbmHExXzhy4KBF8feTBYOpE1OjyxHju4/rs:fit:500:0:0:0/g:ce/aHR0cHM6Ly9zdGF0/aWMuaW5kaWF0dm5l/d3MuY29tL2lucy13/ZWIvaW1hZ2VzL3Jh/aHVsLTE1Mzg1NjQy/OTAuanBn",
  ];
  Map<String, String> obj = {"name": "Chaitanya", "Age": "22"};
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Image app"),
          centerTitle: true,
          backgroundColor: Colors.yellow,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(imageList[currentIndex], height: 200, width: 200),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (currentIndex < imageList.length-1) {
                    currentIndex++;
                  } else {
                    currentIndex = 0;
                  }
                  setState(() {});
                },
                child: Text(
                  "Next",
                  style: TextStyle(fontSize: 30),
                ),
              ),
              SizedBox(height: 30,),
              Text(
                "Name : ${obj['name']}",
                style: TextStyle(fontSize: 30),
              ),
              SizedBox(height: 30,),
              Text("Age : ${obj['Age']}",
              style: TextStyle(fontSize: 30),),
            ],
          ),
        ),
      ),
    );
  }
}
