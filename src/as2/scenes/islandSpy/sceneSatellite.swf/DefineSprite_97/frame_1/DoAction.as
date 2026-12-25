function appear()
{
   this._visible = true;
   this._alpha = 0;
   this._x = startX;
   this._y = startY;
   this._xscale = 100;
   arm1._rotation = arm1Start;
   arm1.arm2._rotation = arm2Start;
   arm1.arm2.arm3._rotation = arm3Start;
   velX = 0;
   velY = 0;
   accelX = 0;
   accelY = 0;
   arm1.targetAngle = 0;
   arm1.arm2.targetAngle = 0;
   arm1.arm2.arm3.targetAngle = 0;
   arm1.factor = 8;
   arm1.arm2.factor = 6;
   arm1.arm2.arm3.factor = 4;
   arm1.extendAngle = -15;
   arm1.arm2.extendAngle = 60;
   arm1.arm2.arm3.extendAngle = 10;
   this.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 20;
      }
      else
      {
         this._alpha = 100;
         this.onEnterFrame = movement;
      }
   };
   arm1.onEnterFrame = arm1.arm2.onEnterFrame = arm1.arm2.arm3.onEnterFrame = armMovement;
}
function movement()
{
   delX = _parent.char._x - this._x;
   if(delX == 0)
   {
      delX = 0.01;
   }
   if(_parent.char.hurting)
   {
      delY = _parent.char._y - 350 - this._y;
   }
   else
   {
      delY = _parent.char._y - _parent.char.charScale - 80 - this._y;
   }
   dist = Math.sqrt(delX * delX + delY * delY);
   rad = Math.atan(delY / delX);
   if(delX >= 0)
   {
      rad += 3.141592653589793;
   }
   accelX = -2 * Math.cos(rad);
   accelY = -2 * Math.sin(rad);
   velX += accelX;
   velY += accelY;
   velX *= 0.8;
   velY *= 0.8;
   this._x += velX;
   this._y += velY;
   if(velX < 0)
   {
      this._xscale = -100;
   }
   else
   {
      this._xscale = 100;
   }
   if(arm1.arm2.arm3.hitTest(_parent.char.avatar.hit) && !_parent.char.hurting)
   {
      arm1.arm2.arm3.play();
      _parent.char.hurting = true;
      _parent.char.ground = _parent.baseGround;
      _parent.char.jumping = true;
      _parent.char.charState = "jump";
      _parent.char.avatar.gotoAndPlay("hurt");
      _parent.char.spin = -6;
      _parent.char.vSpeed = -10;
      _root.showSound("shock", _parent.char._x, _parent.char._y - 50);
   }
}
function armMovement()
{
   this._rotation += (this.targetAngle - this._rotation) / this.factor;
   if(dist < 150 && !_parent.char.hurting)
   {
      this.targetAngle = this.extendAngle;
   }
   else if(Math.random() * 30 < 1)
   {
      this.targetAngle = Math.random() * 90 - 45;
   }
}
startX = this._x;
startY = this._y;
this._alpha = 0;
arm1Start = arm1._rotation;
arm2Start = arm1.arm2._rotation;
arm3Start = arm1.arm2.arm3._rotation;
maxSpeed = 6;
