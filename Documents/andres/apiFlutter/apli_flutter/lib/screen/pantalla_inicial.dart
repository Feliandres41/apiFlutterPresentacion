

import 'package:apli_flutter/api/apiConsumi.dart';
import 'package:flutter/material.dart';


class PantallaInicial extends StatelessWidget{
  const PantallaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    Apiconsumi.getJson();
    return Scaffold(
        body: Center(
            child: FutureBuilder(
                future: Apiconsumi.getJson(),
                builder: (context, contactos){
                    if(contactos.hasData){
                        return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                            Text('Nombre: ${contactos.data![2]["nombre"]}'),
                            Image(image: NetworkImage("${contactos.data![2]["src"]}"))
                        ],);
                    }
                    return CircularProgressIndicator();
                }
            )

        )
    );
  }
}
