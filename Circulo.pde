Float angulo = 0;   
 // Ángulo global (rotación del sistema)
Float radio = 120;   
// Distancia del círculo a los cuadrados
Float velocidad = 0.02;

Figuras circulo;
Cuadrado[] cuadrados = new Cuadrado[4];

Void setup() {
  Size(600, 600);
  rectMode(CENTER);
  circulo = new Figuras(width/2, height/2, 50, color(200, 100, 255));

  // Crear 4 cuadrados alrededor del círculo
  For (int i = 0; i < 4; i++) {
    Float a = HALF_PI * i; // 0, 90, 180, 270 grados
    Float x = width/2 + cos(a) * radio;
    Float y = height/2 + sin(a) * radio;
    Cuadrados[i] = new Cuadrado(x, y, 25, color(100, 200, 255));
  }
}

Void draw() {
  Background(30);

  Translate(width/2, height/2);
  Rotate(angulo);

  // Dibujar círculo central
  noStroke();
  fill(circulo.colorRelleno);
  ellipse(0, 0, 2*circulo.r, 2*circulo.r);

  // Dibujar cuadrados rotando alrededor y sobre sí mismos
  For (int i = 0; i < cuadrados.length; i++) {
    Float a = HALF_PI * i;
    Float x = cos(a) * radio;
    Float y = sin(a) * radio;
    pushMatrix();
    translate(x, y);
    cuadrados[i].girar(0.05); 
 // Rotación individual
    cuadrados[i].dibujar();
    popMatrix();
  }

  Angulo += velocidad; // Rotación global
}

//CUADRADO
Class Cuadrado extends Figuras {
  Float rotacion; // Ángulo de rotación individual

  Cuadrado(float x_, float y_, float r_, color relleno) {
    Super(x_, y_, r_, relleno);
    This.rotacion = 0;
  }

  Void dibujar() {
    pushMatrix();
    translate(x, y);
    rotate(rotacion);
    fill(this.colorRelleno);
    rectMode(CENTER);
    rect(0, 0, 2*r, 2*r);
    popMatrix();
  }

  Void girar(float velocidad) {
    Rotacion += velocidad; 
// Actualiza la rotación individual
  }
}
//FIGURA
Class Figuras {
  Float x;
  Float y;
  Float r;
  Color colorRelleno;

  Figuras(float x_, float y_, float r_, color relleno) {
    This.x = x_;
    This.y = y_;
    This.r = r_;
    This.colorRelleno = relleno;
  }

  Void dibujar() {
    Fill(this.colorRelleno);
    Ellipse(x, y, 2*r, 2*r);
  }
}
