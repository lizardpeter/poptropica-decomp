function initChar()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 9531728, 12563612, "casual", "astroKing", "wwRough", "wwRough", "wwInvisible", "wwRough", "wwMarshal", 1, 1, 1, "wwRough");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 7692628, "casual", "wwGambler", "wwSlouch01", 1, "wwSlouch01", "wwSlouch01", "wwMarshal", 1, 1, 1, "wwGSEvil");
   char2.avatar.nextFrame();
   nextFrame();
}
stop();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
loader.loadClip("char.swf", char1);
loader.loadClip("char.swf", char2);
onEnterFrame = function()
{
   if(char.loadingFinished && char1.loadingFinished && char2.loadingFinished)
   {
      delete onEnterFrame;
      initChar();
   }
};
