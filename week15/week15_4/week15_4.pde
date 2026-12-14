//week15-4
void setup(){
  size(600,500);
}
float fruitX = 100,fruitY = 400,vx =6, vy = -25;
void draw(){
  background(0);
  fill(#FC1414);
  fruitX +=vx;
  fruitY += vy;
  vy +=0.98;
  ellipse(fruitX,fruitY,60,60);
  fill(255,255,0);
  textSize(60);
  text(fruitC,fruitX,fruitY);
  if(fruitY > 500+30)restartFruit();
}
char fruitC;
void restartFruit(){
  String alphabet = "abcdefghijklmnopqyrstuvwxyz;";
  fruitC = alphabet.charAt(int(random(alphabet.length())));
  fruitX = random(100,500);
  fruitY = 500+30;
  vx = random(3,6);
  if(fruitX >300)vx = -vx;
  vy = random(-24,-30);
}
