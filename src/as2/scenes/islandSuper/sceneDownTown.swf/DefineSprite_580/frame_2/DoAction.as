stop();
this.onEnterFrame = function()
{
   movement();
   hitTests();
   if(currentHit != null && vSpeed > 20)
   {
      this._y = currentHit._y;
      nextFrame();
      _root.showSound("crunch", this._x, this._y);
   }
};
