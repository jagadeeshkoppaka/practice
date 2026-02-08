import 'package:flutter/material.dart';
import 'package:practise/Provider/provider.dart';
import 'package:provider/provider.dart';

class LoginScreenProvider extends StatefulWidget {
  const LoginScreenProvider({super.key});

  @override
  State<LoginScreenProvider> createState() => _LoginScreenProviderState();
}

class _LoginScreenProviderState extends State<LoginScreenProvider> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LoginProvider>(context);
    return Scaffold(
        body: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            decoration: InputDecoration(border: OutlineInputBorder()),
          ),
          SizedBox(
            height: 10,
          ),
          TextField(
            decoration: InputDecoration(border: OutlineInputBorder()),
          ),
          SizedBox(
            height: 10,
          ),
          DropdownButton<String>(
              value: selectedValue,
              items: ["Apple", "Banana"].map((value) {
                return DropdownMenuItem(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                selectedValue = value ?? "";
                setState(() {});
              }),
          SizedBox(
            height: 10,
          ),
          ElevatedButton(
              onPressed: () {
                provider.doLogin();
              },
              child: provider.isLoading
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : Text("Login"))
        ],
      ),
    ));
  }
}
