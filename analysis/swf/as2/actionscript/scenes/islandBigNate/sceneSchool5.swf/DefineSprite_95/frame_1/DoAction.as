function init()
{
   if(char.avatar.checkItem(101) || char.avatar.checkEvent("rangSchoolBell"))
   {
      item101._visible = false;
      item101.id = null;
      delete item101.onEnterFrame;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   artur.createNPC(0,0,0,0);
   artur.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 587;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1437;
upLimit = 0;
downLimit = 705;
roomName = "School Secret Chamber";
roomNo = 152;
hasItems = false;
item101.startY = item101._y;
item101._y = -200;
artur._visible = false;
darkness.swapDepths(30000);
lightSwitch.onRollOver = _root.useArrow;
lightSwitch.onRelease = function()
{
   char.clickClipTarget(this);
};
lightSwitch.targetFunction = function()
{
   if(lightSwitch._currentframe == 1)
   {
      darkness._visible = false;
      item101._y = item101.startY;
      artur._visible = true;
      lightSwitch.nextFrame();
   }
   else
   {
      darkness._visible = true;
      item101._y = -200;
      artur._visible = false;
      lightSwitch.prevFrame();
   }
};
_root.makeBackground();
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
