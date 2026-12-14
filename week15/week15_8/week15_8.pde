//week15-8
void setup(){
  size(600,500);
}
float fruitX = 100,fruitY = 400,vx =6, vy = -25;
void draw(){
  if (state==0)drawWaiting();
  if (state==1)drawGame();
  if (state==2)drawEnding();
}
int state = 0;
void drawEnding(){
  if(blood<=0){
    background(0);
    fill(255,0,0);
    textAlign(CENTER,CENTER);
    text("You  Lose!",300,250);
  }
  if (combo >=5){
    background(0,255,0);
    fill(255,255,0);
    textAlign(CENTER,CENTER);
    text("You  Win!",300,250);
  }
}
void drawWaiting(){
  background(#FFFFF2);
  fill(#1477FC);
  textSize(30);
  text("Plase change BoPoMoFo to English",50,200);
  text("THE ENTER the game",50,300);
  if(keyPressed &&(key==ENTER||key==RETURN))state = 1;
}
int blood = 10,combo = 0;
int countDown=0;
void drawGame(){
  if(blood <=0)state = 2;
  if (combo >=5)state= 2;
  if(countDown>0){
    countDown--;
    background(#23FC14);
  }else background(0);
  rect(0,0,60*blood,50);
  fill(#FC1414);
  fruitX +=vx;
  fruitY += vy;
  vy +=0.98;
  ellipse(fruitX,fruitY,60,60);
  fill(255,255,0);
  textSize(60);
  text(fruitC,fruitX,fruitY);
  text("COMBO:"+combo,200,150);
  if(fruitY > 500+30){
    combo = 0;
    blood--;
    background(255,0,0);
    restartFruit();
}
if(keyPressed&&key==fruitC){
  combo++;
  countDown = 60;
  if(blood<10)blood++;
  background(0,255,0);
  restartFruit();
  }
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
