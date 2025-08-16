import 'package:flutter/material.dart';
import 'package:movie_app/constants/colors.dart';
import 'package:movie_app/viewmodel/Provider/movieprovider.dart';
import 'package:movie_app/widgets/buttonwidgets.dart';
import 'package:movie_app/widgets/textfieldwidgets.dart';
import 'package:provider/provider.dart';

class Addmovies extends StatefulWidget {
  const Addmovies({super.key});

  @override
  State<Addmovies> createState() => _AddmoviesState();
}

class _AddmoviesState extends State<Addmovies> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Movieprovider>(
      builder: (context, moviemodel, child) => Scaffold(
        backgroundColor: CColors.backgrondcolor,
        appBar: AppBar(
          backgroundColor: CColors.AppBarcolor,
          title: Center(
            child: Text(
              "ADD MOVIE",
              style: TextStyle(color: CColors.backgrondcolor),
            ),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFieldWidget(
                controller: moviemodel.moviename,
                labelText: 'Movie name',
                hintText: 'Enter the movie name',
              ),
              SizedBox(height: 10),
              TextFieldWidget(
                controller: moviemodel.refer,
                labelText: 'How you know about the movie',
                hintText: 'Eg:Refered by friend',
              ),
              SizedBox(height: 10),
              CustomElevatedButton(
                onPressed: () async {
                  final isSaved = await moviemodel.savefunction(context);
                  if (isSaved) {
                    Navigator.pop(
                      context,
                      true,
                    ); 
                  }
                },
                buttonText: 'Save the movie',
                backgroundColor: CColors.AppBarcolor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
