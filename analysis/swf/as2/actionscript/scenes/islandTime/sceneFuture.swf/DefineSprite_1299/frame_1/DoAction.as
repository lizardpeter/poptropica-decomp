function init()
{
   charName = char.avatar.loadName();
   char1.interaction = "phrase";
   char1.talkyText = "Hello " + charName + ".\nYou\'re looking youthful today!\nHeading back up to your sky home?";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"random");
   char1.avatar.nextFrame();
   char2.createNPC(100,100,0,0,"random");
   char2.avatar.nextFrame();
   char3.createNPC(0,0,0,0,"random");
   char3.avatar.nextFrame();
   char4.createNPC(100,100,0,0,"random");
   char4.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 3623;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3911;
upLimit = 0;
downLimit = 3623;
roomName = "The Future";
roomNo = 50;
hasItems = false;
hbSpeed = 0;
hbAccel = 0;
hbHit.onEnterFrame = function()
{
   if(char.currentHit == this)
   {
      if(this._y > 500)
      {
         hbAccel = -1;
      }
      else
      {
         hbAccel = 0;
         hbSpeed *= 0.8;
      }
   }
   else if(this._y < 1920)
   {
      hbAccel = 1;
   }
   else
   {
      hbAccel = 0;
      hbSpeed *= 0.8;
   }
   if(Math.abs(hbSpeed + hbAccel) < 10)
   {
      hbSpeed += hbAccel;
   }
   this._y = hbClip._y += hbSpeed;
};
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf",char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf",char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf",char3);
Chars.push(char3);
var loader4 = new MovieClipLoader();
loader4.loadClip("char.swf",char4);
Chars.push(char4);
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
