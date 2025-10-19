import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => HomepageState();
}

class HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[700],
      body: ListView(
        children: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 80),

              // CAMBIO: Imagen en un Círculo
              const CircleAvatar(
                radius: 60.0, // Esto hace un círculo de 120x120
                backgroundImage: AssetImage("images/auto.jpg"),
                // Color de fondo si la imagen no carga
                backgroundColor: Color.fromARGB(255, 94, 44, 172), 
              ),
              const SizedBox(height: 20), // Espacio entre la imagen y el texto "Login"


              const Text(
                "AUTOTUNIG",
                style: TextStyle(
                  fontFamily: "NerkoOne",
                  fontSize: 50.0,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 30),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // CAMPO USUARIO (User-name)
                  Center(
                    child: SizedBox(
                      width: 280,
                      child: TextField(
                        enableInteractiveSelection: false,
                        style: const TextStyle(color: Colors.black),
                        decoration: InputDecoration(
                          hintText: "USER-NAME",
                          labelText: "User-name",
                          suffixIcon: const Icon(Icons.verified_user),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20.0)),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // CAMPO CLAVE (Password)
                  Center(
                    child: SizedBox(
                      width: 280,
                      child: TextField(
                        enableInteractiveSelection: false,
                        obscureText: true,
                        style: const TextStyle(color: Colors.black),
                        decoration: const InputDecoration(
                          hintText: "PASSWORD",
                          labelText: "Password",
                          suffixIcon: Icon(Icons.lock_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(20.0)),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // BOTON INGRESAR
                  Center(
                    child: SizedBox(
                      width: 280,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple[400],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          'Ingresar',
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // BOTON REGISTRARSE
                  Center(
                    child: SizedBox(
                      width: 280,
                      child: TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white70,
                        ),
                        onPressed: () {},
                        child: const Text('Registrarse'),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}