this.onEnterFrame = function()
{
   movement();
   _parent.boxHit2._rotation = -8.5;
   _parent.boxHit2._y += 18;
   _parent.boxHit2._x -= 5;
   if(this._x > 715)
   {
      this._x = 715;
   }
   if(this._x > 700 || this._x < 380)
   {
      _parent.subExit._x = 538;
   }
   else
   {
      _parent.subExit._x = 900;
   }
   _parent.box3._x = this._x;
   if(cnt > 10)
   {
      _parent.updateBedX();
   }
   cnt++;
};
