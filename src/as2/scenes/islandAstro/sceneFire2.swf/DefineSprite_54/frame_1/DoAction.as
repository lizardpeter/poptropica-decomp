function init()
{
   if(char.avatar.checkEvent("beatFireBoss"))
   {
      caveExit.onRelease = function()
      {
         _root.manualSay(char, "I've already defeated the\nBeast. I'd better head\nback to the ship now.");
      };
      loader1.unloadClip(char1);
   }
   if(!char.avatar.checkItem(129))
   {
      caveExit._visible = false;
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "The beast is too strong for me.\nPlease, take my arrow\nand slay the beast!");
            char1.sayFunction = function()
            {
               char.avatar.getItem(129);
               _root.pickedItem = 129;
               _root.popup("getcard.swf");
               char1.sayFunction = null;
               caveExit._visible = true;
            };
         };
      };
   }
}
function init2()
{
   onEnterFrame = function()
   {
      wait++;
      if(wait > maxWait)
      {
         wait = 0;
         if(blowing)
         {
            blowing = false;
            maxWait = 90;
         }
         else
         {
            blowing = true;
            maxWait = 150;
         }
      }
      if(blowing && char.currentSpecialHit != null)
      {
         _root.takeClick._visible = true;
      }
      else
      {
         char.currentSpecialHit = null;
         _root.takeClick._visible = false;
      }
   };
}
function addSpark(xPos, yPos, velX, velY, clip) /*: 4 3 2 0 0 0 */
{
   sparkDepth++;
   if(sparkDepth > 10000)
   {
      sparkDepth = 5000;
   }
   spark = createEmptyMovieClip("spark" + sparkDepth, sparkDepth);
   spark.attachBitmap(bitmapPixel, 1);
   spark._x = xPos;
   spark._y = yPos;
   spark._alpha = 0;
   spark.velX = velX;
   spark.velY = velY;
   spark.onEnterFrame = function()
   {
      this._x += this.velX;
      this._y += this.velY;
      if(blowing && !this.fading)
      {
         if(this._alpha < 100)
         {
            this._alpha += 20;
         }
      }
      else if(this._alpha > 0)
      {
         this._alpha -= 20;
      }
      else
      {
         this.removeMovieClip();
      }
      if(this._x < clip._x - clip._width / 2 || this._x > clip._x + clip._width / 2)
      {
         this.fading = true;
      }
      if(this._y < clip._y - clip._height / 2 || this._y > clip._y + clip._height / 2)
      {
         this.fading = true;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "squint", 1, 1, "redKnight", "bald", "redKnight", "redKnight", "redKnight", 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1784;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3300;
upLimit = 0;
downLimit = 1916;
roomName = "Fire Planet 2";
roomNo = 175;
hasItems = false;
blowing = false;
wait = 0;
maxWait = 90;
var bitmapPixel = new flash.display.BitmapData(4, 4, false, 4294963994.0);
sparkDepth = 5000;
_root.makeBackground();
var Chars = new Array();
numChars = 1;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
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
