function initChars()
{
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 2104328, "open", "wwGSEvil", "mthscaredsumo", 1, "wkteavee01", "wkteavee01", "gasdude", "wkteavee01", 1, "wkteavee01", "wkteavee01");
   char1.avatar.nextFrame();
   char1.nextFrame();
   char1._xscale = 75;
   char1._yscale = 75;
   nextFrame();
}
stop();
_root.useArrow();
_root.pointer.gotoAndStop("arrow");
char1._alpha = 0;
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      char1.loadMovie("char.swf");
      onEnterFrame = function()
      {
         if(char1.loadingFinished)
         {
            delete onEnterFrame;
            initChars();
         }
      };
   }
};
