stop();
angle = this._rotation;
if(this._rotation < 0)
{
   angle += 360;
}
onRelease = function()
{
   if(_parent.angle <= 90 && angle > 270)
   {
      _parent.angle += 360;
   }
   else if(_parent.angle > 270 && angle <= 90)
   {
      _parent.angle -= 360;
   }
   if(_parent.targetAngle - _parent.angle < 0)
   {
      _parent.angle += 360;
   }
   else
   {
      _parent.angle -= 360;
   }
   _parent.targetAngle = angle;
   if(!_parent.knob.isDown)
   {
      _parent.knob.gotoAndPlay("down");
   }
   _parent._parent.targetScene = this;
   _parent.hand.onEnterFrame = _parent.turnHand;
   _parent.digitArray = digits.split(",");
   _parent.startDial();
};
onRollOver = function()
{
   shape.onEnterFrame = function()
   {
      this._alpha += 10;
      if(this._alpha >= 100)
      {
         this._alpha = 100;
         delete this.onEnterFrame;
      }
   };
};
onRollOut = function()
{
   shape.onEnterFrame = function()
   {
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         this._alpha = 0;
         delete this.onEnterFrame;
      }
   };
};
