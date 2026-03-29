import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:geolocator/geolocator.dart';
import 'screens/camera_screen.dart';

void main() async {
  // Garante que os plugins nativos sejam inicializados
    WidgetsFlutterBinding.ensureInitialized();
      
        // Solicita permissões de GPS logo na abertura
          await _determinePosition();
            
              runApp(const MyApp());
              }

              class MyApp extends StatelessWidget {
                const MyApp({super.key});

                  @override
                    Widget build(BuildContext context) {
                        return MaterialApp(
                              title: 'LPR Scanner',
                                    debugShowCheckedModeBanner: false,
                                          theme: ThemeData(
                                                  primarySwatch: Colors.blue,
                                                          useMaterial3: true,
                                                                ),
                                                                      home: CameraScreen(), // Abre direto na tela da câmera
                                                                          );
                                                                            }
                                                                            }

                                                                            // Função simples para pedir permissão de GPS
                                                                            Future<void> _determinePosition() async {
                                                                              bool serviceEnabled;
                                                                                LocationPermission permission;

                                                                                  serviceEnabled = await Geolocator.isLocationServiceEnabled();
                                                                                    if (!serviceEnabled) return;

                                                                                      permission = await Geolocator.checkPermission();
                                                                                        if (permission == LocationPermission.denied) {
                                                                                            permission = await Geolocator.requestPermission();
                                                                                              }
                                                                                              }
                                                                                              