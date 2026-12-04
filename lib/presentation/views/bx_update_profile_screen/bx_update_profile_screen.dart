// Copyright (c) 2026 Tayara. All rights reserved.
//
// File: lib/presentation/views/bx_update_profile_screen/bx_update_profile_screen.dart
// Architecture: Presentation Layer - Update Profile Entry
// Purpose: Provides the BLoC once at the top of the tree and delegates the
//          actual layout (and the success/failure listener) to the
//          mobile/tablet body widgets.

// ignore_for_file: deprecated_member_use

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:una/una.dart';
import 'package:tayara/domain/usecase/bx_update_user_data_usecase.dart';
import 'package:tayara/injection/bx_dependency_injector.dart';
import 'package:tayara/presentation/bloc/bx_update_profile_screen_controller/bx_update_profile_screen_controller_bloc.dart';
import 'package:tayara/presentation/widgets/bx_update_profile_widget/bx_update_profile_screen_body_mobile.dart';
import 'package:tayara/presentation/widgets/bx_update_profile_widget/bx_update_profile_screen_body_tablet.dart';

class BxUpdateProfileScreen extends StatelessWidget {
  const BxUpdateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BxUpdateProfileScreenControllerBloc(
        updateUserDataUsecase: BxDependencyInjector.instance
            .get<BxUpdateUserDataUsecase>(),
      ),
      child:
          BlocConsumer<
            BxUpdateProfileScreenControllerBloc,
            BxUpdateProfileScreenControllerState
          >(
            listenWhen: (prev, curr) => prev.status != curr.status,
            listener: (context, state) {
              if (state.status ==
                  BxUpdateProfileScreenControllerStatus.success) {
                UnaToaster.of(context).show(
                  const UnaToast(
                    title: Text('Profile updated successfully'),
                    variant: UnaToastVariant.success,
                  ),
                );
                Navigator.of(context).maybePop();
              } else if (state.status ==
                  BxUpdateProfileScreenControllerStatus.failure) {
                UnaToaster.of(context).show(
                  UnaToast(
                    title: Text(state.errorMessage ?? 'Update failed'),
                    variant: UnaToastVariant.destructive,
                  ),
                );
              }
            },
            builder: (context, state) {
              return UnaScaffold(
                backgroundColor: UnaTheme.of(context).colorScheme.background,
                appBar: _buildAppBar(
                  UnaTheme.of(context),
                  context.read<BxUpdateProfileScreenControllerBloc>(),
                ),
                body: ResponsiveBuilder(
                  builder: (context, breakpoint) =>
                      breakpoint >= UnaTheme.of(context).breakpoints.sm
                      ? const BxUpdateProfileScreenBodyTablet()
                      : const BxUpdateProfileScreenBodyMobile(),
                ),
              );
            },
          ),
    );
  }
}

Widget _buildAppBar(
  UnaThemeData theme,
  BxUpdateProfileScreenControllerBloc bloc,
) {
  return UnaAppBar(
    title: const Text('Edit Profile'),
    centerTitle: true,
    backgroundColor: theme.colorScheme.background,
    actions: [
      UnaIconButton(
        onPressed: () => bloc.add(const BxResetUpdateProfileEvent()),
        icon: const Icon(Icons.refresh),
        tooltip: 'Reset changes',
      ),
    ],
  );
}
