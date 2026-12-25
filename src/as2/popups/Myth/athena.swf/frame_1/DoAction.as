function loadChar()
{
   athena.createNPC(0, 0, 0, 0, "specific", 0, null, 15121533, 0, "squint", "athena", "athena", 1, "athena", "athena", "athena", "athena", "athena", 1, "athena");
   athena.avatar.nextFrame();
   athena._xscale = athena._yscale = athena.charScale = 130;
   delete athena.onRollOver;
   delete athena.onPress;
   nextFrame();
}
stop();
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
athena._alpha = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", athena);
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes && athena.loadingFinished)
   {
      delete onEnterFrame;
      loadChar();
   }
};
bg._alpha = 0;
bg.onEnterFrame = function()
{
   if(this._alpha < 100)
   {
      this._alpha += 5;
   }
   else
   {
      delete this.onEnterFrame;
   }
};
