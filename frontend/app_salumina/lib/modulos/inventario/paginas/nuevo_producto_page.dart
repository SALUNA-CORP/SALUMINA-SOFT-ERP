import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../estado/estado_inventario.dart';
import '../datos/modelo_producto.dart';

class NuevoProductoPage extends StatefulWidget {
  const NuevoProductoPage({super.key});
  @override
  State<NuevoProductoPage> createState() => _NuevoProductoPageState();
}

class _NuevoProductoPageState extends State<NuevoProductoPage> {
  final _form = GlobalKey<FormState>();
  final _id = TextEditingController();
  final _nombre = TextEditingController();
  final _precio = TextEditingController();
  final _stock = TextEditingController(text: "0");

  @override
  Widget build(BuildContext context) {
    final estado = context.watch<EstadoInventario>();
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo producto')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: ListView(
            children: [
              TextFormField(controller: _id, decoration: const InputDecoration(labelText: 'ID'), validator: (v)=> v==null||v.isEmpty? 'Requerido' : null),
              TextFormField(controller: _nombre, decoration: const InputDecoration(labelText: 'Nombre'), validator: (v)=> v==null||v.isEmpty? 'Requerido' : null),
              TextFormField(controller: _precio, decoration: const InputDecoration(labelText: 'Precio'), keyboardType: TextInputType.number),
              TextFormField(controller: _stock, decoration: const InputDecoration(labelText: 'Stock'), keyboardType: TextInputType.number),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  if(!_form.currentState!.validate()) return;
                  final p = Producto(
                    id: _id.text.trim(),
                    nombre: _nombre.text.trim(),
                    precio: double.tryParse(_precio.text.trim()) ?? 0.0,
                    stock: int.tryParse(_stock.text.trim()) ?? 0,
                  );
                  await estado.crear(p);
                  if (mounted) Navigator.pop(context);
                },
                child: const Text('Guardar'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
