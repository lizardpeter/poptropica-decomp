function initChars()
{
   char.createNPC(0, 0, 0, 0, "specific", 1, 1, 14150857, 0, "squint", 355, "lc_sickastro", "lc_mic2", 1, 1, "directord", 1, "lc_helmet", "lc_astronaut", 1);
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
