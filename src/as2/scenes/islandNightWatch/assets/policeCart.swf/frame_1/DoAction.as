function initChar()
{
   charClip.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 4536617, "casual", 6, 1, "nw_roburg", 1, "nw_burg", "nw_burg", 1, 1, 1, 1);
   charClip.avatar.nextFrame();
   nextFrame();
}
stop();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", charClip);
onEnterFrame = function()
{
   if(charClip.loadingFinished)
   {
      delete onEnterFrame;
      initChar();
   }
};
