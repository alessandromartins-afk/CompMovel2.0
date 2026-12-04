import 'package:flutter/material.dart';
import '../services/storage_service.dart';
class FormScreen extends StatefulWidget {
 const FormScreen({super.key});
 @override State<FormScreen> createState()=>_FormScreenState();
}
class _FormScreenState extends State<FormScreen>{
 final storage=StorageService(); final name=TextEditingController(); final email=TextEditingController(); bool loading=true; String? error; Future<void> pending=Future.value();
 @override void initState(){super.initState();load();}
 Future<void> load() async {try{final n=await storage.loadText('name');final e=await storage.loadText('email');if(mounted){name.text=n;email.text=e;}}catch(e){if(mounted)setState(()=>error='$e');}finally{if(mounted)setState(()=>loading=false);}}
 void save(String key,String value){pending=pending.then((_) async {try{await storage.saveText(key,value);}catch(e){if(mounted)setState(()=>error='$e');}});}
 @override void dispose(){name.dispose();email.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Formulário persistente')),body:ListView(padding:const EdgeInsets.all(16),children:[if(loading)const LinearProgressIndicator(),TextField(controller:name,enabled:!loading,decoration:const InputDecoration(labelText:'Nome'),onChanged:(v)=>save('name',v)),TextField(controller:email,enabled:!loading,keyboardType:TextInputType.emailAddress,decoration:const InputDecoration(labelText:'Email'),onChanged:(v)=>save('email',v)),const Text('Salvamento automático ao digitar.'),if(error!=null)Text(error!)]));
}
