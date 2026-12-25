this.onEnterFrame = function()
{
   if(_parent.pokerOn != true)
   {
      movement();
      hitTests();
      i = 1;
      while(i < 7)
      {
         _parent["boxHit" + i]._x = _parent.boxHit0._x;
         i++;
      }
   }
   this._alpha = 100;
   if(this._x > 2645)
   {
      this._x = 2645;
   }
   if(this._x < 100)
   {
      this._x = 100;
   }
};
