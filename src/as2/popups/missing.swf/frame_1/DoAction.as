function initChars()
{
   char.createNPC(0, 0, 0, 0, "specific", 0, null, 16769649, 0, "open", 9, 1, 1, 29, 19, 14, 1, 1);
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 12025416, 0, "squint", 11, 1, 1, 39, 23, 9, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 15383296, "open", 15, 1, 1, 7, 26, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 12025416, 0, "open", 5, 1, 1, 35, 22, 2, 1, 1);
   char3.avatar.nextFrame();
   char.avatar.head.eyes.pupils.gotoAndStop(2);
   char1.avatar.head.eyes.pupils.gotoAndStop(2);
   char2.avatar.head.eyes.pupils.gotoAndStop(2);
   char3.avatar.head.eyes.pupils.gotoAndStop(2);
   delete char.onPress;
   delete char1.onPress;
   delete char2.onPress;
   delete char3.onPress;
   play();
}
stop();
_root.useArrow();
savedFilter = char.filters;
char._alpha = char1._alpha = char2._alpha = char3._alpha = 0;
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished && this._framesloaded > 0)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
