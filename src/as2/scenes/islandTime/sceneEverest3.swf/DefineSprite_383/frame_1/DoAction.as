function init()
{
   char.avatar.hideObtainedItems();
   if(!char.avatar.checkEvent("returnedGoggles"))
   {
      delete char1.onEnterFrame;
      loader1.unloadClip(char1);
      delete char2.onEnterFrame;
      loader2.unloadClip(char2);
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, norm, 16769649, 11184810, "open", 14, "hillary", "hillary", 31, "hillary", "hillary", "hillary", "icepick");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, norm, 12747604, 11184810, "squint", 14, "sherpa", "sherpa", 31, "sherpa", "sherpa", "sherpa", 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
baseGround = 2700;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1698;
upLimit = 0;
downLimit = 2498;
roomName = "Everest Summit";
roomNo = 47;
hasItems = false;
cold = true;
_root.makeBackground();
_root.makeBackdrop();
icicleWait = 0;
icicleCount = 3000;
icicleRef.onEnterFrame = function()
{
   icicleWait++;
   if(icicleWait > 62 && char._y > 1180 && char._y < 2240)
   {
      icicleWait = 0;
      icicleCount++;
      icicle = this.duplicateMovieClip("icicle" + icicleCOunt, icicleCount);
      icicle._x = char._x;
      icicle._y = char._y - 400;
      icicle._xscale = icicle._yscale = Math.random() * 40 + 80;
      icicle.velY = 0;
      icicle.onEnterFrame = function()
      {
         if(this.velY + 1.5 < 30)
         {
            this.velY += 1.5;
         }
         this._y += this.velY;
         if(this._y > char._y + 500)
         {
            this.removeMovieClip();
         }
      };
   }
};
snowDepth = 50000;
snowWait = 0;
createEmptyMovieClip("snowFall", this.getNextHighestDepth());
snowFall.onEnterFrame = function()
{
   snowWait++;
   if(snowWait > 3)
   {
      snowWait = 0;
      snowDepth++;
      snow = this.attachMovie("Snow", "snow" + snowDepth, snowDepth);
      snow._x = -_root.camera._x - 200 + Math.random() * (stageWidth + 400);
      snow._y = -_root.camera._y;
      snow.velX = Math.random() * 4 - 2;
      snow.velY = Math.random() * 2 + 4;
      snow._xscale = snow._yscale = Math.random() * 40 + 40;
      snow._rotation = Math.random() * 360;
      snow.onEnterFrame = function()
      {
         this._x += this.velX;
         this._y += this.velY;
         if(this._y > -_root.camera._y + stageHeight)
         {
            this.removeMovieClip();
         }
      };
   }
};
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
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
