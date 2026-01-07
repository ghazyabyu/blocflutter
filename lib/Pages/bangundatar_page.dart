import 'package:blocflutter/bloc/bangundatar_bloc.dart';
import 'package:blocflutter/event/bangundatar_event.dart';
import 'package:blocflutter/state/bangundatar_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BangundatarPage extends StatelessWidget {
  BangundatarPage({super.key});

  final panjangController = TextEditingController();
  final lebarController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('hitung persegi panjang')),
      body: Container(
        margin: EdgeInsets.all(5),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(5),
                    child: TextField(
                      controller: panjangController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "masukkan panjang",
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(5),
                    child: TextField(
                      controller: lebarController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "masukkan lebar",
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(5),
                    child: ElevatedButton(
                     onPressed: () {
                      double p = double.tryParse(panjangController.text) ?? 0;
                      double l = double.tryParse(lebarController.text) ?? 0;
                      context.read<BangundatarBloc>().add(HitungLuasEvent(p, l));
                    },
                      child: Text("LUAS"),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(5),
                    child: ElevatedButton(
                      onPressed: () {
                      double p = double.tryParse(panjangController.text) ?? 0;
                      double l = double.tryParse(lebarController.text) ?? 0;
                      context.read<BangundatarBloc>().add(HitungKelilingEvent(p, l));
                    },
                      child: Text("KELILING"),
                    ),
                  ),
                ),
              ],
            ),
            BlocBuilder<BangundatarBloc, BangundatarState>(
  builder: (context, state) {
    if (state is BangundatarResult) {
      return Text(
        "HASIL: ${state.hasil}",
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      );
    }

    return const Text(
      "HASIL",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  },
),


            const Spacer(),

            SizedBox(
              width: double.infinity,
              child:  ElevatedButton(
                onPressed: () {
                    panjangController.clear();
                  lebarController.clear();
                  context.read<BangundatarBloc>().add(ResetEvent());
                },
                child: Text("RESET"),
              ),
            )
          ],
          
          
        ),
      ),
    );
  }
}
