import 'package:first_app/components/name_card.dart';
import 'package:first_app/models/namecard_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NameCardPage extends StatefulWidget {
  @override
  State<NameCardPage> createState() => _NameCardPageState();
}

class _NameCardPageState extends State<NameCardPage> {
  final List<dynamic> nameList = [
    [
      'Winai Nadee',
      'xx / xx / xxxx',
      'https://m.media-amazon.com/images/I/91XactvSu5L._SL1500_.jpg',
    ],
    [
      'Paul Smith',
      'xx / xx / xxxx',
      'https://m.media-amazon.com/images/I/91XactvSu5L._SL1500_.jpg',
    ],
    [
      'Orville Gibson',
      'xx / xx / xxxx',
      'https://m.media-amazon.com/images/I/91XactvSu5L._SL1500_.jpg',
    ],
    [
      'Leo Fender',
      'xx / xx / xxxx',
      'https://m.media-amazon.com/images/I/91XactvSu5L._SL1500_.jpg',
    ],
    [
      'Les Paul',
      'xx / xx / xxxx',
      'https://m.media-amazon.com/images/I/91XactvSu5L._SL1500_.jpg',
    ],
  ];

  String _chooseCard1 = '';
  String _chooseCard2 = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Name Card Page'),
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () async {
                String result = await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CardListPage(nameList: nameList),
                  ),
                );

                context.read<NamecardModel>().Card1 = result;
              },
              child: Consumer<NamecardModel>(
                builder: (context, nameCard, child) {
                  return Text('Select card : ${nameCard.Card1}');
                },
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                String result = await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CardListPage(nameList: nameList),
                  ),
                );

                context.read<NamecardModel>().Card2 = result;
              },
              child: Consumer<NamecardModel>(
                builder: (context, nameCard, child) {
                  return Text('Select card : ${nameCard.Card2}');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CardListPage extends StatelessWidget {
  const CardListPage({super.key, required this.nameList});

  final List<dynamic> nameList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Select Name Card Page'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(8.0),
        itemCount: nameList.length,
        itemBuilder: (context, index) {
          return NameCard(
            data: NameCardData(
              name: nameList[index][0],
              dob: nameList[index][1],
              imageUrl: nameList[index][2],
            ),
          );
        },
      ),
    );
  }
}
