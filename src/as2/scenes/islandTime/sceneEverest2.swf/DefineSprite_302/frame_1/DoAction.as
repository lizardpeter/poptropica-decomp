function init()
{
   if(char.avatar.checkItem(30))
   {
      char1.q3 = "<FONT COLOR='#015201'>I found your goggles!</FONT>";
      char1.a3 = "Thank you! Now we\ncan continue climbing.";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char.avatar.deleteItem(30);
            char.avatar.completeEvent("returnedGoggles");
            _root.pickedItem = 30;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               char1.avatar.facialFrame = "hillary";
               char1.avatar.setParts();
               _root.navBar.btnTime.gotoAndPlay("start");
               char1.Static = char2.Static = true;
               char1.checkHits = char2.checkHits = true;
               char1.isChar = char2.isChar = true;
               char1.clickClipTarget(doorTarget);
               char2.clickClipTarget(doorTarget);
               delete char1.onRollOver;
               delete char1.onPress;
               delete char2.onRollOver;
               delete char2.onPress;
               _root.takeClick._visible = false;
               char1.sayFunction = null;
            };
            char1.sayFunction = null;
         };
         char1.chatFunction3 = null;
      };
   }
   else if(char.avatar.checkEvent("returnedGoggles"))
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
   char1.createNPC(0, 0, 0, 0, "specific", 1, norm, 16769649, 11184810, "open", 14, "hillary", 1, 31, "hillary", "hillary", "hillary", "icepick");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, norm, 12747604, 11184810, "squint", 14, "sherpa", "sherpa", 31, "sherpa", "sherpa", "sherpa", 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
baseGround = 1500;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2544;
upLimit = 0;
downLimit = 1226;
roomName = "Everest Camp";
roomNo = 46;
hasItems = false;
cold = true;
_root.makeBackground();
_root.makeBackdrop();
snowDepth = 5000;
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
