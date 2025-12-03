import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/presentation/blocs/theme/theme_bloc.dart';
import '../../core/shared/shared_methods.dart';

class ToggleDarkMode extends StatelessWidget {
  const ToggleDarkMode({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeData>(
      builder: (context, theme) {
        return Switch(
          value: theme.brightness == Brightness.light,
          onChanged: (value) => context
              .read<ThemeBloc>()
              .add(ChangeThemeEvent(isDarkMode: !value)),
          thumbIcon: const WidgetStateProperty<Icon>.fromMap(
            <WidgetStatesConstraint, Icon>{
              WidgetState.selected: Icon(
                Icons.light_mode,
                color: Colors.white,
              ),
              WidgetState.any: Icon(
                Icons.dark_mode,
                color: Colors.white,
              ),
            },
          ),
          activeTrackColor: context.colors.activeTrackColor,
          activeColor: context.colors.activeThumbColor,
          inactiveTrackColor: context.colors.inActiveThumbColor,
          inactiveThumbColor: context.colors.inActiveTrackColor,
          trackOutlineColor: const WidgetStatePropertyAll(
            Colors.transparent,
          ),
        );
      },
    );
  }
}
