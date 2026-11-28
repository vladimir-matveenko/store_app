import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/app_loader.dart';
import 'package:store_app/core/presentation/widgets/app_search_bar.dart';
import 'package:store_app/features/products/presentation/widgets/sorting_selector.dart';
import 'package:store_app/features/users/presentation/bloc/users_event.dart';

import '../bloc/users_bloc.dart';
import '../bloc/users_state.dart';
import '../widgets/users_list.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  late UsersBloc bloc;
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    bloc = context.read<UsersBloc>();
    bloc.add(const UsersFetched());
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UsersBloc, UsersState>(
      builder: (context, state) {
        return state.isLoading
            ? const AppLoader()
            : state.isInitialized
            ? Column(
                children: [
                  Padding(
                    padding: const .all(12.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: AppSearchBar(
                            controller: _searchController,
                            onChanged: (search) {
                              bloc.add(UsersSearchStarted(search: search));
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const .all(12.0),
                    child: Row(
                      children: [
                        Builder(
                          key: ValueKey(context.locale),
                          builder: (context) {
                            return SortingSelector(
                              onChanged: (value) {
                                bloc.add(UsersSortingChanged(sorting: value));
                              },
                              initialValue: state.sorting,
                              labels: [
                                'usersScreen.sorting.default'.tr(),
                                'usersScreen.sorting.ascending'.tr(),
                                'usersScreen.sorting.descending'.tr(),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: UsersList(
                      scrollController: _scrollController,
                      users: state.users,
                    ),
                  ),
                  if (state.isShowUsersLoader)
                    Padding(padding: const .all(8.0), child: AppLoader.small()),
                ],
              )
            : const SizedBox();
      },
    );
  }
}
