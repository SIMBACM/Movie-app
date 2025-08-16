import 'package:flutter/material.dart';
import 'package:movie_app/constants/colors.dart';
import 'package:movie_app/view/addmovies.dart';
import 'package:movie_app/viewmodel/Provider/movieprovider.dart';
import 'package:movie_app/widgets/dialogboxwidget.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    Provider.of<Movieprovider>(context, listen: false).getallmovies();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Movieprovider>(
      builder: (context, homemodel, child) => Scaffold(
        backgroundColor: CColors.backgrondcolor,
        appBar: AppBar(
          backgroundColor: CColors.AppBarcolor,
          title: Center(
            child: Text(
              "Movie watch list",
              style: TextStyle(color: CColors.backgrondcolor),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue,
          onPressed: () async {
            var result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => Addmovies()),
            );

            if (result == true) {
              Provider.of<Movieprovider>(context, listen: false).getallmovies();
            }
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
        body: ListView.builder(
          itemCount: homemodel.list.length,
          itemBuilder: (context, index) {
            final movie = homemodel.list[index];
            return Padding(
              padding: const EdgeInsets.only(top: 8.0, left: 5.0, right: 16.0),
              child: GestureDetector(
                onTap: () {
                  homemodel.toggleWatchedStatus(index);
                },
                child: Card(
                  elevation: 8.0,
                  color: movie.watched
                      ? const Color.fromARGB(255, 31, 201, 36)
                      : Colors.white,
                  child: ListTile(
                    leading: IconButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => CustomEditDialog(
                            title: 'Update the details',
                            moviecontroller: homemodel.editmovie,
                            descriptionController: homemodel.editdescription,
                            onSave: () {
                              homemodel.updatedata(context, movie);
                            },
                            onCancel: () {
                              Navigator.pop(context);
                            },
                          ),
                        );
                      },
                      icon: Icon(Icons.update),
                    ),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          movie.name.toString(),
                          style: TextStyle(fontSize: 15),
                        ),
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => DeleteConfirmationDialog(
                                title: 'Are you sure to delete it',
                                onDelete: () {
                                  homemodel.deletedatas(context, movie.id!);
                                },
                                onCancel: () {},
                              ),
                            );
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                    subtitle: Text(movie.description.toString()),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
