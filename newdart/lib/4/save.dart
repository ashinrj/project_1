import 'package:flutter/material.dart';
import 'package:newdart/5/sort.dart';

class Save extends StatefulWidget {
  const Save({super.key});

  @override
  State<Save> createState() => _SaveState();
}

class _SaveState extends State<Save> {
  TextEditingController Namecontroller = TextEditingController();

  TextEditingController Agecontroller = TextEditingController();

  FocusNode nameFocus = FocusNode();
  FocusNode ageFocus = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add A New User',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 15),
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue.shade300,
                child: Icon(Icons.person_3_outlined, size: 50),
              ),
            ),
            SizedBox(height: 15),
            Text('Name', style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            customTextformfield(
              text: 'Name',
              control: Namecontroller,
              focusnode: nameFocus,
              nextfocusnode: ageFocus,
              validator: (value) {
                if (Namecontroller.text.isEmpty) {
                  return 'please enter your Name';
                } else {
                  return null;
                }
              },
            ),
            SizedBox(height: 15),
            Text('Age', style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            customTextformfield(
              text: 'Age',
              control: Namecontroller,
              focusnode: nameFocus,
              nextfocusnode: ageFocus,
              validator: (value) {
                if (Namecontroller.text.isEmpty) {
                  return 'please enter your Age';
                } else {
                  return null;
                }
              },
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade300,
                  ),

                  onPressed: () {},
                  child: Text('cancel'),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),

                  onPressed: () {},
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Sort()),
                      );
                    },
                    child: Text('save', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget customTextformfield({
    String? text,
    TextEditingController? control,
    String? Function(String?)? validator,
    FocusNode? focusnode,
    FocusNode? nextfocusnode,
  }) {
    return TextFormField(
      validator: validator,
      focusNode: focusnode,
      onFieldSubmitted: (_) {
        if (nextfocusnode != null) {
          FocusScope.of(context).requestFocus(nextfocusnode);
        } else {
          FocusScope.of(context).unfocus();
        }
      },
      controller: control,

      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        hintText: text,
      ),
    );
  }
}
