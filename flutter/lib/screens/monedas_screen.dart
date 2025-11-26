import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../services/api_service.dart';
import '../models/moneda.dart';
import '../models/cambio_moneda.dart';


class MonedasScreen extends StatefulWidget {
  const MonedasScreen({super.key});

  @override
  State<MonedasScreen> createState() => _MonedasScreenState();
}

class _MonedasScreenState extends State<MonedasScreen> {
  ApiService apiService = ApiService();

  List<Moneda> monedas = [];
  Moneda? monedaSeleccionada;

  DateTime? fechaInicio;
  DateTime? fechaFin;

  List<CambioMoneda> resultados = [];

  bool cargandoMonedas = true;
  bool cargandoConsulta = false;

  @override
  void initState() {
    super.initState();
    cargarMonedas();
  }

  // ----------------------------------------------
  // Cargar monedas del API
  // ----------------------------------------------
  void cargarMonedas() async {
    monedas = await apiService.listarMonedas();
    setState(() {
      cargandoMonedas = false;
    });
  }

  // ----------------------------------------------
  // Seleccionar fecha con DatePicker
  // ----------------------------------------------
  Future<void> seleccionarFechaInicio() async {
    final DateTime? seleccionada = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (seleccionada != null) {
      setState(() {
        fechaInicio = seleccionada;
      });
    }
  }

  Future<void> seleccionarFechaFin() async {
    final DateTime? seleccionada = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (seleccionada != null) {
      setState(() {
        fechaFin = seleccionada;
      });
    }
  }

  // ----------------------------------------------
  // Consultar cambios
  // ----------------------------------------------
  void consultarCambios() async {
    if (monedaSeleccionada == null ||
        fechaInicio == null ||
        fechaFin == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debe seleccionar moneda y fechas')),
      );
      return;
    }

    setState(() {
      cargandoConsulta = true;
    });

    String f1 = DateFormat("yyyy-MM-dd").format(fechaInicio!);
    String f2 = DateFormat("yyyy-MM-dd").format(fechaFin!);

    resultados = await apiService.listarCambios(
      monedaSeleccionada!.id,
      f1,
      f2,
    );

    setState(() {
      cargandoConsulta = false;
    });
  }

  // ----------------------------------------------
  // UI
  // ----------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Consulta de Monedas"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Dropdown de monedas
            cargandoMonedas
                ? const CircularProgressIndicator()
                : DropdownButtonFormField<Moneda>(
                    decoration: const InputDecoration(
                      labelText: "Seleccione una moneda",
                      border: OutlineInputBorder(),
                    ),
                    value: monedaSeleccionada,
                    items: monedas.map((m) {
                      return DropdownMenuItem(
                        value: m,
                        child: Text(m.nombre),
                      );
                    }).toList(),
                    onChanged: (m) {
                      setState(() {
                        monedaSeleccionada = m;
                      });
                    },
                  ),

            const SizedBox(height: 20),

            // Fechas
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: seleccionarFechaInicio,
                    child: Text(
                      fechaInicio == null
                          ? "Fecha Inicio"
                          : DateFormat("yyyy-MM-dd").format(fechaInicio!),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: seleccionarFechaFin,
                    child: Text(
                      fechaFin == null
                          ? "Fecha Fin"
                          : DateFormat("yyyy-MM-dd").format(fechaFin!),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Botón consultar
            cargandoConsulta
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: consultarCambios,
                    child: const Text("Consultar cambios"),
                  ),

            const SizedBox(height: 20),

            // Lista de resultados
            Expanded(
              child: resultados.isEmpty
                  ? const Text("No hay resultados")
                  : ListView.builder(
                      itemCount: resultados.length,
                      itemBuilder: (context, index) {
                        final c = resultados[index];
                        return Card(
                          child: ListTile(
                            title: Text("Fecha: ${c.fecha}"),
                            subtitle: Text("Valor: ${c.valor}"),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
