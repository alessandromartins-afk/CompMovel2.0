import 'package:flutter/material.dart';
import '../services/storage_service.dart';
class CartScreen extends StatefulWidget {
 const CartScreen({super.key});
 @override State<CartScreen> createState() => _CartScreenState();
}
class _CartScreenState extends State<CartScreen> {
 final storage = StorageService();
 final controller = TextEditingController();
 List<String> items = []; bool busy = true; String? error;
 @override void initState() { super.initState(); load(); }
 Future<void> load() async {
 try { final result = await storage.loadList('cart'); if(mounted) setState(() => items = result); } catch(e) { if(mounted) setState(() => error = '$e'); } finally { if(mounted) setState(() => busy = false); }
 }
 Future<void> save(List<String> next) async {
 if(busy) return; setState(() {busy = true; error = null;});
 try { await storage.saveList('cart', next); if(mounted) setState(() => items = next); } catch(e) {if(mounted) setState(() => error = '$e');} finally {if(mounted) setState(() => busy = false);}
 }
 @override void dispose() { controller.dispose(); super.dispose(); }
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Carrinho')), body: ListView(padding: const EdgeInsets.all(16), children: [
 for(final product in ['Produto A','Produto B','Produto C']) ListTile(title: Text(product), trailing: TextButton(onPressed: busy ? null : () => save([...items, product]), child: const Text('Adicionar ao carrinho'))),
 if(busy) const LinearProgressIndicator(),
 if(error != null) Text(error!),
 if(!busy && items.isEmpty) const Text('Lista vazia'),
 for(int i=0;i<items.length;i++) ListTile(title: Text(items[i]), trailing: IconButton(icon: const Icon(Icons.delete), onPressed: busy ? null : () => save([...items]..removeAt(i)))),
 ]));
}
