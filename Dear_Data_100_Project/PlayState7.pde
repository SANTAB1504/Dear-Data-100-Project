void PlayState7(){
  if (PlayState == 7){
   int Xbutton = -15;
  int Ybutton = height - 60;  
  image(back_Button, Xbutton, Ybutton, 100, 100);
   text("This is a data visualization program inspired by aspects of Deltarune such as sprites made by Toby Fox. The Pixel Art has been produced by me,some with code some with libresprite,while they are produced by me I have been inspired by in game characters, which falls under fair use",10,60,width-3,height);
    text("Key: There are 5 bosses in which you can explore turn by turn stats such as Health Value what was done in the battle etc,you can hover over the hearts to find exact details of that Turn,one has a unique interaction. Press back to go to the main screen and look at other bosses. There is an interesing interaction I found between grazes and how my code draws hearts try pressing C! ",10,200,width,height);
    if (mousePressed && mouseX > Xbutton && mouseX < Xbutton + 100 && mouseY > Ybutton && mouseY < Ybutton + 100) {
      PlayState = 0;
    }
    } 
}
