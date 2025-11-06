import 'package:first_app/components/choice_card.dart';
import 'package:first_app/models/form_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SelectFormPage extends StatefulWidget {
  const SelectFormPage({super.key});

  @override
  State<SelectFormPage> createState() => _SelectFormPageState();
}

class _SelectFormPageState extends State<SelectFormPage> {
  bool isMember = false;
  bool isAllYouCanEat = false;
  int noodleType = 0;
  int drinkType = 0;

  @override
  void initState() {
    super.initState();
    isMember = context.read<FormModel>().isMember;
    isAllYouCanEat = context.read<FormModel>().isAllYouCanEat;
    noodleType = context.read<FormModel>().noodleType;
    drinkType = context.read<FormModel>().drinkType;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Select Form Page'),
      ),
      body: Center(
        child: Column(
          children: [
            SwitchListTile(
              activeColor: Theme.of(context).colorScheme.inversePrimary,
              title: Text('Membership'),
              value: isMember,
              onChanged: (bool? value) {
                setState(() {
                  isMember = value!;
                  context.read<FormModel>().isMember = value;
                });
              },
            ),
            CheckboxListTile(
              activeColor: Theme.of(context).colorScheme.inversePrimary,
              title: Text('All you can eat'),
              value: isAllYouCanEat,
              onChanged: (bool? value) {
                setState(() {
                  isAllYouCanEat = value!;
                  context.read<FormModel>().isAllYouCanEat = value;
                });
              },
            ),
            ChoiceCard(
              choiceData: ChoiceData(
                title: "Favorite noodles",
                choices: ["Senyai", "Senlek", "Senmee", "Bamee"],
                groupValue: noodleType,
                onChanged: (int newValue) {
                  setState(() {
                    noodleType = newValue;
                    context.read<FormModel>().noodleType = newValue;
                  });
                },
              ),
            ),
            ChoiceCard(
              choiceData: ChoiceData(
                title: "DrinkType",
                choices: ["Hot", "Iced", "Frappe"],
                groupValue: drinkType,
                onChanged: (int newValue) {
                  setState(() {
                    drinkType = newValue;
                    context.read<FormModel>().drinkType = newValue;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
