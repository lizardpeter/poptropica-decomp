stop();
this.onEnterFrame = function()
{
   movement();
   hitTests();
   if(currentHit != null && vSpeed > 20 && currentHit.funcName == "groundHit")
   {
      this._y = currentHit._y;
      nextFrame();
   }
};
