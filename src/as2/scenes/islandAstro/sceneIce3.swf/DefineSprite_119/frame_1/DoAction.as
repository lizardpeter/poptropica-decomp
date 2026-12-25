function regRotate()
{
   this._rotation += speed;
}
function slowDown()
{
   t++;
   if(t % 10 == 0 && speed < -4)
   {
      speed++;
   }
   this._rotation += speed;
}
var speed = -30;
var t = 0;
this.onEnterFrame = regRotate;
