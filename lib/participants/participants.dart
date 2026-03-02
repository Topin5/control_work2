import 'package:control_work2/participants/list2.dart';
import 'package:flutter/material.dart';

class Participants extends StatelessWidget {
  const Participants({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Участники',
        style: TextStyle(
          height: 17, 
          fontWeight: FontWeight.bold)
        ),
        ),
        body: Padding(
          padding: EdgeInsets.all(35),
          child: ListView.builder(
            itemCount: (list2.length / 3).ceil(),
            itemBuilder: (context, rowIndex){
              int firstIndex = rowIndex*3;
              int secondIndex = firstIndex + 1;
              int thirdIndex = secondIndex + 1;

              return Padding(
                padding: EdgeInsets.only(bottom: 35),
                child:  Row(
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
                                  list2[firstIndex].image,
                                  height: 200,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 1,
                                  left: 0,
                                  child: Container(
                                    padding: EdgeInsets.all(6),
                                    color: Colors.black45,
                                    child: Text(
                                      list2[firstIndex].name,
                                      style: TextStyle(
                                        color: Colors.white
                                    ),
                                  ),
                                )
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => DetailPage(person: list2[firstIndex],) )
                          );
                        }, child: Text('Подробнее'))
                      ],
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: secondIndex < list2.length
                    ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.zero,
                          child: Stack(
                            children: [
                               Image.network(
                                  list2[secondIndex].image,
                                  height: 200,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  bottom: 0,
                                  left: 0,
                                  right: 1,
                                  child: Container(
                                    padding: EdgeInsets.all(6),
                                    color: Colors.black45,
                                    child: Text(
                                      list2[secondIndex].name,
                                      style: TextStyle(
                                        color: Colors.white
                                    ),
                                  ),
                                  ))
                            ],
                          ),
                        ),
                         ElevatedButton(onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => DetailPage(person: list2[secondIndex],) )
                          );
                        }, child: Text('Подробнее'))
                      ],
                    )
                    :SizedBox(),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                    child: thirdIndex < list2.length
                    ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.zero,
                          child: Stack(
                            children: [
                               Image.network(
                                  list2[thirdIndex].image,
                                  height: 200,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  bottom: 0,
                                  left: 0,
                                  right: 1,
                                  child: Container(
                                    padding: EdgeInsets.all(6),
                                    color: Colors.black45,
                                    child: Text(
                                      list2[thirdIndex].name,
                                      style: TextStyle(
                                        color: Colors.white
                                    ),
                                  ),
                                )
                              )
                            ],
                          ),
                        ),
                         ElevatedButton(onPressed: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => DetailPage(person: list2[thirdIndex],) )
                          );
                        }, child: Text('Подробнее'))
                      ],
                    )
                    :SizedBox(),
                    )
                ],
              ),
            );
          }            
        ),
      ),
    );
  }
}


class DetailPage extends StatelessWidget {

  final List2 person;
  const DetailPage ({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        leading: Text('Подробности'),
        title: Text(person.name)),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(person.image),
              SizedBox(height: 16),
              Text('Имя\n ${person.name}'),
              SizedBox(height: 10),
              Text('Дата рождения\n ${person.birthday}'),
              SizedBox(height: 10),
              Text('Место рождение\n ${person.birthPlace}'),
              SizedBox(height: 10),
              Text('Оброзование\n ${person.education}')
            ],
          ),
          ),
    );
  }
}