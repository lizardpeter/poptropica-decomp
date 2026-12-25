function followParent()
{
   this.degrees = this.tp._rotation - offset;
   this.radians = 3.141592653589793 * this.degrees / 180;
   this._y = this.tp._y + r * Math.sin(this.radians);
   if(this._y > ground)
   {
      this._y = ground;
   }
   else
   {
      this._x = this.tp._x + r * Math.cos(this.radians);
   }
   this._rotation = this.degrees;
   if(this.hitTest(char.avatar.hit) && !char.hurting)
   {
      char.hurting = true;
      char.ground = _parent.baseGround;
      char.jumping = true;
      char.charState = "jump";
      char.avatar.gotoAndPlay("hurt");
      char.spin = -4;
      char.vSpeed = -15;
      char.speed = 20;
      _root.showSound("ouch",char._x,char._y - 50);
   }
}
r = 36;
maxOffset = 40;
offset = maxOffset;
tOffset = 0;
ao = 0;
vo = 0;
maxSpeed = 5;
speed = 0;
jumping = false;
ground = p0._y;
turn = 0;
startX = this._x;
dir = -1;
wait = 0;
char = _parent.char;
i = 1;
while(i <= 8)
{
   p = this["p" + i];
   p.tp = this["p" + (i - 1)];
   p.onEnterFrame = followParent;
   i++;
}
onEnterFrame = function()
{
   ao = (tOffset - offset) / 40;
   vo += ao;
   vo *= 0.9;
   offset += vo;
   if(offset > maxOffset)
   {
      offset = maxOffset;
   }
   this._x += speed;
   turn += speed;
   this._rotation = turn;
   if(turn >= 360 || turn <= -360)
   {
      turn = 0;
      speed = 0;
      tOffset = 0;
   }
   if(speed == 0)
   {
      wait++;
      if(wait == 60)
      {
         tOffset = maxOffset;
      }
      if(wait > 70)
      {
         wait = 0;
         dir *= -1;
         speed = dir * maxSpeed;
      }
   }
};
