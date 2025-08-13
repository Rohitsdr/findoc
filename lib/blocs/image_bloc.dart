import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/image_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

part 'image_event.dart';
part 'image_state.dart';

class ImageBloc extends Bloc<ImageEvent, ImageState> {
  ImageBloc() : super(ImageInitial()) {
    on<FetchImages>(_onFetchImages);
  }

  void _onFetchImages(FetchImages event, Emitter<ImageState> emit) async {
    emit(ImageLoading());
    try {
      final response = await http.get(Uri.parse('https://picsum.photos/v2/list?page=1&limit=10'));
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        final images = data.map((e) => ImageModel.fromJson(e)).toList();
        emit(ImageLoaded(images));
      } else {
        emit(ImageError('Failed to load images'));
      }
    } catch (e) {
      emit(ImageError(e.toString()));
    }
  }
}
