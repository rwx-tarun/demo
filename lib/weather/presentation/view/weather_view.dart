import 'package:demo/weather/presentation/bloc/weather_bloc.dart';
import 'package:demo/weather/presentation/bloc/weather_event.dart';
import 'package:demo/weather/presentation/bloc/weather_state.dart';
import 'package:demo/weather/presentation/view/search_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("weather")),
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state.status == Status.loading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state.status == Status.error) return Text("error");

          if (state.status == Status.success) {
            return Column(
              children: [
                Text(state.temperature.toString()),
                Text(state.location.name),
                Text(state.weatherCode.toString()),
              ],
            );
          }
          return Text("initial");
        },
      ),
      floatingActionButton: ElevatedButton(
        onPressed: () async {
          String city = await Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => SearchView()));
          context.read<WeatherBloc>().add(OnLocationUpdate(name: city));
        },
        child: Icon(Icons.eighteen_up_rating_outlined),
      ),
    );
  }
}
