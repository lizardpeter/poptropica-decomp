this.onEnterFrame = function()
{
   if(!this.hitTest(_parent.duck.hit))
   {
      if(this._x > 2815)
      {
         this._x = 2815;
      }
      else
      {
         movement();
         hitTests();
      }
   }
   else
   {
      this._x += 40;
   }
   if(this.hitTest(_parent.swimHit))
   {
      this._y = _parent.swimHit._y;
   }
};
