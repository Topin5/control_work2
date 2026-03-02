import 'package:control_work2/lenta/list1.dart';
import 'package:flutter/material.dart';

class Lenta extends StatelessWidget {
  const Lenta({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Лента',
        style: TextStyle(
          height: 17, 
          fontWeight: FontWeight.bold)
          ),
          ),
         
          body: Padding(
            padding: EdgeInsets.all(5),
            child: ListView.builder(
              itemCount: (list1.length / 1).ceil(),
              itemBuilder: (context, rowIndex){
                int firstIndex = rowIndex *1;

                return Padding(
                  padding: EdgeInsets.only(bottom: 30),
                  child: Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.zero,
                          child: Image.network(
                            list1[firstIndex].photo,
                            height: 200,
                            fit: BoxFit.cover
                          ),
                        ),
                        SizedBox( height: 5),
                        Text(
                          list1[firstIndex].subtitle,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        )
                      ],
                    )
                    ),
                  );
              },
            ),
          ),       
    
    );
  }
}