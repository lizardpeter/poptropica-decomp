function init()
{
   char.avatar.hideObtainedItems();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
baseGround = 3600;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2800;
upLimit = 0;
downLimit = 3345;
roomName = "Everest Base";
roomNo = 45;
hasItems = false;
cold = true;
_root.makeBackground();
_root.makeBackdrop();
snowDepth = 5000;
snowWait = 0;
createEmptyMovieClip("snowFall",this.getNextHighestDepth());
snowFall.onEnterFrame = function()
{
   snowWait++;
   if(snowWait > 3)
   {
      snowWait = 0;
      snowDepth++;
      snow = this.attachMovie("Snow","snow" + snowDepth,snowDepth);
      snow._x = - _root.camera._x - 200 + Math.random() * (stageWidth + 400);
      snow._y = - _root.camera._y;
      snow.velX = Math.random() * 4 - 2;
      snow.velY = Math.random() * 2 + 4;
      snow._xscale = snow._yscale = Math.random() * 40 + 40;
      snow._rotation = Math.random() * 360;
      snow.onEnterFrame = function()
      {
         this._x += this.velX;
         this._y += this.velY;
         if(this._y > - _root.camera._y + stageHeight)
         {
            this.removeMovieClip();
         }
      };
   }
};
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
