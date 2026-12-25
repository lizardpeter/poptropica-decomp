function initChar()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   crateUp.char.createBackPlayer();
   crateUp.char.avatar.nextFrame();
   nextFrame();
}
stop();
crateUp._visible = false;
char._visible = false;
var loader = new MovieClipLoader();
var loader2 = new MovieClipLoader();
loader.loadClip("char.swf", crateUp.char);
loader2.loadClip("char.swf", char);
onEnterFrame = function()
{
   if(char.loadingFinished && crateUp.char.loadingFinished)
   {
      delete onEnterFrame;
      initChar();
   }
};
