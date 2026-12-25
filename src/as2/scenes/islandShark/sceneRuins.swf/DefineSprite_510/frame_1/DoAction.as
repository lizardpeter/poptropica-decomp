function init()
{
   char.avatar.hideObtainedItems();
   if(char.avatar.checkItem(16))
   {
      char1.talkyText = "Good luck deciphering the code!";
   }
   else
   {
      char1.targetFunction = function()
      {
         init();
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 2, null, 12025416, 4796957, "squint", 14, 1, 1, 43, "explorer", "explorer", "explorer", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1144;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2740;
upLimit = 0;
downLimit = 1186;
cocoCount = 5000;
cocoWait = 0;
roomName = "Ancient Ruins";
roomNo = 26;
hasItems = false;
coconut.onEnterFrame = function()
{
   cocoWait++;
   if(cocoWait > 155 && !pausedGame)
   {
      cocoWait = 0;
      cocoCount++;
      coco = this.duplicateMovieClip("coconut" + cocoCount, cocoCount);
      coco._x = this._x + Math.random() * 100 - 50;
      coco._y = this._y;
      coco.velY = 0;
      coco.velX = 0;
      coco.spin = 0;
      coco._rotation = Math.random() * 360;
      coco.onEnterFrame = function()
      {
         if(!pausedGame)
         {
            if(this.velY < 40)
            {
               this.velY += gravity;
            }
            this._x += this.velX;
            this._y += this.velY;
            this._rotation += this.spin;
            if(this._y >= baseGround - 32)
            {
               this._y = baseGround - 32;
               if(!this.bounced)
               {
                  this.bounced = true;
                  this.velX = 6 * (Math.round(Math.random()) * 2 - 1);
                  this.spin = this.velX;
                  this.velY *= -0.95;
               }
               else if(Math.abs(this.velY) >= 20)
               {
                  this.velY *= -0.9;
               }
               else if(Math.abs(this.velY) >= 15)
               {
                  this.velY *= -0.5;
               }
               else
               {
                  this.id = null;
                  this.velY = 0;
               }
               if(this._x > rightLimit + 32 || this._x < leftLimit - 32)
               {
                  this.removeMovieClip();
               }
            }
         }
      };
   }
};
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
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
