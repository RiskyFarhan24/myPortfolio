import 'package:flutter/material.dart';
import 'package:portofolio_testing/model/myProject_koleksi.dart';

class MyProject extends StatelessWidget {
  final ReusableProject reusableProject;

  const MyProject({
    super.key, required this.reusableProject
  });

  

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.fromLTRB(50, 20, 20, 0),
                child: Text(
                  reusableProject.judul,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 192, 189, 189)),
                ),
              ),
              Container(
                width: 600,
                margin: EdgeInsets.only(top: 15, left: 50),
                child: Text(
                  reusableProject.deskripsi,
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                      fontSize: 15,
                      color: Colors.white),
                ),
              )
            ],
          ),
        ),
        Expanded(
            flex: 1,
            child: Container(
              margin: EdgeInsets.only(bottom: 50, right: 50),
              child: Image.asset(
                fit: BoxFit.cover,
                reusableProject.image,
              ),
            ))
      ],
    );
  }
}
