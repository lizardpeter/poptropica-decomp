mag = 3;
radians = 3.141592653589793 * this._rotation / 180;
ax = -mag * Math.cos(radians);
ay = -mag * Math.sin(radians);
char = _parent.char;
if(this._rotation == 0 || this._rotation == 180)
{
   hor = true;
}
if(this._rotation == 90 || this._rotation == -90)
{
   ver = true;
}
this._alpha = 0;
onEnterFrame = function()
{
   if(_parent.blowing)
   {
      sparkX = this._x + Math.random() * this._width - this._width / 2;
      sparkY = this._y + Math.random() * this._height - this._height / 2;
      sparkVelX = ax * 5 + Math.random() * 6 - 3;
      sparkVelY = ay * 5 + Math.random() * 6 - 3;
      _parent.addSpark(sparkX, sparkY, sparkVelX, sparkVelY, this);
      if(this.hitTest(char.coordinates.x, char.coordinates.y, true))
      {
         char.currentSpecialHit = this;
         char.ground = _parent.baseGround;
         char.jumping = true;
         if(char.charState != "jump")
         {
            char.charState = "jump";
            char.avatar.gotoAndPlay("falling");
         }
         char.airControl = false;
         char.mouseFollow = false;
         char.maxSpeed = char.runMaxSpeed;
         if(char.vSpeed == 0 && !hor)
         {
            char.vSpeed -= 8;
         }
         if(Math.abs(char.speed) < 30)
         {
            char.speed += ax;
         }
         if(Math.abs(char.vSpeed) < 30)
         {
            char.vSpeed += ay;
         }
         char.vAccel = 0;
         if(hor)
         {
            char.vSpeed = (this._y + 30 - char._y) / 4;
         }
         if(ver)
         {
            char.speed = (this._x - char._x) / 4;
         }
      }
   }
   else
   {
   }
};
