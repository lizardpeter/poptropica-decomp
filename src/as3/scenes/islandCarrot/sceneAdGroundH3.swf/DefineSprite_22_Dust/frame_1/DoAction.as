drag = 0.95;
this.onEnterFrame = function()
{
   xVel *= drag;
   yVel *= drag;
   this._x += xVel;
   this._y += yVel;
};
