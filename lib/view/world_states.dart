import 'package:covid_19_tracker_app/Model/WorldStatesModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pie_chart/pie_chart.dart';

import '../Services/states_services.dart';

class WorldStatesScreen extends StatefulWidget {
  const WorldStatesScreen({super.key});

  @override
  State<WorldStatesScreen> createState() => _WorldStatesScreenState();
}

class _WorldStatesScreenState extends State<WorldStatesScreen>
    with TickerProviderStateMixin {

  late final AnimationController _controller = AnimationController(
    duration: const Duration(seconds: 3),
    vsync: this,
  )..repeat();

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  final colorList = <Color>[
    const Color(0xff4285F4),
    const Color(0xff1aa260),
    const Color(0xffde5246),
  ];

  @override
  Widget build(BuildContext context) {
    StatesServices statesServices = StatesServices();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * .01),

              // ✔ FutureBuilder FIXED
              FutureBuilder(
                future: statesServices.fecthWorldStatesRecords(), // ✔ correct (same as service file)
                // ❗ fixed spelling
                builder: (context, AsyncSnapshot<WorldStatesModel> snapshot) {

                  // ✔ loader FIXED (removed Expanded)
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: SpinKitFadingCircle(
                        size: 50.0,
                        controller: _controller,
                      ),
                    );
                  }

                  // ✔ Error UI added for debugging
                  if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  }

                  // ✔ Success UI remains same format, only static data removed
                  if (snapshot.hasData) {
                    final data = snapshot.data!;

                    return Column(
                      children: [
                        PieChart(
                          dataMap: {
                            "Total": double.parse(data.cases.toString()),
                            "Recovered": double.parse(data.recovered.toString()),
                            "Deaths": double.parse(data.deaths.toString()),
                          },
                          chartValuesOptions: const ChartValuesOptions(
                            showChartValuesInPercentage: true,
                          ),
                          chartRadius: MediaQuery.of(context).size.width / 3.2,
                          legendOptions: const LegendOptions(
                            legendPosition: LegendPosition.left,
                          ),
                          animationDuration: const Duration(milliseconds: 1200),
                          chartType: ChartType.ring,
                          colorList: colorList,
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: MediaQuery.of(context).size.height * .06,
                          ),
                          child: Card(
                            child: Column(
                              children: [
                                ReusableRow(title: 'Total Cases', value: data.cases.toString()),
                                ReusableRow(title: 'Deaths', value: data.deaths.toString()),
                                ReusableRow(title: 'Recovered', value: data.recovered.toString()),
                                ReusableRow(title: 'Active', value: data.active.toString()),
                                ReusableRow(title: 'Critical', value: data.critical.toString()),
                                ReusableRow(title: 'Today Deaths', value: data.todayDeaths.toString()),
                                ReusableRow(title: 'Today Recovered', value: data.todayRecovered.toString()),
                              ],
                            ),
                          ),
                        ),

                        Container(
                          height: 50,
                          decoration: const BoxDecoration(
                            color: Color(0xff1aa260),
                          ),
                          child: const Center(child: Text('Track Country')),
                        ),
                      ],
                    );
                  }

                  return const SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ✔ ReusableRow remains same, no changes
class ReusableRow extends StatelessWidget {
  String title, value;
  ReusableRow({Key? key, required this.title, required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(title), Text(value)],
          ),
          SizedBox(height: 5),
          Divider(),
        ],
      ),
    );
  }
}
