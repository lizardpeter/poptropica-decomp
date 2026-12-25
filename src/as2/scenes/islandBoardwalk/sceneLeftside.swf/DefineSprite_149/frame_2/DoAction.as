this.onEnterFrame = function()
{
   if(_parent.canClosed == true)
   {
      movement();
      hitTests();
      _parent.boxHit2._y = 1250;
   }
   if(this._x > 4330)
   {
      this._x = 4330;
   }
   if(this._x < 1338)
   {
      this._x = 1338;
   }
};
