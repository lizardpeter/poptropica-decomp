function targetFunction()
{
   _parent.char.action("place");
   delete onRelease;
   delete onRollOver;
   targetY = startY + 120;
   vx = (targetY - this._y) / 40;
   this.onEnterFrame = drop;
   _root.takeClick._visible = true;
   _parent.panChar = _parent.witch;
}
function drop()
{
   ax = (targetX - this._x) / 24;
   ay = (targetY - this._y) / 24;
   vx += ax;
   vy += ay;
   vx *= damp;
   vy *= damp;
   this._x += vx;
   this._y += vy;
   jointX = startX;
   jointY = (this._y + startY) / 2;
   clear();
   lineStyle(1,15921348,100);
   moveTo(startX - this._x,startY - this._y);
   curveTo(jointX - this._x,jointY - this._y,0,0);
   i = 1;
   while(i <= 8)
   {
      leg = this["leg" + i];
      leg._rotation = leg.startRotation - 12 * (vy / leg._y) * (leg._x / Math.abs(leg._x));
      i++;
   }
   if(Math.abs(ay) < 0.05)
   {
      delete onEnterFrame;
      _parent.scareWitch();
   }
}
vx = 0;
vy = 0;
ax = 0;
ay = 0;
damp = 0.8;
startX = this._x;
startY = this._y;
targetX = startX;
targetY = startY;
jointX = startX;
jointY = startY;
i = 1;
while(i <= 8)
{
   leg = this["leg" + i];
   leg.startRotation = leg._rotation;
   i++;
}
onRollOver = _root.useArrow;
onRelease = function()
{
   if(_parent.char._y > this._y)
   {
      _root.manualSay(_parent.char,"I can\'t reach\nit from here.");
   }
   else
   {
      _parent.char.clickClipTarget(this);
   }
};
