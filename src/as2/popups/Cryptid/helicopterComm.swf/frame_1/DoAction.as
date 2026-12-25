function initChars()
{
   screen.npc.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 13421772, "casual", "haroldMews", "haroldMews", "haroldMews", 1, "haroldMews", "haroldMews", 1, 1, 1, 1);
   screen.npc.avatar.nextFrame();
   screen.npc.nextFrame();
   nextFrame();
   screen._visible = true;
}
stop();
onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
screen._visible = false;
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      screen.npc.loadMovie("char.swf");
      onEnterFrame = function()
      {
         if(screen.npc.loadingFinished)
         {
            delete onEnterFrame;
            initChars();
         }
      };
   }
};
