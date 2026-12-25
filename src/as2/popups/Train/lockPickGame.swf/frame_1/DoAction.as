function initChars()
{
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 4470824, "squint", 14, 1, "mtHoudini", "mtHoudini", "mtHoundini", "mtHoudini", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.avatar.head.facial._visible = false;
   nextFrame();
}
stop();
_root.useArrow();
char1 = tank.char1;
tank._visible = false;
this.onEnterFrame = function()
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
