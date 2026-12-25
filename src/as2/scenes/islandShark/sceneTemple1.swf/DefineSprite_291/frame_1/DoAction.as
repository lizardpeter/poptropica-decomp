function init()
{
   if(char.avatar.checkEvent("openedTemple"))
   {
      wallDoor.id = null;
      door._visible = false;
   }
   else
   {
      wallExit._visible = false;
      btnPuzzle.onRollOver = _root.useArrow;
      btnPuzzle.onPress = function()
      {
         _root.popup("sharkpuzzle.swf", true);
      };
      btnPuzzle.onEnterFrame = function()
      {
         if(char._x < 293)
         {
            this._visible = true;
         }
         else
         {
            this._visible = false;
         }
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 12025416, 4796957, "squint", 5, "shadow1", 1, 24, "explorer", "explorer", "explorer", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1344;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2800;
upLimit = 0;
downLimit = 1370;
roomName = "Temple Entrance";
roomNo = 27;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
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
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
