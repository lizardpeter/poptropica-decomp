function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 15455166, 10066329, "open", 14, "SRboomer", 1, "SRboomer", "Glighthouse", "eiffel", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   nextFrame();
}
stop();
this.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
overlay._alpha = 0;
onEnterFrame = function()
{
   overlay._alpha += 5;
   if(overlay._alpha >= 120)
   {
      onEnterFrame = function()
      {
         if(this._framesloaded >= this._totalframes && char.loadingFinished && char1.loadingFinished)
         {
            delete this.onEnterFrame;
            initChars();
         }
      };
   }
};
char._alpha = char1._alpha = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
loader.loadClip("char.swf", char1);
