bx = _x;
by = _y;
t = Math.random() * 6;
jump = Math.random() * 10 + 10;
onEnterFrame = function()
{
   t += 0.05;
   this._x = bx + 100 * Math.sin(t);
   this._y = by - Math.abs(jump * Math.sin(t * 6));
   if(_parent.chicken._visible && this.hitTest(_parent.chicken.body.hit))
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
};
