


import 'dart:convert';

import 'package:http/http.dart' as http;

class Apiconsumi {
    static Future <List<Map<String, dynamic>>> getJson() async{
        final url=Uri.parse('http://10.4.58.140:8000/api/contactos');
        final myResponse=await http.get(url);
        if(myResponse.statusCode==200){
            print(myResponse.body);
            final List<dynamic> datos=jsonDecode(myResponse.body);
            return datos.cast<Map<String, dynamic>>();
        }
        else{
            print("algo falló");
            return [{"Message":"error"}];
        }

    }
}
