import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:np2026fe/services/ClientService.dart';

part 'client_event.dart';
part 'client_state.dart';

class ClientBloc extends Bloc<ClientEvent, ClientState> {
  Clientservice clserv;

  ClientBloc({required this.clserv}) : super(ClientInitial()) {
    on<GetClientListEvent>((event, emit) async {
      await clserv.getAllClient().then((value) {
        print(value);
      });
    });
  }
}
