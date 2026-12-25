function bitmapBackground()
{
   bgVector._visible = true;
   bdVector._visible = true;
   _root.makeBackground();
   _root.makeBackdrop();
}
function init()
{
   if(char.avatar.checkEvent("DestroyedRabbot"))
   {
      bgVector.nextFrame();
      bitmapBackground();
   }
}
function init2()
{
   if(char.avatar.checkEvent("gotCat") && !char.avatar.checkEvent("returnedCat") && char.avatar.FunBrain_so.data.rightExit[0] != "Factory")
   {
      char1.followPlayer(char);
      char1._x = char._x;
      char1._y = char._y;
      char1.ground = char.ground;
   }
   else
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,12562059,12562059,"squint","cat",1,"cat","cat","bare","bare","cat",1);
   char1.avatar.nextFrame();
   char1._xscale = char1._yscale = char1.charScale = 80;
   char1.interaction = "none";
   _root.nextFrame();
}
baseGround = char._y;
gravity = 1.5;
leftLimit = 0;
rightLimit = 776;
upLimit = 0;
downLimit = 480;
ad = true;
roomName = "Ad Ground Horizontal";
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("creature.swf",char1);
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
