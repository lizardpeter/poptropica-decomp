function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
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
   cookie.ScaredyPantsRoundScores = [0,18000,9000];
   if(cookie.ScaredyPantsTriesLeft == undefined || cookie.ScaredyPantsTriesLeft <= 0)
   {
      cookie.ScaredyPantsTriesLeft = 5;
   }
   setUnicycle();
   setWarningBar();
   setGameInterface();
}
function init2()
{
   warningBar.countDownText.onEnterFrame = function()
   {
      countDownWait++;
      if(countDownWait > 30)
      {
         countDownWait = 0;
         countDown--;
         this.fldCountDown.text = countDown;
         if(countDown == 0)
         {
            delete this.onEnterFrame;
            this._visible = false;
            started = true;
            _root.pointer.gotoAndStop("target");
         }
      }
   };
}
function winGame()
{
   wonGame = true;
   wait = 0;
   goalX = unicycle._x;
   if(cookie.ScaredyPantsTriesLeft >= 3)
   {
      cookie.ScaredyPantsRoundScores = [18000,9000,0];
   }
   else if(cookie.ScaredyPantsTriesLeft >= 1)
   {
      cookie.ScaredyPantsRoundScores = [9000,18000,0];
   }
   cookie.ScaredyPantsTriesLeft = 0;
   _root.takeClick._visible = true;
}
function setGameInterface()
{
   gameInterface.fldTries.text = cookie.ScaredyPantsTriesLeft;
   gameInterface.onEnterFrame = function()
   {
      this._x = - _root.camera._x;
   };
}
function setUnicycle()
{
   delete char.onEnterFrame;
   char._xscale = - char.charScale;
   char.avatar.gotoAndPlay("stand");
   char.avatar.hand1._x = 80;
   char.avatar.hand2._x = -70;
   bg.createEmptyMovieClip("tightRope",bg.getNextHighestDepth());
   delete bg.onPress;
   bg.onRollOver = function()
   {
      if(started)
      {
         _root.pointer.gotoAndStop("target");
      }
      else
      {
         _root.pointer.gotoAndStop("loading");
      }
   };
   i = 1;
   while(i <= numFans)
   {
      fanHit = this["fanHit" + i];
      fanHit._alpha = 0;
      fanHit.bx = fanHit._x;
      fanHit.by = fanHit._y;
      i++;
   }
   onEnterFrame = moveUnicycle;
}
function moveUnicycle()
{
   if(wonGame)
   {
      goalX += (4622 - goalX) / 20;
      wait++;
      if(wait > 60)
      {
         delete this.onEnterFrame;
         char.loadScene("ScaredyPantsIntro",100,100);
      }
   }
   else if(started)
   {
      goalX = _xmouse;
   }
   hittingFan = false;
   windX = 0;
   i = 1;
   while(i <= numFans)
   {
      fanHit = this["fanHit" + i];
      fanHit._y = char._y;
      fanHit._x = fanHit.bx + (2 * (fanHit._rotation < 0) - 1) * (fanHit._y - fanHit.by);
      fanHit.dx = Math.abs(char._x - fanHit._x);
      if(fanHit.dx < 80)
      {
         windX = (- (80 - fanHit.dx)) / 60;
      }
      i++;
   }
   ax += ((goalX - unicycle._x) / 100 - ax) / 8;
   vx += ax + windX;
   vx *= 0.95;
   unicycle._x += vx;
   unicycle._rotation = ax * 20;
   unicycle.wheel._rotation += vx * 2;
   char._x = unicycle._x + unicycle._rotation;
   char._y = unicycle._y - 66 + Math.abs(unicycle._rotation) / 2;
   char._rotation = vx * 3;
   pole._x = char._x;
   pole._y = char._y - 35;
   pole._rotation = - unicycle._rotation + char._rotation;
   char.avatar.foot1._x = - unicycle._rotation + 50;
   char.avatar.foot2._x = - unicycle._rotation - 20;
   char.avatar.foot1._y = 103 - unicycle._rotation;
   char.avatar.foot2._y = 103 + unicycle._rotation;
   char.avatar.foot1._rotation = - unicycle._rotation;
   char.avatar.foot2._rotation = - unicycle._rotation;
   char.avatar.hand1._y = unicycle._rotation * 1.5;
   char.avatar.hand2._y = (- unicycle._rotation) * 1.5;
   if(unicycle._x > ropeLeft && unicycle._x < ropeRight)
   {
      unicycle._y = ropeY + 100 * Math.sin(3.141592653589793 * (unicycle._x - ropeLeft) / (ropeRight - ropeLeft));
      sagX = unicycle._x;
      sagY = unicycle._y;
      drawTightRope();
   }
   if(!wonGame && unicycle._x > ropeRight && !falling)
   {
      winGame();
   }
   if(Math.abs(vx) > maxVX)
   {
      fallWait++;
      if(fallWait > 2)
      {
         falling = true;
         char.action("falling");
         vy = -8;
         vr = unicycle._rotation / 10;
         onEnterFrame = dropUnicycle;
      }
   }
   else
   {
      fallWait = 0;
   }
}
function dropUnicycle()
{
   vy += gravity;
   unicycle._x += vx;
   unicycle._y += vy;
   unicycle._rotation += vr;
   char._x += vx;
   char._y += vy;
   char._rotation += vr;
   char.avatar.foot1._rotation = char.avatar.foot2._rotation += (-20 - char.avatar.foot1._rotation) / 4;
   char.avatar.foot1._y += (103 - char.avatar.foot1._y) / 4;
   char.avatar.foot2._y += (103 - char.avatar.foot2._y) / 4;
   char.avatar.hand1._y += (- char.avatar.hand1._y) / 4;
   char.avatar.hand2._y += (- char.avatar.hand2._y) / 4;
   pole._x += vx;
   pole._y += vy;
   pole._rotation += - vr;
   sagAY = (ropeY - sagY) / 8;
   sagVY += sagAY;
   sagVY *= 0.92;
   sagY += sagVY;
   drawTightRope();
   if(unicycle._y > downLimit + 1000)
   {
      delete onEnterFrame;
      if(cookie.ScaredyPantsTriesLeft > 1)
      {
         cookie.ScaredyPantsTriesLeft--;
         char.loadScene(_root.desc,490,228);
      }
      else
      {
         cookie.ScaredyPantsTriesLeft = 0;
         char.loadScene("ScaredyPantsIntro",100,100);
      }
   }
}
function drawTightRope()
{
   bg.tightRope.clear();
   bg.tightRope.lineStyle(3,5592405);
   bg.tightRope.moveTo(ropeLeft,ropeY);
   bg.tightRope.lineTo(sagX - 5,sagY);
   bg.tightRope.lineTo(sagX + 5,sagY);
   bg.tightRope.lineTo(ropeRight,ropeY);
}
function setWarningBar()
{
   warningBar.warningBarMask._xscale = 0;
   warningBar.warningBarColors.setMask(warningBar.warningBarMask);
   warningBar.onEnterFrame = function()
   {
      this._x = - _root.camera._x + 320;
      this._y = - _root.camera._y + 460;
      this.warningBarMask._xscale = 100 * (vx / maxVX);
   };
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Scaredy Pants 3";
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
_root.navBar._visible = false;
ropeLeft = 460;
ropeRight = 4402;
ropeY = 300;
sagY = ropeY;
sagX = 0;
sagVY = 0;
goalX = unicycle._x + 20;
ax = 0;
windX = 0;
vx = 0;
maxVX = 15;
vy = 0;
vr = 0;
numFans = 8;
fallWait = 0;
lastCameraX = 0;
lastCameraY = 0;
countDown = 3;
countDownWait = 0;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
