import 'package:flutter/material.dart';

class Ture extends StatelessWidget {
  const Ture({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Туры',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: 
         EdgeInsets.all(35),
        child: ListView(
          children: [
            buildTourItem(
              image:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTq-JyQyGzavpK5x-L-uCXLXHEzcpevFY0p0w&s',
              title: 'тур 2016 года',
            ),
            SizedBox(height: 20),

            buildTourItem(
              image:
                  'https://media.gettyimages.com/id/1724956053/photo/indio-california-brian-johnson-matt-laug-angus-young-and-cliff-williams-of-ac-dc-perform.jpg?s=612x612&w=0&k=20&c=TCpCrKRf3aCwq88VQfUygz3NARmR3TEvjf2QGRYz2nw=',
              title: 'тур 2023 года',
            ),
           SizedBox(height: 20),

            buildTourItem(
              image:
                  'https://media.gettyimages.com/id/85239773/photo/united-kingdom-wembley-arena-photo-of-brian-johnson-and-ac-dc-and-angus-young-and-ac-dc-angus.jpg?s=612x612&w=0&k=20&c=1kk1mj0goae-RysOn7J8S-lheeD5XerWr-XvrqRBPWE=',
              title: 'тур 1991 года',
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTourItem({
    required String image,
    required String title,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            Image.network(
              image,
              height: 300,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                color: Colors.black45,
                child: Text(
                  title,
                  style:  TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
         SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
           
          },
          child:  Text('Оформить заказ'),
        ),
      ],
    );
  }
}