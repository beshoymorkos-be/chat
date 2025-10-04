import 'package:chat/feature/room/data/models/room_model.dart';
import 'package:chat/feature/room/domain/use_cases/creat_room_use_cases.dart';
import 'package:chat/feature/room/domain/use_cases/get_room_use_case.dart';
import 'package:chat/feature/room/preisintiation/room_cubit/room_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@singleton
class RoomCubit extends Cubit<RoomState>{
  final CreatRoomUseCases _creatRoomUseCases;
  final GetRoomUseCase _getRoomUseCase;
  RoomCubit(this._creatRoomUseCases,
      this._getRoomUseCase)

      :super(IntialRoom());

  Future<void>getRoom()async {
    emit(LoadingGetRoom());
    final result = await _getRoomUseCase();
    result.fold(
            (failure) => emit(ErrorGetRoom(failure.message)),
            (rooms) => emit(LoadedGetRoom(rooms)));
  }
    Future<void>creatRooms(RoomModel roomModel)async{

        final results=await _creatRoomUseCases(roomModel);
        results.fold((failure)=>emit(ErrorCreatRoom(failure.message)),
            (results)=>emit(LoadedCreatRoom()));
    }


}