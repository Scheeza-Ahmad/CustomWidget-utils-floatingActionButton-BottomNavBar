import 'package:customwidget/utils/app_Strings.dart';
import 'package:customwidget/widgets/custom_button.dart';
import 'package:customwidget/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

//Utils main woh cheezain ati hain jaisa ka text aur images aur fonts waghaira jo ka bar bar use hota hai
//widgets main custom widgets banta hai
//floating action button
//bottom navigation bar
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyWidget(), debugShowCheckedModeBanner: false);
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  var cont = TextEditingController();
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
        ],
      ),
      body: Column(
        children: [
          CustomButton(
            customTap: () {
              setState(() {
                count++;
              });
            },
            color: Colors.red,
            text: AppStrings.text,
          ),
          SizedBox(height: 30),
          CustomTextfield(
            controller: cont,
            hint: "abc@gmail.com",
            label: "Email",
            backgroundColor: Colors.blue,
            textColor: Colors.black,
            width: 300,
            height: 50,
            keyboardType: TextInputType.emailAddress,
          ),
          // FloatingActionButton(onPressed: () {}, child: Text('$count')),
        ],
      ),
    );
  }
}
