

import 'package:apli_flutter/router/barril_rutas.dart';
import 'package:flutter/material.dart';

void main(){
    runApp(Myapp());
}

class Myapp extends StatelessWidget{
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
       initialRoute: BarrilRutas.rutaInicial,
       routes: BarrilRutas.rutasBarril(),
    );
  }
}
