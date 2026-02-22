import 'dart:async';

import 'package:employee_app/screens/home/bloc/home_event.dart';
import 'package:employee_app/screens/home/bloc/home_state.dart';
import 'package:employee_app/services/employee_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/employee_response.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState>{
  final EmployeeServices employeeServices;
  final ScrollController scrollController = ScrollController();
  final TextEditingController searchController = TextEditingController();
  Timer? debounce;
  HomeBloc(this.employeeServices): super(HomeState()){
    on<ScrollEvent>(scrollEventMethod);
    on<InitialLoadingEvent>(initialLoadingEventMethod);
    on<DebounceEvent>(debounceEventMethod);
    on<SearchEvent>(searchEventMethod);
    on<ClearIconEvent>(clearIconEventMethod);
    add(InitialLoadingEvent());
    searchController.addListener((){
      add(DebounceEvent());
    });
    scrollController.addListener((){
      if(scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200){
        add(ScrollEvent());
      }
    });
  }

  FutureOr<void> initialLoadingEventMethod(InitialLoadingEvent event, Emitter<HomeState> emit) async{
    try {
      searchController.clear();
      emit(state.copyWith(currentPage: 1));
      final response = await employeeServices.getAllEmployees(state.currentPage);
      emit(state.copyWith(
        isLoading: false,
        employees: response.employees,
        currentPage: response.currentPage,
        lastPage: response.lastPage,
        total: response.total,
        errorMessage: '',
      ));
      event.completer?.complete();
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
      print(state.errorMessage);
    }
  }

  FutureOr<void> scrollEventMethod(ScrollEvent event, Emitter<HomeState> emit) async{
    if (state.isLoadingMore) return;
    if (state.currentPage >= state.lastPage) return;
    emit(state.copyWith(isLoadingMore: true));
    try {
      final nextPage = state.currentPage + 1;
      final String searchText = searchController.text.trim();
      late EmployeeResponse response;
      if (searchText.isNotEmpty) {
        response = await employeeServices.searchEmployees(searchText, nextPage);
      } else {
        response = await employeeServices.getAllEmployees(nextPage);
      }
      emit(state.copyWith(
        isLoadingMore: false,
        currentPage: response.currentPage,
        lastPage: response.lastPage,
        employees: [
          ...state.employees,
          ...response.employees,
        ],
      ));
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false));
    }
  }

  FutureOr<void> debounceEventMethod(DebounceEvent event, Emitter<HomeState> emit) async{
    if(debounce?.isActive ?? false) debounce!.cancel();
    debounce = Timer(Duration(milliseconds: 500), () async{
      final search = searchController.text.trim();
      if(search.isEmpty){
        add(InitialLoadingEvent());
        return;
      }
      if(search.length >= 3){
        add(SearchEvent(search: search));
      }
    });
  }

  FutureOr<void> searchEventMethod(SearchEvent event, Emitter<HomeState> emit) async{
    emit(state.copyWith(isSearching: true));
    try {
      final response = await employeeServices.searchEmployees(event.search, 1);
      emit(state.copyWith(
        isLoading: false,
        employees: response.employees,
        currentPage: response.currentPage,
        lastPage: response.lastPage,
        total: response.total,
        isSearching: false,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, isSearching: false, errorMessage: e.toString()));
    }
  }

  FutureOr<void> clearIconEventMethod(ClearIconEvent event, Emitter<HomeState> emit) async{
    if(searchController.text.trim().isNotEmpty){
      emit(state.copyWith(isShowClearIcon: true));
    }else{
      emit(state.copyWith(isShowClearIcon: false));
    }
  }

  @override
  Future<void> close() {
    scrollController.dispose();
    searchController.dispose();
    debounce?.cancel();
    return super.close();
  }
}