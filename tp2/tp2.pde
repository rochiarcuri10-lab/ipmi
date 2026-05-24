//TP#2 - VARIABLES Y CONDICIONALES

void draw() {
  //INICIO DEL "JUEGO"
 background (0);
 image(imagenIntro, 0, 0, 640, 480); 
 if(estado==0){
   background(0);
   image(imagenIntro, 0, 0, 640, 480);
   fill(171, 94, 82);
   quad(441, 392, 441, 441, 594, 441, 594, 392);
   fill(255);

   textAlign(CENTER);
   textFont(fuenteinicio,40);
   text(txt, 514, 430);
   fill(255);
   textFont(fuenteinicio,60);
   text(texto, 318, 60);
   fill(50);
   textFont(fuenteinicio,60);
   text(texto, 320, 59);
 }
//PRIMER PANTALLA
  else if(estado==1){
   // fondo gotas
   background(0);
   imageMode(CORNER);
   image(gotas, 0, posY, 640, 480);
   image(gotas, 0, posY - 480, 640, 480);
   posY += velY;
   if(posY >= 480){
      posY = 0;
   }
   // alice
   image(alicereal, posX, 50, 220, 420);
   if(posX > 420){
      posX += velX;
   }
   // texto
   textAlign(CENTER);
   fill(255);
   textFont(fuenteinicio, 24);

   if(textoX < 40){
      textoX += velTexto;
   }

   text(descripcion, textoX, 120, 350, 500);
  
  contador++;
   if(contador >= 60*10){
     estado=2;
     contador=0;
   }
  }
 //SEGUNDA PANTALLA
 else if(estado==2){
   background(0);
   image(estatua, 0, 0, 640, 480);
   imageMode(CORNER);
   image(lagrimas, 0, posY, 640, 480);
   image(lagrimas, 0, posY - 480, 640, 480);
   posY += velY;
   if(posY >= 480){
      posY = 0;
   } 
   
  //sombra primer text
     fill(5, 12, 40);
     textAlign(CENTER);
     textFont(fuenteinicio, 22);
     if (textoY<150){
        textoY += -1;
        textoY += velTexto-1;
   }  
   text(tercerpantalla, 458, textoY-89);
   
   //primer texto
   fill(255);
   textAlign(CENTER);
   textFont(fuenteinicio, 22);
   if (textoY<150){
      textoY += -1;
       textoY += velTexto;
   }
   text(tercerpantalla, 460, textoY-90);
   
   if(textoY >= 150){
   //sombra texto 2
   fill(5, 12, 40);
   textAlign(CENTER);
   textFont(fuenteinicio, 22);
    if(textoX2 < 240){
      textoX2 += velTexto-1;
    }
   text(tercerpantalla2, textoX-199, 322, 350, 500);
   }
   //segundo texto
   fill(255);
   textAlign(CENTER);
   textFont(fuenteinicio, 22);
    if(textoX < 240){
      textoX += velTexto-1;
    }
    contador++;

   if(contador >= 60*9){
      estado = 3;
      contador = 0;
      palangana=-180;
      palangana1=-180;
      palangana2=-180;
      palangana3=-180;
     
   } 
   text(tercerpantalla2, textoX-200, 320, 350, 500);
  }
  
  //TERCER PANTALLA
   else if(estado==3){
     //gotas
   background(0);
   imageMode(CORNER);
   image(gotas, 0, posY, 640, 480);
   image(gotas, 0, posY - 480, 640, 480);
   posY += velY;
   if(posY >= 480){
      posY = 0;
   }
   //tarjetas armas
   if(palangana < 20){
     palangana += 1;
  }
  image(cuchillo, 10, palangana,120, 190);
  
  if(palangana1 < 20){
     palangana1 += 1;
  }
  image(molinillo, 10, palangana1+250,120, 190);
  
  if(palangana2 < 20){
     palangana2 += 1;
  }
  image(unicornio, 334, palangana2+18, 120, 190);
  
   if(palangana3 < 20){
     palangana3 += 1;
  }
  image(paraguas, 334, palangana3+260, 120, 182);
 
   fill(255);
   textAlign(CENTER);
   textFont(fuenteinicio, 20);
   text(desccuchillo, 220, 88);
   
   fill(255);
   textAlign(CENTER);
   textFont(fuenteinicio, 20);
   text(descmolinillo, 220, 320);
  
   fill(255);
   textAlign(CENTER);
   textFont(fuenteinicio, 20);
   text(descuni, 552, 100);
   
    fill(255);
   textAlign(CENTER);
   textFont(fuenteinicio, 20);
   text(descpara, 544, 332);
  
  contador++;

   if(contador >= 60*10){
      estado = 4;
      contador = 0;
   } 
  }
  //CUARTA PANTALLA
  else if(estado==4){
     //gotas
   background(0);
   imageMode(CORNER);
   image(gotas, 0, posY, 640, 480);
   image(gotas, 0, posY - 480, 640, 480);
   posY += velY;
   
   if(posY >= 480){
      posY = 0;
   }
    //TARJETAS ENEMIGOS
     if(ruinsX < 10){
     ruinsX += 3;
  }
  image(ruins, ruinsX, 20,180, 230);
  
  if(objetosX > 426){
     objetosX -= 3;
  }
  image(objetos, objetosX, 236, 200, 232);
  
  if(palangana < 12){
     palangana += 1;
  }
  if(ruinsY < 60){
    ruinsY += 1;
    }
   fill(255);
   textAlign(CENTER);
   textFont(fuenteinicio, 20);
   text(descruins, 409, ruinsY);
   
   if(objetosY > 282){
     objetosY -= 1;
   }
   fill(255);
   textAlign(CENTER);
   textFont(fuenteinicio, 20);
   text(descobjetos, 210, objetosY);
   
 contador++;

   if(contador >= 60*15){
      estado = 5;
      contador = 0;
   }
  }
   //QUINTA PANTALLA
   else if(estado==5){
     background(0);
     
     image(pantallafinal, 0 , 0, 640, 480);
     fill(171, 94, 82);
     quad(441, 392, 441, 441, 594, 441, 594, 392);
     fill(0);
     textAlign(CENTER);
     textFont(fuenteinicio,30);
     text(RESTART, 514, 427);
     
   }
  println("x: " + mouseX + " y: " + mouseY); 

}
 void mousePressed(){
    if(estado==0){
      if(mouseX>441 && mouseX<594 && mouseY>392 && mouseY<441){
       estado=1;
       posY=0;
       velY=2;
       posX = 640;
       velX=-2;
      }
    }
    else if(estado==5){
     if(mouseX>441 && mouseX<594 && mouseY>392 && mouseY<441){
      estado=0;
     }
    }
  }
