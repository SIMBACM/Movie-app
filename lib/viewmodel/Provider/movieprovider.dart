import 'package:flutter/material.dart';
import 'package:movie_app/model/moviemodel.dart';
import 'package:movie_app/viewmodel/services/movieservice.dart';

class Movieprovider extends ChangeNotifier {
  TextEditingController moviename = TextEditingController();
  TextEditingController refer = TextEditingController();
  TextEditingController editmovie = TextEditingController();
  TextEditingController editdescription = TextEditingController();
  TextEditingController delmovie = TextEditingController();
  TextEditingController deldescription = TextEditingController();
  final movieservice = Movieservice();
  var movie;
  List<Moviemodel> list = [];

  // Save data function

  Future<bool> savefunction(BuildContext context) async {
    var moviemodel = Moviemodel(name: moviename.text, description: refer.text);
    var result = await movieservice.savedata(moviemodel);

    if (result > 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Data saved")));
      return true; // Success
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Data failed")));
      return false; // Failure
    }
  }

  // Read data function

  Future<void> getallmovies() async {
    list.clear();
    var movie = await movieservice.readdata();
    movie.forEach((movie) {
      var moviemodel = Moviemodel(
        id: movie['id'],
        name: movie['name'],
        description: movie['description'],
      );
      list.add(moviemodel);
    });
    notifyListeners();
  }

  // function for update

  Future<void> updatedata(
    BuildContext context,
    Moviemodel selectedmovie,
  ) async {
    var updateddatas = await Moviemodel(
      id: selectedmovie.id,
      name: editmovie.text,
      description: editdescription.text,
    );
    var result = await movieservice.updatemovie(updateddatas);
    print(result);

    if (result > 0) {
      Navigator.pop(context);
      getallmovies();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Updation completed")));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Updation failed")));
    }
    notifyListeners();
  }

  // function for deleteing item

  Future<void> deletedatas(BuildContext context, int movieid) async {
    var result = await movieservice.deletemovie(movieid);
    print(result);
    Navigator.pop(context);
    getallmovies();
    if (result > 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Deletion completed")));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Deletion failed")));
    }
  }

  void toggleWatchedStatus(int index) {
    list[index].watched = !list[index].watched;
    notifyListeners();
  }
}
