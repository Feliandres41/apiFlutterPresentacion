

import 'package:apli_flutter/models/models.dart';
import 'package:apli_flutter/screen/pantalla_inicial.dart';
import 'package:flutter/material.dart';

class BarrilRutas {
    static final rutaInicial = '/';
    static final barril = <Models>[
        Models(
            ruta: '/',
            nombre: 'Pantalla inicial',
            pantalla: PantallaInicial()
            ),
    ];
    static Map<String,WidgetBuilder> rutasBarril(){
        Map<String,WidgetBuilder> rutasGeneradas={};
        for (final i in barril){
            rutasGeneradas[i.ruta]=(context)=>i.pantalla;
        }
        return rutasGeneradas;
    }
}
