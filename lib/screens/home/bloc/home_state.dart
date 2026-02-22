import '../../../models/employee_model.dart';

class HomeState {
  final bool isLoading;
  final bool isLoadingMore;
  final List<EmployeeModel> employees;
  final int currentPage;
  final int lastPage;
  final int total;
  final String errorMessage;
  final bool isSearching;
  final bool isShowClearIcon;

  HomeState({
    this.isLoading = true,
    this.isLoadingMore = false,
    this.employees = const [],
    this.currentPage = 1,
    this.lastPage = 1,
    this.total = 0,
    this.errorMessage = '',
    this.isSearching = false,
    this.isShowClearIcon = false,
  });

  HomeState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    List<EmployeeModel>? employees,
    int? currentPage,
    int? lastPage,
    int? total,
    String? errorMessage,
    bool? isSearching,
    bool? isShowClearIcon,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      employees: employees ?? this.employees,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      total: total ?? this.total,
      errorMessage: errorMessage ?? this.errorMessage,
      isSearching: isSearching ?? this.isSearching,
      isShowClearIcon: isShowClearIcon ?? this.isShowClearIcon,
    );
  }
}