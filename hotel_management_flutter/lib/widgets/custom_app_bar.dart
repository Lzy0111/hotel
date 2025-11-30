import 'package:flutter/material.dart';

class CustomAppBar extends AppBar {
  CustomAppBar({
    super.key,
    required String title,
    super.actions,
    super.automaticallyImplyLeading,
    Widget? leading,
  }) : super(
          title: Text(title),
          leading: leading ??
              (automaticallyImplyLeading
                  ? Builder(
                      builder: (context) => IconButton(
                        icon: const Icon(Icons.arrow_back),
                        tooltip: '返回',
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                    )
                  : null),
        );
}
