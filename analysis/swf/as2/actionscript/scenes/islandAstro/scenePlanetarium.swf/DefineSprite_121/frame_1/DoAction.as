function init()
{
   if(char.avatar.checkItem(1009))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Thank you for\nrestoring our power!";
      bgVector._visible = true;
      bgVector.nextFrame();
      _root.makeBackground();
   }
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,100,0,0,"specific",1,null,14851698,4338204,"squint",2,1,1,"astroMonk","astroMonk","astroMonk",1,1,1,"astroMonk");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 924;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1382;
upLimit = 0;
downLimit = 982;
roomName = "Planetarium";
roomNo = 187;
hasItems = false;
btnTelescope.onRollOver = _root.useArrow;
btnTelescope.onRelease = function()
{
   char.clickClipTarget(this);
};
btnTelescope.targetFunction = function()
{
   char._xscale = char.charScale;
   _root.popup("astro_telescope.swf",true);
};
_root.makeBackground();
var Chars = new Array();
numChars = 1;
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
