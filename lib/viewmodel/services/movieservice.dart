import 'package:movie_app/model/moviemodel.dart';
import 'package:movie_app/viewmodel/repository/movierepository.dart';

class Movieservice {
  Movierepository? repository;

  Movieservice() {
    repository = Movierepository();
  }

  // Create data

  savedata(Moviemodel movie) async {
    return await repository!.insertdata('MOVIE', movie.moviemodel());
  }

  // read data

  readdata() async {
    return await repository!.readdata('MOVIE');
  }

  // readdata by id

  readdatabyid(movieid) async {
    return await repository!.readdatabyid('MOVIE', movieid);
  }

  //  update by id

  updatemovie(Moviemodel model) async {
    return await repository!.updatedata('MOVIE', model.moviemodel());
  }

  // delete the id
  deletemovie(movieid) async {
    return await repository!.deldata('MOVIE', movieid);
  }
}
