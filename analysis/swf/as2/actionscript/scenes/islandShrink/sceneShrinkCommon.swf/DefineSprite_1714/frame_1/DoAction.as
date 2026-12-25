function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char1);
   setGumballs();
}
function init2()
{
}
function setGumballs()
{
   gumballHit.onRollOver = _root.useArrow;
   gumballHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   gumballHit.targetFunction = function()
   {
      addGumball();
   };
   gumballCrank.onEnterFrame = moveGumballCrank;
}
function addGumball()
{
   ball = bg.attachMovie("Gumball","gumball" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
   ball.gotoAndStop(Math.ceil(Math.random() * ball._totalframes));
   ball._x = 1058;
   ball._y = 748;
   ball.ground = baseGround - 5;
   ball.vx = Math.random() * 10 - 5;
   ball.vy = (- Math.random()) * 10;
   ball.onEnterFrame = moveGumball;
   gumballCrank._rotation = -180;
   char._xscale = - char.charScale;
   useTargetControl = true;
}
function moveGumball()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._x < leftLimit + 30)
   {
      this._x = leftLimit + 30;
      this.vx *= -1;
   }
   else if(this._x > rightLimit - 30)
   {
      this._x = rightLimit - 30;
      this.vx *= -1;
   }
   if(this._y > this.ground)
   {
      this._y = this.ground;
      this.vy *= -0.9;
      this.vx *= 0.96;
   }
   if(Math.abs(this.vx) < 0.3 && Math.abs(this.vy) < 1 && this._y == this.ground)
   {
      delete this.onEnterFrame;
      this.cacheAsBitmap = true;
   }
}
function moveGumballCrank()
{
   if(this._rotation < 0)
   {
      this._rotation += 10;
   }
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Shrink Ray Common";
roomNo = 467;
useTargetControl = true;
common = true;
red5 = true;
chatRoom = true;
mmoRoomName = "Shrink Ray Common";
startX = char._x;
startY = char._y;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
