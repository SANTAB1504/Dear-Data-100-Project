class Ball{
int x;
int y;
int vel  =2;
  Ball(int x, int y){
    this.x = x;
    this.y = y;
    
  
  }
  void move(){
  y+=2;
  }
   void display(){
   fill(255,255,0);
   circle(x,y,10);
   }
}
