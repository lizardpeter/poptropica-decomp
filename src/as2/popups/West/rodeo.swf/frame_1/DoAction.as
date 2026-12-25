function initChar()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   nextFrame();
}
stop();
bg._visible = avatar._visible = false;
char = avatar.char;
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
