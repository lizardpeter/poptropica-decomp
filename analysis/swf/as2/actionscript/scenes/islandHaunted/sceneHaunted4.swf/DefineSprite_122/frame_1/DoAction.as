gotoAndStop(Math.ceil(Math.random() * 3));
vx = 0;
vy = 0;
left = _parent.leftLimit + 50;
right = _parent.rightLimit - 50;
up = _parent.upLimit + 100;
down = _parent.downLimit - 100;
t = Math.random() * 6;
lineX = 0;
onEnterFrame = function()
{
   t += 0.1;
   vx += 0.1 * Math.sin(t);
   vx *= 0.95;
   vy *= 0.95;
   _X = _X + vx;
   _Y = _Y + vy;
   if(_X < left)
   {
      _X = left;
      vx = 0;
   }
   else if(_X > right)
   {
      _X = right;
      vx = 0;
   }
   if(_Y < up)
   {
      _Y = up;
      vy = 0;
   }
   else if(_Y > down)
   {
      _Y = down;
      vy = 0;
   }
   _rotation = vx;
   lineX = (- vx) * 2;
   clear();
   lineStyle(1,16777215,50);
   moveTo(0);
   curveTo(0,30,lineX,75);
};
shape.onRollOver = _root.useArrow;
shape.onRelease = function()
{
   vx += (- this._xmouse) / 2;
   vy += (- this._ymouse) / 2;
};
