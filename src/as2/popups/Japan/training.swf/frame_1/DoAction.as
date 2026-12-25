function initBasho()
{
   basho.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 8421504, "open", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", 1, "bambooCane", 1, "MTHbasho");
   basho.avatar.nextFrame();
   play();
}
stop();
_root.useArrow();
basho._alpha = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", basho);
onEnterFrame = function()
{
   if(basho.loadingFinished && this._framesloaded >= this._totalframes)
   {
      delete onEnterFrame;
      initBasho();
   }
};
