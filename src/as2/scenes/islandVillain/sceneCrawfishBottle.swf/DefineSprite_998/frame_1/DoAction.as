function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   sharedContent.setRocking();
   for(i = 1; i <= 4; i++)
   {
      sharedContent.addRockingObject(this["cannon" + i], "slide", 150);
      if(this["cannon" + i].pirate._visible)
      {
         sharedContent.setPirate(this["cannon" + i].pirate);
      }
   }
   cannon1.rockingAmount = 220;
   cannon2.rockingAmount = 180;
   hatch2._xscale *= -1;
   for(i = 1; i <= 2; i++)
   {
      hit = this["hit" + i];
      hit.onRollOver = _root.useArrow;
      hit.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      hit.targetFunction = checkHatch;
      hit.wall = this["wall" + i];
      hit.wall.id = null;
      hit.cannon = this["cannon" + i];
      hit.dir = i * 2 - 3;
      hit.hatch = this["hatch" + i];
      sharedContent.addRockingObject(hit.hatch, "hatch", 5);
   }
   setCannonFire();
   char.avatar.FunBrain_so.data.shrunkInBottle = true;
}
function init2()
{
   char._xscale = -char.charScale;
   _root.manualSay(char, "Now I just need to find\na way to break this ship\nout of the bottle.");
}
function checkHatch()
{
   if(this.dir * (this.cannon._x - this.wall._x) > 0)
   {
      _root.manualSay(char, "I'll need to wait until the\ncannon is in to trap it.");
   }
   else
   {
      this.hatch.rockingType = null;
      this.hatch._rotation = 0;
      this.cannon.rockingType = null;
      this.wall.id = "hit";
      this._visible = false;
      this.hatch.play();
      char.action("place");
      this.onEnterFrame = function()
      {
         this.cannon._x += (this.wall._x - this.dir * 70 - this.cannon._x) / 4;
      };
   }
}
function setCannonFire()
{
   cannonFire.onRollOver = _root.useArrow;
   cannonFire.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   cannonFire.targetFunction = function()
   {
      fireBall();
   };
}
function fireBall()
{
   ball = bg.attachMovie("Ball", "ball" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
   ball._x = 1306;
   ball._y = 895;
   ball.vx = -20;
   ball.vy = -30;
   panChar = ball;
   _root.takeClick._visible = true;
   ball.onEnterFrame = moveBall;
   makeExplosion(ball._x, ball._y);
}
function moveBall()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._y < 50)
   {
      this._y = 50;
      this.hasHit = true;
      this.vy *= -1;
      makeExplosion(this._x, this._y);
      attachMovie("Crack", "crack", getNextHighestDepth());
      crack._x = this._x;
      crack._y = 25;
      crack._alpha = 50;
      panChar = crack;
   }
   for(i = 1; i <= 3; i++)
   {
      curCannon = this._parent._parent["cannon" + i];
      if(!this.hasHit && this.hitTest(curCannon))
      {
         this.hasHit = true;
         this.vy *= -1;
         makeExplosion(this._x, this._y);
         sharedContent.alertPirate(curCannon.pirate);
      }
   }
}
function makeExplosion(px, py) /*: 3 2 1 */
{
   for(i = 1; i <= 10; i++)
   {
      puff = attachMovie("Puff", "puff" + getNextHighestDepth(), getNextHighestDepth());
      puff._x = px;
      puff._y = py;
      puff._xscale = puf._yscale = Math.random() * 25 + 100;
      puff._rotation = Math.random() * 360;
      puff.vx = Math.random() * 40 - 20;
      puff.vy = Math.random() * 40 - 20;
      puff.onEnterFrame = movePuff;
   }
}
function movePuff()
{
   this.vx *= 0.9;
   this.vy *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += -5;
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
function finishCrack()
{
   char.avatar.FunBrain_so.data.breakingBottle = true;
   char.loadScene("CaptainCrawfish", 2363, 220, _root.island);
}
function doRetry()
{
   char.loadScene(_root.desc, 140, 760, _root.island);
}
function doQuit()
{
   char.loadScene("PrisonLab", 1300, 900, _root.island);
}
baseGround = 1230;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Crawfish Dream 2";
roomNo = 697;
medallionNum = 1030;
tridentNum = 480;
turpentineNum = 481;
emptySprayerNum = 482;
fullSprayerNum = 483;
shrinkingPotionNum = 484;
crystalKeyNum = 485;
walkieTalkieNum = 486;
diamondDrillNum = 487;
stopWatchNum = 488;
astrolabeNum = 489;
modelShipNum = 490;
paintBrushNum = 491;
goldenCarrotNum = 492;
overrideCodesNum = 493;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
