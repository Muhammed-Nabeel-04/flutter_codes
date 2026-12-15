import 'package:material_ui/material_ui.dart';
import 'package:test_app/blank_scree.dart';

class HomeProvider extends ChangeNotifier{
  void nextPage(BuildContext context){

  Navigator.push(context, MaterialPageRoute(builder: (_)=> BlankScree()));
  }


  int count = 0;

  void addd(){
    count ++;
    notifyListeners();
  }

  void subs(){
    count --;
    notifyListeners();
  }



  // void printing(){
  //   print('objecyyyyyyyt');
  // }
}