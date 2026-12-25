function init()
{
   setDoor();
   setBat();
}
function init2()
{
   onEnterFrame = checkFall;
}
function checkFall()
{
   if(char._y == baseGround)
   {
      delete char.onEnterFrame;
      wait = 0;
      onEnterFrame = fall;
   }
}
function fall()
{
   if(!pausedGame)
   {
      wait++;
   }
   if(wait > 200)
   {
      delete onEnterFrame;
      char.loadScene("HadesPit2", 494, -200);
   }
   dot = attachMovie("Dot", "dot" + getNextHighestDepth(), getNextHighestDepth());
   dot._x = char._x + Math.random() * 600 - 300;
   dot._y = downLimit + 50;
   dot._xscale = Math.random() * 100 + 50;
   dot._yscale = Math.random() * 100 + 50;
   dot._rotation = Math.random() * 360;
   dot.onEnterFrame = moveDot;
}
function moveDot()
{
   this._y -= 30;
   if(this._y < downLimit - 500)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function setDoor()
{
   doorHit.onRollOver = _root.useArrow;
   doorHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   doorHit.targetFunction = function()
   {
      _root.manualSay(char, "No door handle...\nIt must open from\nthe other side.");
   };
}
function setBat()
{
   bat.t = 0;
   bat.vx = 0;
   bat.vy = 0;
   bat.bx = bat._x;
   bat.speed = 0.3;
   bat.onEnterFrame = moveBat;
   bat.onRollOver = _root.useArrow;
   bat.onPress = function()
   {
      _root.manualSay(char, "It seems harmless enough.");
   };
}
function moveBat()
{
   this.dx = char._x - this._x;
   this.dy = char._y - 100 - this._y;
   if(this.dx < -200)
   {
      this.dx = -200;
   }
   else if(this.dx > 200)
   {
      this.dx = 200;
   }
   if(this.dy < -200)
   {
      this.dy = -200;
   }
   else if(this.dy > 200)
   {
      this.dy = 200;
   }
   this.vx += this.dx / 100;
   this.vy += this.dy / 100;
   this.vx *= 0.8;
   this.vy *= 0.8;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation = this.vx * 2;
   this.t += this.speed;
   this.wing1._rotation = 30 * Math.sin(this.t);
   this.wing2._rotation = -this.wing1._rotation;
   if(Math.cos(this.t) > 0)
   {
      this.speed = 0.5;
      this.vy += -3.5;
   }
   else
   {
      this.speed = 0.3;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 3930;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hades Pit 1";
roomNo = 277;
hasItems = false;
_root.makeBackground();
_root.loadSceneChars(0);
