function initChars()
{
   char.createNPC(0, 0, 0, 0, "specific", 1, 1, 16506827, 16106581, 1, 69, 1, "lc_mic", "lc_slayton", "lc_slayton", "hillary", 1, 1, 1, 1);
   char.avatar.nextFrame();
   char.nextFrame();
   play();
}
stop();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
this.onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete this.onEnterFrame;
      initChars();
   }
};
