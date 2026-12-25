function init()
{
}
function turnOn()
{
   pausePlatforms = false;
   darkness._visible = false;
   light._visible = false;
   axel.onEnterFrame = function()
   {
      this._rotation = spokes._rotation = axel2._rotation = axel3._rotation += 2;
   };
   i = 1;
   while(i <= 20)
   {
      addSpark(763,740);
      i++;
   }
   crane.onEnterFrame = craneSparks;
}
function turnOff()
{
   pausePlatforms = true;
   darkness._visible = true;
   light._visible = true;
   delete axel.onEnterFrame;
   delete crane.onEnterFrame;
}
function craneSparks()
{
   this.wait++;
   if(this.wait > 62)
   {
      this.wait = 0;
      i = 1;
      while(i <= 20)
      {
         addSpark(this._x,246);
         i++;
      }
   }
}
function addSpark(xPos, yPos)
{
   sparkDepth++;
   spark = createEmptyMovieClip("spark" + sparkDepth,sparkDepth);
   spark.attachBitmap(bitmapPixel,1);
   spark._x = xPos;
   spark._y = yPos;
   spark._alpha = Math.random() * 50 + 50;
   spark.velX = Math.random() * 6 - 3;
   spark.velY = Math.random() * 10 - 5;
   spark.onEnterFrame = function()
   {
      if(this.velY < 15)
      {
         this.velY += gravity;
      }
      this._x += this.velX;
      this._y += this.velY;
      if(this._y > 1618)
      {
         this.removeMovieClip();
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2000;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3631;
upLimit = 0;
downLimit = 1723;
roomName = "Factory Engine Room";
roomNo = 74;
hasItems = false;
var bitmapPixel = new flash.display.BitmapData(2,2,false,4294963994);
sparkDepth = 5000;
crane.wait = 0;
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
