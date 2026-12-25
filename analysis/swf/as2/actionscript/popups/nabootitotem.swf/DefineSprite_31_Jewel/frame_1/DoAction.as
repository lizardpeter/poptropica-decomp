function drag()
{
   this._x += this._xmouse / 2;
   this._y += this._ymouse / 2;
}
function drop()
{
   velY += gravity;
   this._y += velY;
   if(this._y > ground)
   {
      delete this.onEnterFrame;
      this._y = ground;
   }
}
stop();
ground = this._y;
gravity = 1.5;
var curHole = null;
onRollOver = _root.useArrow;
onPress = function()
{
   curHole.jewel = null;
   curHole = null;
   inHole = false;
   onEnterFrame = drag;
   _parent.depth++;
   this.swapDepths(_parent.depth);
};
onRelease = onReleaseOutside = function()
{
   i = 1;
   while(i <= 5)
   {
      hole = _parent["hole" + i];
      if(this.hitTest(hole) && hole.jewel == null)
      {
         delete this.onEnterFrame;
         inHole = true;
         this._x = hole._x;
         this._y = hole._y;
         curHole = hole;
         hole.jewel = this;
         _parent.checkJewels();
      }
      i++;
   }
   if(!inHole)
   {
      velY = 0;
      onEnterFrame = drop;
   }
};
