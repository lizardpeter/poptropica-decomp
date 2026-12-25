function initChars()
{
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 15919833, 10066329, "squint", "Gcrone", "bags", "Gcrone", "Gboater", "Gcrone", "Gcrone", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   nextFrame();
}
stop();
_root.useArrow();
world._alpha = 0;
char1 = world.window.npc;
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
