import 'package:flutter/material.dart';

class ProfileFixedScreen extends StatelessWidget {
  const ProfileFixedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil de Usuario Corregido'),
      ),
      // SOLUCIÓN VERTICAL: Se envuelve el body en un SingleChildScrollView.
      // Esto asegura que si el contenido de la tarjeta crece más allá de la
      // altura de la pantalla, el usuario pueda simplemente desplazarse.
      body: SingleChildScrollView(
        child: Center(
          child: Card(
            elevation: 4.0,
            margin: const EdgeInsets.all(16.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const CircleAvatar(
                        radius: 40.0,
                        backgroundImage: AssetImage('assets/images/Foto_Perfil.png'),
                      ),
                      const SizedBox(width: 20.0),
                      // SOLUCIÓN HORIZONTAL (Info de Usuario): Se envuelve la columna
                      // de texto en un `Expanded`. Esto la obliga a ocupar solo el
                      // espacio horizontal restante, forzando al `Text` a ajustarse.
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Bogarth alejandor',
                              style: const TextStyle(
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                              // `softWrap: true` es el comportamiento por defecto, pero
                              // es bueno tenerlo presente. El `Expanded` es lo que
                              // realmente fuerza el ajuste.
                              softWrap: true,
                            ),
                            const SizedBox(height: 4.0),
                            const Text('bogarthpena1234'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20.0),
                  // SOLUCIÓN HORIZONTAL (Estadísticas): Se usa `Expanded` en cada
                  // `Column` de estadísticas para que cada una ocupe un tercio
                  // del espacio disponible, creando un layout robusto y equitativo.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      // Cada columna de estadística ahora es flexible.
                      Expanded(
                        child: Column(
                          children: <Widget>[
                            const Text('1,250', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                            const Text('Publicaciones', textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: <Widget>[
                            const Text('45.8k', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                            const Text('Seguidores', textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: <Widget>[
                            const Text('1,200', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                            const Text('Seguidos', textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
