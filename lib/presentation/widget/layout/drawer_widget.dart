import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:segundo_parcial/config/router/router.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const DrawerHeader(
            child: Text('Menú principal', style: TextStyle(fontSize: 22)),
          ),
          ...routerConfig
              .where((e) => e.isVisible)
              .map(
                (e) => ListTile(
                  leading: Icon(e.icon),
                  title: Text(e.title),
                  subtitle: Text(e.description),
                  onTap: () {
                    Navigator.pop(context);
                    final currentLocation = GoRouterState.of(context).uri.toString();
                    if (currentLocation != e.patch) {
                      context.go(e.patch);
                    }
                  },
                ),
              )
              
        ],
      ),
    );
  }
}
