class TP{
  int X;
  int Y;
  int tpvalue;
  float offset = 0.2;
  TP(int X, int Y, int tpvalue){
  this.X = X;
  this.Y = Y;
  this.tpvalue = tpvalue;}
  void display(){
  for (int i = 0; i<=100; i++){
    if(tpvalue>i){
    fill(255);
    }
    else{
      fill(0);}
    rect(X,Y-(i*offset),10,0.2);
  }
  
  
  
  
  }
  
  
  
}
