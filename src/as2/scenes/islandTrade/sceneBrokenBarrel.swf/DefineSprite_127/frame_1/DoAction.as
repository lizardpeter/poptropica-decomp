function init()
{
   _root.checkNPCFriend(char1);
   setGlass();
}
function setGlass()
{
   glass.rootBeer._yscale = 0;
   drops.onRollOver = _root.useArrow;
   drops.onRelease = function()
   {
      drops.onEnterFrame = makeDrops;
   };
   glass.onEnterFrame = function()
   {
      if(this.rootBeer._yscale > 0)
      {
         this.rootBeer._yscale -= 0.5;
      }
   };
}
function makeDrops()
{
   d = this.attachMovie("Drop", "d" + this.getNextHighestDepth(), this.getNextHighestDepth());
   d._x = Math.random() * 4 - 2;
   d._y = Math.random() * 4;
   d._xscale = d._yscale = Math.random() * 50 + 200;
   d._rotation = Math.random() * 360;
   d.vy = 0;
   d.onEnterFrame = moveDrop;
   if(glass.rootBeer._yscale > 95)
   {
      delete this.onEnterFrame;
   }
}
function moveDrop()
{
   this.vy += 1;
   this._y += this.vy;
   if(this._y > 78)
   {
      glass.rootBeer._yscale += 2;
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
baseGround = 800;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Broken Barrel";
roomNo = 300;
hasItems = false;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
mmoRoomName = "Broken Barrel";
startX = 552;
startY = 800;
_root.makeBackground();
_root.loadSceneChars(1);
