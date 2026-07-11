//TP#3- OPART CON FUNCIONES Y CICLO FOR
//Rocio Arcuri. Legajo 125514/3
//Link del video: https://youtu.be/QOKoJ7-BFzs?si=ey-t-ynTs-mgzU6M

void draw() {
  if (estado==0) {
    contador++;
    background(255);
    image(imagen10, 0, 0, 400, 400);

    //pantalla inicial
    strokeWeight(3);
    stroke(0);
    fill(255);
    for (int col = 400; col < 800; col += 67) {
      for (int fila = 0; fila < 400; fila += 67) {
        dibujarCuadrados(col, fila, tamCelda);
        //interaccion
      }
    }
  } else if (estado == 1) {
    contador++;
    background(255);
    image(imagen10, 0, 0, 400, 400);
    strokeWeight(3);
    stroke(255);
    fill(colInt(170, 255, 90, 130, 190, 200));
    for (int col = 400; col < 800; col += 67) {
      for (int fila = 0; fila < 400; fila += 67) {
        dibujarCuadrados(col, fila, tamCelda);
      }
    }
    //contador++;
    if (contador >= 60*5) {
      estado=2;
      contador=0;
    }
  }
  //segunda interaccion
  else if (estado==2) {
    contador++;
    background(255);
    image(imagen10, 0, 0, 400, 400);
    strokeWeight(3);
    stroke(150);
    fill(colInt(122, 255, 200, 240, 0, 197));
    for (int col = 400; col < 800; col += 67) {
      for (int fila = 0; fila < 400; fila += 67) {
        dibujarCuadrados(col, fila, tamCelda);
      }
    }
  } else if (estado==3) {
    contador++;
    background(255);
    image(imagen10, 0, 0, 400, 400);
    strokeWeight(3);
    stroke(0);
    fill(194, 169, 234);
    for (int col = 400; col < 800; col += 67) {
      for (int fila = 0; fila < 400; fila += 67) {
        dibujarCuadrados(col, fila, tamCelda);
      }
    }
  } else if (estado==4) {
    contador++;
    background(255);
    image(imagen10, 0, 0, 400, 400);
    strokeWeight(3);
    stroke(100);
    fill(244, 183, 123);
    for (int col = 400; col < 800; col += 67) {
      for (int fila = 0; fila < 400; fila += 67) {
        dibujarCuadrados(col, fila, tamCelda);
      }
    }
  }
  println("x: " + mouseX + " y: " + mouseY);
}
void mousePressed() {
  if (estado==0) {
    if (mouseX>0 && mouseX<800 && mouseY>0 && mouseY<400) {
      estado = 1;
      contador = 0;
    }
  }
}
void keyPressed() {
  if (key == 'r' || key == 'R') {
    estado = 0;
    contador = 0;
    rotacion = 0;
  }

  if (key == 'm' || key == 'M') {
    estado = 3;
    contador = 0;
  }
  if (key == 'c' || key == 'C') {
    estado = 4;
    contador = 0;
  }
}
void mouseDragged() {
  if (estado==2) {
    rotacion = map(mouseX, 0, width, -30, 30);
  } else if (estado==3) {
    rotacion = map(mouseX, 0, width, -30, 30);
  } else if (estado==4) {
    rotacion = map(mouseX, 0, width, -30, 30);
  }
}
