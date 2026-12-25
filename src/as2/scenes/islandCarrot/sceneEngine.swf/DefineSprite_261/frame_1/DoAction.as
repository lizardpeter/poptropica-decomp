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
   for(i = 1; i <= 20; i++)
   {
      addSpark(763, 740);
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
      for(i = 1; i <= 20; i++)
      {
         addSpark(this._x, 246);
      }
   }
}
function addSpark(xPos, yPos) /*: 4 3 2 */
{
   sparkDepth++;
   spark = createEmptyMovieClip("spark" + sparkDepth, sparkDepth);
   spark.attachBitmap(bitmapPixel, 1);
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
var bitmapPixel = new flash.display.BitmapData(2, 2, false, 4294963994.0);
sparkDepth = 5000;
crane.wait = 0;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
