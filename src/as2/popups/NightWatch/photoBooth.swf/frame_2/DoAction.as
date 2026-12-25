function initChar()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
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
_root.useArrow();
