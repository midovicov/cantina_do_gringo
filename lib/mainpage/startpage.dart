import 'package:cantina_do_gringo/statics/design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Startpage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Container(
        width: xwidth(context),
        height: xheight(context),
        child: Center(
          child: xwidth(context) > xheight(context)
              ? GridView(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    //  mainAxisExtent: 2,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.5,
                  ),
                  children: [
                    InkWell(
                      onTap: () => Get.toNamed('/main'),
                      child: Container(
                        color: twitter,
                        child: Center(child: Text('THE SYSTEM')),
                      ),
                    ),
                    Container(
                      color: xyellow,
                      child: Center(child: Text('MENU')),
                    ),
                  ],
                )
              : ListView(
                  itemExtent: 2,
                  children: [
                    InkWell(
                      onTap: () => Get.toNamed('/main'),
                      child: Container(
                        height: xheight(context) / 4,
                        width: xwidth(context) / 4,
                        color: Colors.blue,
                        child: Center(child: Text('THE SYSTEM')),
                      ),
                    ),
                    Container(
                      height: xheight(context) / 4,
                      width: xwidth(context) / 4,
                      color: xblue,
                      child: Center(child: Text('MENU')),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
