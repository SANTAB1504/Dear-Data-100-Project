void PlayState4(){
if (PlayState ==4){
int Xbutton = -15;
  int Ybutton = height - 60;  
  int startX = 10;
    int startY = 20;

    image(back_Button, Xbutton, Ybutton, 100, 100);
    heartColour = color(242, 20, 176);
    
    for (int i = 0; i < battle_data.getRowCount(); i++) {
      int vel = 140;
      int check = battle_data.getRow(i).getInt("battle_id");

      if (check != 4) {
        continue;
      }

      int healthVal = battle_data.getRow(i).getInt("avg_hp");
      int turn_Num = battle_data.getRow(i).getInt("turn");
      String kris_Turn = battle_data.getRow(i).getString("kris_action");
      String susie_Turn = battle_data.getRow(i).getString("susie_action");
      String ralsei_Turn = battle_data.getRow(i).getString("ralsei_action");
      int grazes = battle_data.getRow(i).getInt("grazes");
      int tp_Val = battle_data.getRow(i).getInt("tp");

      if (startX + 130 > 600) {
        startX = 10;
        startY += 70;
      }

      
     
      

      he[i] = new Health(startX + 45, startY + 22, healthVal);
      Heart2[i] = new Heart(startX, startY);
      tp_Pink[i] = new TP(startX , startY + 48, tp_Val / 2);
      he[i].display();
      Heart2[i].display();
      
       if (grazes > 0) {
        noFill();
        stroke(255, 80, 80, 180);
        strokeWeight(map(grazes, 1, 15, 1, 4));
        ellipse(startX + 20, startY + 20, 22 + grazes * 2, 22 + grazes * 2);
        noStroke();}
        tp_Pink[i].display();

      if (mouseX > startX - 10 && mouseX < startX + 40 && mouseY > startY && mouseY < startY + 60) {
        fill(255);
        rect(startX + 10, 450, 260, 200);
        fill(0);
        text("Turn Number: " + turn_Num, startX + 10, 467);
        text("Kris Action: " + kris_Turn, startX + 10, 485);
        text("Susie Action: " + susie_Turn, startX + 10, 503);
        text("Ralsei Action: " + ralsei_Turn, startX + 10, 521);
        text("Grazes: " + grazes, startX + 10, 539);
        text("Average HP :" + healthVal, startX + 10, 557);
        text("TP value:" + tp_Val,startX+10,5736);
      }

      startX += vel;
    }

    if (mousePressed && mouseX > Xbutton && mouseX < Xbutton + 100 && mouseY > Ybutton && mouseY < Ybutton + 100) {
      PlayState = 0;
    }
  

}
}
