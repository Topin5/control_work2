import 'package:flutter/material.dart';
import 'dart:math';
import 'package:control_work2/album/album_list.dart';
class Album extends StatelessWidget {
  const Album({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Альбомы',
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(30),
        child: ListView.builder(
          itemCount: (album.length / 2).ceil(),
          itemBuilder: (context, index) {
            int firstIndex = index *2;
            int secondIndex = firstIndex + 1;
            return Padding(
              padding: EdgeInsets.only(bottom: 15),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.zero,                  
                          child: Stack(
                            children: [                    
                          Image.network(
                            album[firstIndex].image,
                            height: 180,
                            fit: BoxFit.cover,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 35,
                              left: 0,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                color: Colors.black45,
                                child: Text(
                                  album[firstIndex].name,
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            )
                            ]
                          )
                        ),
                        ElevatedButton(onPressed: (){
                         final random = Random();
                         bool isSuccess = random.nextBool();
                         showDialog(
                          context: context, 
                          builder: (context){
                            return AlertDialog(
                              content: Text(
                                isSuccess
                                ? 'Оплата прошла успешна ✔'
                                : 'Оплата не прошла ❌'
                              ),
                              actions: [
                                TextButton(
                                  onPressed: (){
                                    Navigator.pop(context);
                                  } , child: Text('Ok'))
                              ],
                            );
                          }
                          );
                        }, child: Text('Купить')
                        ),
                      ],
                      
                    )
                    ),
                    SizedBox(width: 17,),

                    if(secondIndex < album.length)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ClipRRect(
                          borderRadius: BorderRadius.zero,                  
                          child: Stack(
                            children: [                    
                          Image.network(
                            album[secondIndex].image,
                            height: 180,
                            fit: BoxFit.cover,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 35,
                              left: 0,
                              child: Container(
                                padding: EdgeInsets.all(6),
                                color: Colors.black45,
                                child: Text(
                                  album[secondIndex].name,
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            )
                            ]
                          )
                        ),
                        ElevatedButton(onPressed: (){
                         final random = Random();
                         bool isSuccess = random.nextBool();
                         showDialog(
                          context: context, 
                          builder: (context){
                            return AlertDialog(
                              content: Text(
                                isSuccess
                                ? 'Оплата прошла успешна ✔'
                                : 'Оплата не прошла ❌'
                              ),
                              actions: [
                                TextButton(
                                  onPressed: (){
                                    Navigator.pop(context);
                                  } , child: Text('Ok'))
                              ],
                            );
                          }
                          );
                        }, child: Text('Купить')
                        ),
                        ],
                      ) )
                ],
              ),
              );
          },
          ),
      ),
    );
  }
}