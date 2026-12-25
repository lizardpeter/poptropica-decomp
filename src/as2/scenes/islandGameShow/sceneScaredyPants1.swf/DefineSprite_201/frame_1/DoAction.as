function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   cookie = char.avatar.FunBrain_so.data;
   cookie.ScaredyPantsRoundScores = [0, 10000, 5000];
   setOverlay();
   gameInterface._visible = false;
   setEnemies();
   setGlowStick();
   startPad._visible = false;
}
function init2()
{
   _root.takeClick._visible = true;
   savedPanMax = _root.panMax;
   _root.panMax = 30;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 210)
      {
         _root.takeClick._visible = false;
         delete this.onEnterFrame;
         setStartPad();
         setGameInterface();
         _root.panMax = savedPanMax;
      }
      else if(wait == 120)
      {
         panChar = char;
      }
      else if(wait == 30)
      {
         panChar = glowStick;
      }
   };
}
function setGlowStick()
{
   _root.convertToBitmap(glowStick, false);
   glowStick.t = 0;
   glowStick.by = glowStick._y;
   glowStick.onEnterFrame = function()
   {
      this.t += 0.1;
      this._y = this.by + 4 * Math.sin(this.t);
      if(char.avatar.hit.hitTest(this))
      {
         delete this.onEnterFrame;
         this._visible = false;
         getGlowStick();
      }
   };
}
function getGlowStick()
{
   char.avatar.itemFrame = "glowStick";
   char.avatar.setParts();
   startPad.nextFrame();
   returnTarget.onEnterFrame = function()
   {
      if(char._x < this._x && char._y < this._y)
      {
         delete this.onEnterFrame;
         winGame();
      }
   };
}
function winGame()
{
   gameOver = true;
   char.clickClipTarget(startPlatform);
   if(timeLeft >= 30)
   {
      cookie.ScaredyPantsRoundScores = [10000, 5000, 0];
   }
   else if(timeLeft > 10)
   {
      cookie.ScaredyPantsRoundScores = [5000, 10000, 0];
   }
   endGame();
}
function loseGame()
{
   char.mouseFollow = false;
   char.airControl = false;
   delete returnTarget.onEnterFrame;
   gameOver = true;
   gameInterface.nextFrame();
   endGame();
}
function endGame()
{
   _root.takeClick._visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete this.onEnterFrame;
         char.loadScene("ScaredyPantsIntro", 100, 100);
      }
   };
}
function setStartPad()
{
   startPad._visible = true;
   startPad.t = 0;
   startPad.onEnterFrame = function()
   {
      this.t += 0.5;
      this._alpha = 50 + 50 * Math.sin(this.t);
   };
}
function setGameInterface()
{
   gameInterface._visible = true;
   wait = 0;
   gameInterface.onEnterFrame = function()
   {
      this._x = -_root.camera._x;
      this._y = -_root.camera._y;
      if(!gameOver)
      {
         wait++;
         if(wait > 45)
         {
            wait = 0;
            timeLeft -= 1;
            this.fldTime.text = timeLeft;
            if(timeLeft <= 0)
            {
               loseGame();
            }
         }
      }
   };
}
function setOverlay()
{
   char._xscale = -char.charScale;
   char.avatar.hand1._x = -65;
   char.avatar.hand1._y = 0;
   char.avatar.itemFrame = "mtEdisonBulbReward";
   char.avatar.setParts();
   overlay.onEnterFrame = function()
   {
      this._x = -_root.camera._x + 320;
      this._y = -_root.camera._y + 240;
      if(Math.random() * 30 < 1)
      {
         makeBubbles(char._x, char._y - 70, 3);
      }
   };
}
function makeBubbles(px, py, num) /*: 4 3 2 1 */
{
   for(i = 1; i <= num; i++)
   {
      b = attachMovie("Bubble", "b" + getNextHighestDepth(), getNextHighestDepth());
      b._x = px + Math.random() * 40 - 20;
      b._y = py + Math.random() * 40 - 20;
      b.vy = 0;
      b.targetScale = Math.random() * 50 + 75;
      b._xscale = b._yscale = 0;
      b.onEnterFrame = moveBubble;
   }
}
function moveBubble()
{
   this.vy -= 0.5;
   this._y += this.vy;
   if(this._xscale < this.targetScale)
   {
      this._xscale = this._yscale += 10;
   }
   this._alpha -= 4;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function setEnemies()
{
   squid1.range = 150;
   squid2.range = 140;
   squid3.range = 130;
   squid2._xscale *= -1;
   fish1.range = 250;
   fish2.range = 250;
   fish3.range = 250;
   for(i = 1; i <= 3; i++)
   {
      squid = this["squid" + i];
      squid.t = i;
      squid.by = squid._y;
      squid.onEnterFrame = moveSquid;
      squid.id = "hit";
      squid.funcName = "enemyHit";
      squid.hitSpin = -4;
      squid.hitVSpeed = -5;
      squid.hitSpeed = 20;
      squid.comicSound = "shock";
      fish = this["fish" + i];
      fish.t = i - 1;
      fish.bx = fish._x;
      fish.onEnterFrame = moveFish;
      fish.id = "hit";
      fish.funcName = "enemyHit";
      fish.hitSpin = -4;
      fish.hitVSpeed = -20;
      fish.hitSpeed = 20;
      fish.comicSound = "shock";
   }
}
function moveSquid()
{
   this.t += 0.04;
   this._y = this.by + this.range * Math.sin(this.t);
   this._rotation = 5 * Math.sin(this.t * 4);
   if(char.avatar.hitTest(this.hit))
   {
      if(!this.hitting)
      {
         this.hitting = true;
         this.gotoAndStop("hit");
      }
   }
   else if(this.hitting)
   {
      this.hitting = false;
      this.gotoAndStop(1);
   }
}
function moveFish()
{
   this.t += 0.04;
   this._x = this.bx + this.range * Math.sin(this.t);
   this._rotation = 5 * Math.sin(this.t * 4);
   if(Math.cos(this.t) < 0)
   {
      this._xscale = 100;
   }
   else
   {
      this._xscale = -100;
   }
   if(char.avatar.hitTest(this.hit))
   {
      if(!this.hitting)
      {
         this.hitting = true;
         this.gotoAndPlay("attack");
      }
   }
   else if(this.hitting)
   {
      this.hitting = false;
      this.gotoAndPlay(1);
   }
}
baseGround = 1522;
gravity = 1;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Scaredy Pants 1";
roomNo = 522;
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
diving = true;
oxygen = 100;
wait = 0;
timeLeft = 60;
_root.navBar._visible = false;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(0);
