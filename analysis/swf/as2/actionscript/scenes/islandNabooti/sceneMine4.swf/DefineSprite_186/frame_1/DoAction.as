function init()
{
   onEnterFrame = function()
   {
      if(cart._x > 1260)
      {
         delete onEnterFrame;
         _root.takeClick._visible = true;
         char.mouseFollow = false;
         char.clickClipTarget(mp);
      }
   };
   mp.targetFunction = function()
   {
      onEnterFrame = function()
      {
         cart.speed += 4;
         if(cart._x > exitClip._x)
         {
            delete onEnterFrame;
            char.exitRoom(exitClip);
         }
      };
   };
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"specific",0,null,16769649,15383296,"squint",10,1,1,"agentGirl","agent1",1,1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1600;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1766;
upLimit = 0;
downLimit = 1504;
roomName = "Diamond Mine 4";
roomNo = 115;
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
