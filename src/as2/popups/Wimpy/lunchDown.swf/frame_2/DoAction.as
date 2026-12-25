function initChar()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.avatar.gotoAndStop("sitStart");
   nextFrame();
}
stop();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete onEnterFrame;
      initChar();
   }
};
