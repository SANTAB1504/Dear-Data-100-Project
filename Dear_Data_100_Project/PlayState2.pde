void playstate2(){
 int Xbutton = -15;
  int Ybutton = height - 60;  
  if (PlayState == 2) {
    heartColour = color(247, 255, 23);
    int startX = 10;
    int startY = 20;
    image(back_Button, Xbutton, Ybutton, 100, 100);
    

    for (int i = 0; i < battle_data.getRowCount(); i++) {
      int vel = 140;
      int check = battle_data.getRow(i).getInt("battle_id");

      if (check != 2) {
        continue;
      }

      int hp = battle_data.getRow(i).getInt("avg_hp");
      int turn_Num = battle_data.getRow(i).getInt("turn");
      String kris_Turn = battle_data.getRow(i).getString("kris_action");
      String susie_Turn = battle_data.getRow(i).getString("susie_action");
      String ralsei_Turn = battle_data.getRow(i).getString("ralsei_action");
      int grazes = battle_data.getRow(i).getInt("grazes");
      int shots = battle_data.getRow(i).getInt("shots");

      if (startX + 130 > 600) {
        startX = 10;
        startY += 70;
      }

   
     

      he[i] = new Health(startX + 45, startY + 22, hp);
      Heart2[i] = new Heart(startX, startY);
      he[i].display();
      Heart2[i].display();


      boolean clickedThisFrame = mousePressed && !wasMousePressed;
      if (clickedThisFrame && mouseX > startX - 10 && mouseX < startX + 40 && mouseY > startY && mouseY < startY + 60) {
        if (shotsUsed[i] < shots) {
          balls = new Ball(startX + 30, startY + 33);
          shotsUsed[i]++;
        }
      }

      if (balls != null) {
        balls.move();
        balls.display();
      }
       if (grazes > 0) {
        noFill();
        stroke(247, 255, 23, 180);
        strokeWeight(map(grazes, 1, 15, 1, 4));
        ellipse(startX + 15, startY + 15, 22 + grazes * 2, 22 + grazes * 2);
        noStroke();
      }

      if (mouseX > startX - 10 && mouseX < startX + 40 && mouseY > startY && mouseY < startY + 60) {
        fill(255, 255, 255);
        rect(startX + 10, 450, 260, 200);
        fill(0);
        text("Turn Number: " + turn_Num, startX + 10, 467);
        text("Kris Action: " + kris_Turn, startX + 10, 485);
        text("Susie Action: " + susie_Turn, startX + 10, 503);
        text("Ralsei Action: " + ralsei_Turn, startX + 10, 521);
        text("Grazes: " + grazes, startX + 10, 539);
        text("Shots: " + shotsUsed[i] + "/" + shots, startX + 10, 557);
        text("Average HP :" + hp, startX + 10, 587);
      }

      startX += vel;
    
  }
  if (mousePressed && mouseX > Xbutton && mouseX < Xbutton + 100 && mouseY > Ybutton && mouseY < Ybutton + 100) {
    PlayState = 0;
  }

  
  }
}
