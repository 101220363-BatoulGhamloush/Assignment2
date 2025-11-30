import 'package:flutter/material.dart';

class Start_Screen extends StatelessWidget {
  final void Function() startScreen;
  const Start_Screen(this.startScreen,{super.key});
  @override
  Widget build(BuildContext context) {
  
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Discover your \n personality Type!"
          "\n💖🗺️\n 🗓️ 🧠",
          style: TextStyle(color:Colors.white,fontSize: 30),
          textAlign: TextAlign.center,
         
          ),
          ElevatedButton(
            onPressed:startScreen,
          child: Text("Start Test")
         
          )
        ],
      ),
    );
}
}