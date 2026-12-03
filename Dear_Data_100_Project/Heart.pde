class Heart { 
  //Heart Pos
  int Xpos = 0;
  int Ypos = -10;
 
  
  int[][] PixelMap= {

  {0,0,0,0,0,0,0,0,0,0},
  {0,0,0,0,0,0,0,0,0,0},
  {0,0,0,0,0,0,0,0,0,0},
  {0,0,0,grazing,grazing,0,grazing,grazing,0,0},
  {0,0,grazing,1,1,grazing,1,1,grazing,0},
  {0,grazing,1,1,1,1,1,1,1,grazing},
  {0,grazing,1,1,1,1,1,1,1,grazing},
  {0,0,grazing,1,1,1,1,1,grazing,0},
  {0,0,0,grazing,1,1,1,grazing,0,0},
  {0,0,0,0,grazing,1,grazing,0,0,0}
};
  Heart(int Xpos,int Ypos){
  this.Xpos = Xpos;
  this.Ypos = Ypos;
  }
 void display(){
  for (int column = 0; column<10; column+=1){
    for (int rows = 0; rows<10; rows = rows +1){
    if (PixelMap[rows][column] == 1){
     fill(heartColour);
      noStroke();}
     else{
       fill(0);
         }
    if(PixelMap[rows][column] ==2){
    fill(255);
    
    }
    noStroke();
    rect(Xpos+column*5,Ypos+rows*5,5,5);
    }
  
   }
  }
 }
