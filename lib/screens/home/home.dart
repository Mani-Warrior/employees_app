import 'dart:async';

import 'package:employee_app/screens/home/bloc/home_bloc.dart';
import 'package:employee_app/screens/home/bloc/home_event.dart';
import 'package:employee_app/screens/home/bloc/home_state.dart';
import 'package:employee_app/screens/home/widget/home_widgets.dart';
import 'package:employee_app/utils/colors.dart';
import 'package:employee_app/utils/string_config.dart';
import 'package:employee_app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<HomeBloc>(context);
    return Scaffold(
      backgroundColor: MyColors.primaryColor,
      body: BlocListener<HomeBloc, HomeState>(
        listener: (context, state){
          if (state.errorMessage.isNotEmpty) {
            if (state.errorMessage.contains("Network") || state.errorMessage.contains("Failed to load")) {
              if(!context.mounted) return;
              showNetworkErrorDialog(
                context: context,
                onRefresh: () {
                  context.read<HomeBloc>().add(InitialLoadingEvent());
                },
              );
            }
          }
        },
        child: BlocBuilder<HomeBloc, HomeState>(
            buildWhen: (previous, current) => previous.isLoading != current.isLoading,
            builder: (context, state) {
              return state.isLoading ? Center(
                child: CircularProgressIndicator(color: MyColors.white,),
              ) : SafeArea(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: StringConfig.employees,
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(height: 20,),
                      TextField(
                        cursorColor: MyColors.primaryColor,
                        controller: bloc.searchController,
                        style: TextStyle(
                          color: MyColors.primaryColor,
                        ),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: MyColors.white,
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: MyColors.white
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: MyColors.white),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: StringConfig.searchEmployee,
                          hintStyle: TextStyle(
                            color: Colors.black,
                          ),
                          prefixIcon: Icon(Icons.search, color: MyColors.appOrange,),
                          suffixIcon: BlocBuilder<HomeBloc, HomeState>(
                            buildWhen: (previous, current) => previous.isShowClearIcon != current.isShowClearIcon,
                            builder: (context, state) {
                              if(state.isShowClearIcon){
                                return GestureDetector(
                                  onTap: (){
                                    bloc.searchController.clear();
                                    bloc.add(ClearIconEvent());
                                  },
                                    child: Icon(Icons.close, color: MyColors.primaryColor,)
                                );
                              }
                              return SizedBox.shrink();
                            }
                          ),
                        ),
                        onChanged: (value){
                          bloc.add(ClearIconEvent());
                        },
                      ),
                      SizedBox(height: 10,),
                      SizedBox(
                        height: 20,
                        child: BlocBuilder<HomeBloc, HomeState>(
                          buildWhen: (previous, current) => previous.isSearching != current.isSearching,
                          builder: (context, state) {
                            if(state.isSearching){
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 16,
                                    width: 16,
                                    child: CircularProgressIndicator(color: MyColors.appOrange,strokeWidth: 2,),
                                  ),
                                  SizedBox(width: 10,),
                                  MyText(text: StringConfig.searching)
                                ],
                              );
                            }
                            return SizedBox.shrink();
                          }
                        ),
                      ),
                      Expanded(
                        child: RefreshIndicator(
                          color: MyColors.appOrange,
                          onRefresh: () async{
                            final completer = Completer<void>();
                            bloc.add(InitialLoadingEvent(completer: completer));
                            return completer.future;
                          },
                          child: BlocBuilder<HomeBloc, HomeState>(
                              builder: (context, state) {
                                return ListView.builder(
                                    controller: bloc.scrollController,
                                    itemCount:  state.employees.length +  (state.isLoadingMore ? 1 : 0),
                                    itemBuilder: (context, index) {
                                      if (index == state.employees.length) {
                                        return Padding(
                                          padding: EdgeInsets.all(16),
                                          child: Center(
                                            child: CircularProgressIndicator(),
                                          ),
                                        );
                                      }
                                      final employees = state.employees[index];
                                      return EmployeeCard(employees: employees);
                                    }
                                );
                              }
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
        ),
      ),
    );
  }

  void showNetworkErrorDialog({
    required BuildContext context,
    required VoidCallback onRefresh,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(
            StringConfig.noInternet,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Text(
            StringConfig.checkYourInternet,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onRefresh();
              },
              child: Text(
              StringConfig.refresh,
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        );
      },
    );
  }
}


