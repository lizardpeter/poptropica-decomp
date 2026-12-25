this.onEnterFrame = function()
{
   movement();
   hitTests();
   if(this._x > 1542)
   {
      this._x = 1542;
   }
};
