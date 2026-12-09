void PlayState0(){
  int XPosImgJ = 30;
  int YposImgJ = 200;
  int XPosImgS = 200;
  int YPosImgS = 200;

  if (PlayState == 0) {
    image(Jevil, XPosImgJ, YposImgJ, 150, 150);
    image(spamton, XPosImgS, YPosImgS, 150, 150);
    image(Gerson, XPosImgS+170, YPosImgS-20, 150, 200);
    image(Pink, XPosImgS+340, YPosImgS-40, 150, 220);
    image(Flowery,30,340,150,200);
    fill(255);
    text("Press I for info",200,50,400);
    if (mousePressed && mouseX > XPosImgJ && mouseX < XPosImgJ + 150 && mouseY > YposImgJ && mouseY < YposImgJ + 150) {
      PlayState = 1;
    }
    if (mousePressed && mouseX > XPosImgS && mouseX < XPosImgS + 150 && mouseY > YPosImgS && mouseY < YPosImgS + 150) {
      PlayState = 2;
    }
     if (mousePressed && mouseX > XPosImgS+170 && mouseX < XPosImgS + 320 && mouseY > YposImgJ && mouseY < YposImgJ + 200) {
      PlayState = 3;
    }
     if (mousePressed && mouseX > XPosImgS+340 && mouseX < XPosImgS + 490 && mouseY > YposImgJ && mouseY < YposImgJ + 200) {
      PlayState = 4;
    }
     if (mousePressed && mouseX > XPosImgJ && mouseX < XPosImgJ + 200 && mouseY > 300 && mouseY < 450) {
      PlayState = 5;
    }
   
    

  }
}
