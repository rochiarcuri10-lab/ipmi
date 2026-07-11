
void dibujarCuadrados(int col, int fila, int tamCelda) {
  for (int i = 0; i < 5; i++) {
    int achicar = i * 8;
    int tam = tamCelda - achicar;

    pushMatrix();

    translate(col + tam/2, fila + tam/2);
    rotate(radians(rotacion));
    translate(-(col + tam/2), -(fila + tam/2));
    quad(col, fila, col + tam, fila, col + tam, fila + tam, col, fila + tam);

    popMatrix();
    //quad(col + deformacion, fila, col + tam, fila + deformacion, col + tam - deformacion, fila + tam, col, fila + tam - deformacion);
    //quad(col, fila, col + tam, fila, col + tam, fila + tam, col, fila + tam);
  }
}
color colInt(float uno, float dos, float tres, float cuatro, float cinco, float seis) {
  return color(random(uno, dos), random (tres, cuatro), random (cinco, seis));
}

//quad(400, 0, 466, 0, 466, 66, 400, 66);
//quad(400, 0, 457, 0, 457, 57, 400, 57);
//quad(400, 0, 449, 0, 449, 49, 400, 49);
//quad(400, 0, 441, 0, 441, 41, 400, 41);
//quad(400, 0, 433, 0, 433, 33, 400, 33);
