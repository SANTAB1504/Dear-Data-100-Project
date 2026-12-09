Health myHealth;
Ball balls;
TP newTp;
Heart[] Heart2;
Health[] he;
TP[] tp_Pink;
int[] shotsUsed;
Table battle_data;
PImage Jevil;
PImage spamton;
PImage back_Button;
PImage Gerson;
PImage Pink;
PImage Flowery;
color heartColour;
int grazing = 0;
boolean isGraze;
int PlayState = 0;
boolean wasMousePressed = false; 


void setup() {
  size(700, 700);
  
  textSize(20);
  textAlign(LEFT);
  battle_data = loadTable("battle.csv", "header");
  Heart2 = new Heart[battle_data.getRowCount()];
  Jevil = loadImage("jevil5.png");
  spamton = loadImage("Spamton5.png");
  Gerson = loadImage("thegoat2.png");
  Pink = loadImage("pink.png");
  Flowery = loadImage("flowery.png");
  back_Button = loadImage("Back Button.png");
  myHealth = new Health(100, 100, 25);
  he = new Health[battle_data.getRowCount()];
  shotsUsed = new int[battle_data.getRowCount()];
  tp_Pink = new TP[battle_data.getRowCount()];
}

void draw() {
  background(0, 0, 0);

  screenChange_behavior();
  wasMousePressed = mousePressed;
  
}



void screenChange_behavior() {
  
PlayState0();
PlayState1();
playstate2();
PlayState3();
PlayState4();
PlayState5();
PlayState6();
PlayState7();
PlayState8();
}
void keyPressed(){
 if (key  == 'i'){
    PlayState = 7;
  }
  if(key == 'a'){    
    PlayState = 6;}
  if(key == 'c'){
  PlayState = 8;
  }  
}
