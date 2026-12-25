this.onEnterFrame = function()
{
   movement();
   hitTests();
   if(this._x < 1330)
   {
      _root.trc("reveal from box " + this._parent.revealChewbacabra);
      this._parent.revealChewbacabra();
      delete this.onEnterFrame;
   }
   else if(this._x > 1462)
   {
      this._x = 1461;
   }
};
