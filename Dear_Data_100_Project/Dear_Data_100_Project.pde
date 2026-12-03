Health myHealth;
Ball balls;
Heart[] Heart2;
Health[] he;
Table battle_data;
PImage Jevil;
PImage spamton;
PImage back_Button;
color heartColour;
int grazing;
boolean isGraze;
int PlayState = 0;
  void setup(){
  size(700,700);
  textSize(20);
  textAlign(LEFT);
  battle_data = loadTable("battle.csv","header");
  Heart2 = new Heart[battle_data.getRowCount()];
  Jevil = loadImage("jevil5.png");
  spamton = loadImage("Spamton5.png");
  back_Button =  loadImage("Back Button.png");
  myHealth = new Health(100,100,25);
  he = new Health[battle_data.getRowCount()];
  balls = new Ball(2,2);
  

}
void draw(){
background(0,0,0);
ScreenChange();
screenChange_behavior();

}

void ScreenChange(){
int XPosImgJ = 30;
int YposImgJ = 200;
int XPosImgS = 200;
int YPosImgS = 200;

if (PlayState == 0){
image(Jevil,XPosImgJ,YposImgJ,150,150);
image(spamton,XPosImgS,YPosImgS,150,150);
if(mousePressed && mouseX>XPosImgJ && mouseX<XPosImgJ+150 && mouseY>YposImgJ && mouseY<YposImgJ +150){
  PlayState= 1;}
if(mousePressed && mouseX>XPosImgS && mouseX<XPosImgS+150 && mouseY>YPosImgS && mouseY<YPosImgS +150){
  PlayState= 2;}  
  

}

 }
void screenChange_behavior()

{int Xbutton = -15; 
int Ybutton = height - 60;
  if (PlayState == 1){
int startX = 10;
int startY = 20;

image(back_Button,Xbutton,Ybutton,100,100);
heartColour = color(255,0,0);


for (int i = 0; i<battle_data.getRowCount(); i++){
int vel = 140;
int check = battle_data.getRow(i).getInt("battle_id");




if (check != 1){
break;
}
int healthVal = battle_data.getRow(i).getInt("avg_hp");
int turn_Num = battle_data.getRow(i).getInt("turn");
String kris_Turn = battle_data.getRow(i).getString("kris_action");
String susie_Turn = battle_data.getRow(i).getString("susie_action");
String ralsei_Turn = battle_data.getRow(i).getString("ralsei_action");
String grazes = battle_data.getRow(i).getString("grazes");
if (startX+130>600){
startX = 10;
startY += 70;

}
he[i] = new Health(startX+45,startY+22,healthVal);
Heart2[i] = new Heart(startX,startY);
he[i].display();
Heart2[i].display();
if (mouseX > startX - 10 && mouseX < startX + 40 && mouseY > startY && mouseY < startY + 60) {
  
  fill(255);
  
  rect(startX +10, 450, 260,200);
  
   fill(0);
   text("Turn Number: " + turn_Num,startX+10,467);
   fill(0);
   text("Kris Action: " + kris_Turn ,startX+10,485);
   text("Susie Action: " + susie_Turn, startX+10,503);
   text("Ralsei Action: " + ralsei_Turn, startX+10,521);
   text("Grazes: "+ grazes, startX+10,539);
   text("Average HP :"+ healthVal, startX+10, 557);
   
}
startX += vel;

}
if(mousePressed && mouseX>Xbutton && mouseX<Xbutton+100 && mouseY>Ybutton && mouseY<Ybutton+100){
PlayState = 0;

}

}
if (PlayState == 2){


heartColour = color(247,255,23);
int startX = 10;
int startY= 20;
image(back_Button,Xbutton,Ybutton,100,100);


for (int i = 0; i<battle_data.getRowCount(); i++){

int vel = 140;
int check = battle_data.getRow(i).getInt("battle_id");

if (check == 1){

continue;

}
int hp = battle_data.getRow(i).getInt("avg_hp");
int turn_Num = battle_data.getRow(i).getInt("turn");
String kris_Turn = battle_data.getRow(i).getString("kris_action");
String susie_Turn = battle_data.getRow(i).getString("susie_action");
String ralsei_Turn = battle_data.getRow(i).getString("ralsei_action");
String grazes = battle_data.getRow(i).getString("grazes");
int shots  = battle_data.getRow(i).getInt("shots");
int count = 0;

if (startX+130>600){
startX = 10;
startY += 70;

}
he[i] = new Health(startX+45,startY+22,hp);
Heart2[i] = new Heart(startX,startY);
he[i].display();
Heart2[i].display();

if (mouseX > startX - 10 && mouseX < startX + 40 && mouseY > startY && mouseY < startY + 60) {
  if(mousePressed){
fill(233,0,0);
balls =  new Ball(startX,startY);
balls.display();
balls.move();

  }
  fill(255, 255, 255);
  rect(startX +10, 450, 260,200);
 fill(0);
   text("Turn Number: " + turn_Num,startX+10,467);
   fill(0);
   text("Kris Action: " + kris_Turn ,startX+10,485);
   text("Susie Action: " + susie_Turn, startX+10,503);
   text("Ralsei Action: " + ralsei_Turn, startX+10,521);
   text("Grazes: "+ grazes, startX+10,539);
   text("Shots: "+ shots, startX+10, 557);
   text("Average HP :"+ hp, startX+10, 587);
  
}


startX += vel;

}
}

if(mousePressed && mouseX>Xbutton && mouseX<Xbutton+100 && mouseY>Ybutton && mouseY<Ybutton+100){
PlayState = 0;
  } }
