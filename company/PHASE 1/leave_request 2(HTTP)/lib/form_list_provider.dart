import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class FormListProvider extends ChangeNotifier {
  Color textColor(String typeofLeave) {
    if (typeofLeave == "Casual") {
      return Colors.black;
    } else if (typeofLeave == "Sick") {
      return Colors.red;
    } else {
      return Colors.blue;
    }
  }


  Icon selectIcon(String status){
    if (status == 'pending'){
      return Icon(Icons.access_time, color:Colors.black ,);
    }
    else if (status == 'Approve'){
      return Icon(Icons.check, color: Colors.green,);
    }
    else {
    return  Icon(Icons.close, color: Colors.red);
    }
  }

  Future<void> logout() async{
    await FirebaseAuth.instance.signOut();
  }

  // Future<void> withdraw(List<DataModel> items, int idx, DataModel r, repo,) async {
  //     items.removeAt(idx);
  //   try {
  //     await repo.deleteRequest(r.id!);
  //   } catch (e) {
  //     if (!mounted) return;
      
  //       items.insert(idx.clamp(0, items.length), r);
  //       ScaffoldMessenger.of(context)
  //           .showSnackBar(SnackBar(content: Text("Could not delete")));
     
  //   }
  //   notifyListeners();
  // }

}
