import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talam_app/core/widgets/loading_overlay.dart';
import 'package:talam_app/features/auth/persentation/cubit/auth_cubit.dart';
import 'package:talam_app/features/auth/persentation/cubit/auth_states.dart';
import 'package:talam_app/routes/app_router.gr.dart';

@RoutePage()
class StudenHomePage extends StatelessWidget {
  const StudenHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeScaffold(
      title: 'Student Home',
      bodyText: 'Student Home Page',
    );
  }
}

@RoutePage()
class InstractorHomePage extends StatelessWidget {
  const InstractorHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeScaffold(
      title: 'Instructor Home',
      bodyText: 'Teacher Home Page',
    );
  }
}

class _HomeScaffold extends StatelessWidget {
  final String title;
  final String bodyText;

  const _HomeScaffold({required this.title, required this.bodyText});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state.isFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message ?? 'errors.unexpected_error'.tr()),
              backgroundColor: Colors.red,
            ),
          );
        } else if (!state.isAuthenticated && !state.isLoading) {
          context.router.replaceAll([const LoginRoute()]);
        }
      },
      builder: (context, state) {
        return LoadingOverlay(
          isLoading: state.isLoading,
          child: Scaffold(
            appBar: AppBar(
              title: Text(title),
              actions: [
                IconButton(
                  tooltip: 'Sign out',
                  onPressed: state.isLoading
                      ? null
                      : () => context.read<AuthCubit>().signOut(),
                  icon: const Icon(Icons.logout),
                ),
              ],
            ),
            body: Center(child: Text(bodyText)),
          ),
        );
      },
    );
  }
}
