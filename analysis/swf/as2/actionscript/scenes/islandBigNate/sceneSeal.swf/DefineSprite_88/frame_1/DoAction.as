function init()
{
   seal2.t += 1.5;
   seal2._xscale = seal2._yscale = 110;
   seal2._xscale *= -1;
   if(char.avatar.checkItem(98))
   {
      map._visible = false;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1790;
upLimit = 0;
downLimit = 825;
roomName = "Sealsaw Rock";
roomNo = 153;
hasItems = false;
fg.swapDepths(200);
map.onRollOver = _root.useArrow;
map.onRelease = function()
{
   char.clickClipTarget(this);
};
map.targetFunction = function()
{
   if(rock._rotation < -15)
   {
      _root.takeClick._visible = true;
      _root.manualSay(char,"Got it!");
      char.sayFunction = function()
      {
         map._visible = false;
         char.sayFunction = null;
         _root.takeClick._visible = false;
         char.avatar.getItem(98);
         _root.pickedItem = 98;
         _root.popup("getcard.swf");
      };
   }
   else
   {
      _root.manualSay(char,"Whatever that is,\nit\'s stuck under\nthat big rock!");
   }
};
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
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
