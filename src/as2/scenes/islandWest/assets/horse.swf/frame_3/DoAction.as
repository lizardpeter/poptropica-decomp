if(npc && !checkHits)
{
   baseGround = this._y;
}
onEnterFrame = function()
{
   playerMovement();
   hitTests();
};
char.avatar.gotoAndPlay("ride");
fastSpin = slowSpin = 0;
talkHeight = 210;
highJump = -16;
minJump = -10;
dontClimb = true;
walkMaxSpeed = 10;
runMaxSpeed = 30;
charScale = this._yscale = 85;
this._xscale = charScale * Math.abs(this._xscale) / this._xscale;
char._xscale = char._yscale = 10000 / charScale;
char._y += (100 - charScale) / 3;
char.curAngle = 0;
char.onEnterFrame = function()
{
   this.curAngle += (-avatar.Saddle._rotation + 180 - this.curAngle) / 2;
   this._rotation = this.curAngle;
};
if(npc)
{
   isMasked = true;
   delete avatar.Saddle.hit.onRollOver;
   delete avatar.Saddle.hit.onRelease;
}
else
{
   copy = _parent.attachMovie("PlatformHit", "horsePlatform", _parent.getNextHighestDepth() + 7);
   copy._x = this._x;
   copy._y = this._y - 150 * charScale / 100;
   copy._alpha = 0;
   copy.onEnterFrame = function()
   {
      this._x = _x;
      this._y = _y - 150 * charScale / 100;
   };
   horsePan = _parent.createEmptyMovieClip("horsePan", _parent.getNextHighestDepth() + 7);
   horsePan.onEnterFrame = function()
   {
      this._x = _x;
      this._y = _y - 50;
      if(_parent.useTargetControl)
      {
         walkMaxSpeed = 6;
      }
      else
      {
         walkMaxSpeed = 10;
      }
   };
}
