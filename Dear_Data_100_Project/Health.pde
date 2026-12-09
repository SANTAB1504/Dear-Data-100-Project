class Health{
int HPposX = 30;
int HPposy = 40;
float HealthVal = 40;
 Health(int HPposX,int HPposy, float HealthVal){
    this.HPposX = HPposX;
    this.HPposy = HPposy;
    this.HealthVal = HealthVal;
}
void display() {
for (int square =0; square<100; square += 1){
if(square< HealthVal){
fill(0,255,0);}
else{
fill(255,0,0);
    }
rect(HPposX+square*1,HPposy,10,20);
    }
  }
}
