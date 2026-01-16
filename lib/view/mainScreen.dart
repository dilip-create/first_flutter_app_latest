import 'package:flutter/material.dart';
import '../controller/fetchMemo.dart';

class MainScreen extends StatefulWidget {
   MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool isLoading = false;
  String? imgURL;              // nullable
  int count = 0;
  void initState() {
    super.initState();
    UpdateImg(); // auto load first image
  }
  void UpdateImg() async {
    setState(() {
      isLoading = true;
    });

    final result = await FetchMemo.fetchNewapi();

    setState(() {
      imgURL = result['image'];
      count = result['count'];
      isLoading = false;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 120,),
          Text('Memo #$count', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),),
          SizedBox(height: 10,),
          Text("Target 30 memos", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),),
          SizedBox(height: 20,),

          isLoading ?
              //code for ProgressBarLoding Start
                Container(width: MediaQuery.of(context).size.width, height: 300,
                    child: Center(
                      child: SizedBox(height: 60, width: 60, child: CircularProgressIndicator() ) ,
                    )
                )
              //code for ProgressBarLoding END
          :
              Image.network(
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.fitHeight,
                  height: 300,
                imgURL!,)

          ,
          SizedBox(height: 30,),
          ElevatedButton(onPressed: (){
            UpdateImg();
          }, child: Container(
              height: 50,
              width: 500,
              child: Center(child: Text("More Fun!", style: TextStyle(fontSize: 20, color: Colors.blue),)))),
          TextButton(onPressed: (){}, child: Text("Text Button")),
          OutlinedButton(onPressed: (){}, child: Text("OutLine Button")),
          Spacer(),
          Text("APP CREATED BY", style: TextStyle(fontSize: 20),),
          SizedBox(height: 10,),
          Text("Code with DK", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
          SizedBox(height: 10,),
        ],
      ),
    );
  }
}
