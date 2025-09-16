import 'package:flutter/material.dart';
import 'package:mon_app/pages/button.dart';
import 'package:mon_app/pages/widget.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(30),
        child: Center(
          child: ListView(
            children: [
              ListTile(
                title: Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'EduNS'
                  ),
                  textAlign: TextAlign.center,
                
                ),
                subtitle: Container(
                  width: MediaQuery.of(context).size.width  ,
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'type your informations to get your account and books many desserts',
                    style: TextStyle(
                      fontFamily: 'EduNS'
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height *0.5 ,
                child: Column(
                  spacing: 30,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    TextField(
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        hint: Text('UserName'),
                        prefixIcon: Icon(Icons.person_3_outlined),
                        border: OutlineInputBorder()
                      ),
                    ),
                    TextField(
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        hint: Text('Password'),
                        prefixIcon: Icon(Icons.visibility_off),
                        border: OutlineInputBorder()
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width ,
                      child: SubmitButton(labelText: 'Submit', onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ExplorePage(),)
                        );
                      },),
                    )
                  ],
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}

class SubmitButton extends Button{
  const SubmitButton({
    super.key,
    required super.labelText,
    super.onPressed
  });

  @override
  ButtonStyle getStyle(BuildContext context) {
    
    return ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Colors.orange,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
      )
    );
  }
}
