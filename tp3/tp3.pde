//TP#3- OPART CON FUNCIONES Y CICLO FOR


void draw(){
  image(imagen10, 0, 0, 400, 400);
  
  strokeWeight(3);
   int tamCelda = 67;
  for (int col = 400; col < 800; col += 67) {
  for (int fila = 0; fila < 400; fila += 67) {
    
    quad(col, fila, col+67, fila, col+67, fila+67, col, fila+67);
    quad(col, fila, col+57, fila, col+57, fila+57, col, fila+57);
    quad(col, fila, col+49, fila, col+49, fila+49, col, fila+49);
    quad(col, fila, col+41, fila, col+41, fila+41, col, fila+41);
    quad(col, fila, col+33, fila, col+33, fila+33, col, fila+33);
  }
}
    
  println("x: " + mouseX + " y: " + mouseY);
}
  
