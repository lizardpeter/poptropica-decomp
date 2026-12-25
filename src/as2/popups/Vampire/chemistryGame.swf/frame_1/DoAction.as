function initChars()
{
   char.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 3353104, "casual", "fisherman", "wwMarshal", "wwNoName", "wwInvisible", "wwNoName", "HunterGiveUp", 1, 1, 1, "wwRough");
   char._xscale = -100;
   char._visible = false;
   nextFrame();
}
stop();
_root.useArrow();
_root.pointer.gotoAndStop("arrow");
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      char.loadMovie("char.swf");
      onEnterFrame = function()
      {
         if(char.loadingFinished)
         {
            delete onEnterFrame;
            initChars();
         }
      };
   }
};
