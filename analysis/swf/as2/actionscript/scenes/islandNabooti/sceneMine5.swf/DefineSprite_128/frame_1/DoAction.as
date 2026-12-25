function init()
{
   if(!char.avatar.checkEvent("finishedMine"))
   {
      char.avatar.completeEvent("finishedMine");
   }
   if(!char.avatar.checkItem(73) && !char.avatar.checkItem(1007))
   {
      diamonds.onRollOver = _root.useArrow;
      diamonds.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      diamonds.targetFunction = function()
      {
         _root.popup("nabootidiamonds.swf",false);
      };
   }
}
function takeDiamond()
{
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
   diamonds._visible = false;
   char.avatar.getItem(73);
   _root.pickedItem = 73;
   _root.popup("getcard.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"specific",0,null,16769649,15383296,"squint",10,1,1,"agentGirl","agent1",1,1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1800;
upLimit = 0;
downLimit = 1000;
roomName = "Diamond Mine 5";
roomNo = 116;
hasItems = false;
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
