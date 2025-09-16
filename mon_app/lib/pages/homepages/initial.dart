import 'package:flutter/material.dart';
import 'package:mon_app/pages/button.dart';

class InitialPage extends StatefulWidget {
  const InitialPage({super.key});

  @override
  State<InitialPage> createState() =>  InitialPageState();
}

class  InitialPageState extends State<InitialPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body:Padding(
        padding: EdgeInsets.all(40),
        child:  Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height *0.6,
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Cheesy',
                  style: TextStyle(
                    color: Colors.orange,
                    fontFamily: 'EduNS',
                    fontSize: 40,
                    fontWeight: FontWeight.w700
                  ),
                ),
                Center(
                  child: 
                    Text(
                      'Every kind of dessert, cake SWEETS & all goodies together',
                      style: TextStyle(
                        fontSize: 15,
                        fontFamily: 'EduNS'
                      ),
                      textAlign: TextAlign.center,
                    )
                  ,
                )
              ],
            ),
          ),
          SizedBox(
            child: Column(
              spacing: 10,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height*0.07,
                  child: LoginButton(labelText: 'Login', onPressed: (){
                    Navigator.pushNamed(context, '/login');
                  },),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height*0.07,
                  child: ExploreButton(labelText: 'Explore', onPressed: (){
                    
                  },),
                )
                
              ],
            ),
        
          )
        ],
      ) ,
      )
    );
  }
}

class LoginButton extends Button{
  const LoginButton({
    super.key,
    required super.labelText,
    super.onPressed
  });
 @override
 ButtonStyle getStyle(BuildContext context, ) {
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

class ExploreButton extends Button{
  const ExploreButton({
    super.key,
    required super.labelText,
    super.onPressed,
  });

  @override
  ButtonStyle getStyle(BuildContext context) {
    return ElevatedButton.styleFrom(
      elevation: 0,
      side: BorderSide(
        color: Colors.orange
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      )
    );
  }
}