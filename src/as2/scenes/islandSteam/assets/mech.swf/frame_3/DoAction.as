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
talkHeight = 230;
highJump = -16;
minJump = -10;
dontClimb = true;
copy = _parent.attachMovie("PlatformHit", "mechPlatform", _parent.getNextHighestDepth() + 7);
copy._x = this._x;
copy._y = this._y - 165;
copy._alpha = 0;
mechPan = _parent.createEmptyMovieClip("mechPan", _parent.getNextHighestDepth() + 7);
mechPan.onEnterFrame = function()
{
   if(avatar.hull.tool._currentframe == 2)
   {
      this._x = _x - dir * 120;
   }
   else if(avatar.hull.tool._currentframe == 3)
   {
      this._x = _x - dir * 150;
   }
   else
   {
      this._x = _x;
   }
   this._y = _y - 50;
};
