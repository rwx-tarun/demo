import 'package:bloc/bloc.dart';
import 'package:demo/weather/data/model/location.dart';
import 'package:demo/weather/data/model/weather.dart';
import 'package:demo/weather/data/repository/weather_repo_impl.dart';
import 'package:demo/weather/presentation/bloc/weather_event.dart';
import 'package:demo/weather/presentation/bloc/weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc({required WeatherRepoImpl weatherRepoImpl})
    : _weatherRepoImpl = weatherRepoImpl,
      super(
        WeatherState(
          location: Location(latitude: 0, longitude: 0, name: '', id: 0),
          temperature: 0,
          weatherCode: 1,
          status: Status.initial,
        ),
      ) {
    on<OnLocationUpdate>(onLocationUpdate);
  }

  WeatherRepoImpl _weatherRepoImpl;

  onLocationUpdate(OnLocationUpdate event, Emitter emit) async {
    emit(state.copyWith(status: Status.loading));
    try {
      Location? location = await _weatherRepoImpl.getLocation(event.name);
      Weather? weather = await _weatherRepoImpl.getWeather(
        location!.latitude,
        location!.latitude,
      );
      print(weather);

      emit(
        state.copyWith(
          location: location,
          temperature: weather?.temperature,
          status: Status.success,
          weatherCode: weather?.weathercode,
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: Status.error));
    }
  }
}
