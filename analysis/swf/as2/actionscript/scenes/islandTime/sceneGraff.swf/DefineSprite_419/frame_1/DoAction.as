function init()
{
   char.avatar.hideObtainedItems();
   char1.avatar.gotoAndPlay("think");
   if(char.avatar.checkEvent("returnedDeclaration"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,norm,16769649,13421772,"squint",16,1,"franklin","franklin","franklin","franklin",1,"cane");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1546;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3758;
upLimit = 0;
downLimit = 1590;
roomName = "Graff House Outside";
roomNo = 52;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf",char1);
Chars.push(char1);
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
