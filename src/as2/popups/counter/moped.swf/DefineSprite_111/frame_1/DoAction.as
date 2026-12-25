t = 0;
boy.onEnterFrame = function()
{
   this._x += 2;
   this._y -= 0.1;
   t += 0.05;
   this._y += Math.sin(t);
   if(this._x > 670)
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
};
