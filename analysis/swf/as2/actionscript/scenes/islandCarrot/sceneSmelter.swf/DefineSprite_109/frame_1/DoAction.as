function init()
{
   char.avatar.hideObtainedItems();
}
function init2()
{
   char._y = 0;
   char.ground = baseGround;
}
function shakeScene()
{
   shake = 8;
   doShake = true;
   this.onEnterFrame = function()
   {
      if(shake <= 0)
      {
         delete this.onEnterFrame;
         return undefined;
      }
      if(doShake)
      {
         this._y = shake;
         doShake = false;
         shake--;
      }
      else
      {
         this._y = 0;
         doShake = true;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 862;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1954;
upLimit = 0;
downLimit = 862;
roomName = "Factory Smelter Room";
roomNo = 79;
hasItems = false;
maxSpeed = -6;
targetSpeed = maxSpeed;
conveyer.speed = targetSpeed;
conveyer.onEnterFrame = function()
{
   delSpeed = targetSpeed - this.speed;
   this.speed += delSpeed / 4;
   if(Math.abs(delSpeed) < 0.1)
   {
      this.speed = targetSpeed;
   }
};
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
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
