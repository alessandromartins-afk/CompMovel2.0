import 'package:flutter/material.dart';
import '../services/storage_service.dart';
class PageScreen extends StatefulWidget {
 const PageScreen({super.key});
 @override State<PageScreen> createState() => _PageScreenState();
}
class _PageScreenState extends State<PageScreen> {
 final storage = StorageService(); String selected = ''; bool busy = true; String? error;
 @override void initState(){super.initState(); load();}
 Future<void> load() async {try {final value = await storage.loadText('last_page'); if(mounted) setState(()=>selected=value);} catch(e){if(mounted)setState(()=>error='$e');} finally{if(mounted)setState(()=>busy=false);}}
 Future<void> select(String value) async {if(busy)return;setState(()=>busy=true);try{await storage.saveText('last_page',value);if(mounted)setState(()=>selected=value);}catch(e){if(mounted)setState(()=>error='$e');}finally{if(mounted)setState(()=>busy=false);}}
 @override Widget build(BuildContext context)=>Scaffold(appBar: AppBar(title: const Text('Última página')),body: ListView(padding: const EdgeInsets.all(16),children:[if(busy) const LinearProgressIndicator(),Text(selected.isEmpty?'Nenhuma página selecionada':'Selecionada: $selected'),for(final page in ['Página A','Página B','Página C']) ElevatedButton(onPressed:busy?null:()=>select(page),child:Text(page)),if(error!=null)Text(error!)]));
}
