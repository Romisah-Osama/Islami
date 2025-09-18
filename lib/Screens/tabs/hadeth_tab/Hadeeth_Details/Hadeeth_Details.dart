import 'package:flutter/material.dart';
import 'package:route/core/Extension/Extension.dart';
import 'package:route/core/models/Hadeeth_Class.dart';

class HadeethDetails extends StatelessWidget {
  static String route = 'HadeethDetails';
  HadeethDetails({super.key});
  Hadeeth? hadeeth;
  @override
  Widget build(BuildContext context) {
    hadeeth??= ModalRoute.of(context)!.settings.arguments as Hadeeth;
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Text('hadeeth ${hadeeth?.hadeethNum}'),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 16),
          child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back)),
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 34),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset('assets/images/img_10.png'),
                      Expanded(
                        child: Text(
                          hadeeth!.title,
                          style: context.appTextTheme.bodyLarge,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Image.asset('assets/images/img_11.png'),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(hadeeth!.body, style: context.appTextTheme.bodyMedium!.copyWith(height: 2),textDirection: TextDirection.rtl,textAlign: TextAlign.center,),
                  )
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: 112,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  image: DecorationImage(
                      image: AssetImage('assets/images/img_12.png'),
                      fit: BoxFit.cover)),
            ),
          )
        ],
      ),
    );
  }
}
