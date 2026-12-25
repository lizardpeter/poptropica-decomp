function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   hitsInterface._visible = false;
   setLoopingScene();
   setEndCap();
}
function init2()
{
   if(!char.avatar.checkEvent("woodland_completedCanopy"))
   {
      startIntro();
   }
}
function startIntro()
{
   char._x = 50;
   char._y = baseGround;
   _root.camera._x = 0;
   panChar = panClip;
   char._xscale = -char.charScale;
   _root.manualSay(char, "Nothing should be able\nto reach me up here.");
   onEnterFrame = sceneEnterFrame;
}
function sceneEnterFrame()
{
   panClip._x = char._x + 200;
   panClip._y = char._y + 25;
   if(addingDryads)
   {
      addWait++;
      if(addWait > 2)
      {
         addWait = 0;
         addDryad(dryadX, dryadY);
      }
      addingDryadsWait--;
      if(addingDryadsWait < 0)
      {
         addingDryads = false;
      }
   }
   if(char._x > nextStateX)
   {
      nextStateX += 1200;
      if(-_root.camera._x < rightLimit - 1700)
      {
         chooseDryadConfiguration();
      }
   }
   if(hitWait > 0)
   {
      hitWait--;
      if(char.mouseFollow)
      {
         hitRecovered = true;
      }
      if(!hitRecovered && char.charState == "stand")
      {
         char.action("dizzy");
      }
   }
   hitsInterface._x = -_root.camera._x;
   hitsInterface._y = -_root.camera._y;
   if(!completedEvent && char._x > rightLimit - 500)
   {
      completedEvent = true;
      char.avatar.completeEvent("woodland_completedCanopy");
   }
}
function setEndCap()
{
   _root.convertToBitmap(endCap, false);
   endCap._x += baseLoopWidth * (numLoops - 1);
   endCapPlatform._x += baseLoopWidth * (numLoops - 1);
   rightExit._x += baseLoopWidth * (numLoops - 1);
}
function setLoopingScene()
{
   setLoopingClip(bg, bgVector, baseLoopWidth, downLimit);
   setLoopingClip(bd, bdVector, baseLoopWidth, downLimit);
   setLoopingClip(fg, fgVector, baseLoopWidth, downLimit);
}
function setLoopingClip(clip, vectorArt, loopWidth, loopHeight)
{
   clip.loopWidth = loopWidth;
   clip.loopHeight = loopHeight;
   clip.createEmptyMovieClip("loop1", 1);
   clip.createEmptyMovieClip("loop2", 2);
   clip.createEmptyMovieClip("loop3", 3);
   clip.loop1._x = -clip.loopWidth;
   clip.loop3._x = clip.loopWidth;
   clip.bm = new flash.display.BitmapData(clip.loopWidth, clip.loopHeight, true, 16777215);
   clip.bm.draw(vectorArt);
   vectorArt._visible = false;
   clip.loop1.attachBitmap(clip.bm, 1);
   clip.loop2.attachBitmap(clip.bm, 1);
   clip.loop3.attachBitmap(clip.bm, 1);
   clip.onEnterFrame = loopClip;
}
function loopClip()
{
   for(i = 1; i <= 3; i++)
   {
      loop = this["loop" + i];
      if(loop._x + _root.camera._x + this._x < -this.loopWidth * 2)
      {
         loop._x += this.loopWidth * 3;
      }
      else if(loop._x + _root.camera._x + this._x > this.loopWidth)
      {
         loop._x += -this.loopWidth * 3;
      }
      if(this == fg)
      {
         if(loop._x + this._x >= rightLimit - this.loopWidth)
         {
            loop._visible = false;
         }
         else
         {
            loop._visible = true;
         }
      }
   }
}
function setDryadsMask()
{
   dryads.setMask(dryadsMask);
   dryadsMask.onEnterFrame = function()
   {
      this._x = -_root.camera._x;
   };
}
function addDryad(px, py) /*: 4 3 2 */
{
   dryad = dryads.attachMovie("Dryad", "dryad" + dryads.getNextHighestDepth(), dryads.getNextHighestDepth());
   _root.convertToBitmap(dryad.vectorArt, true);
   dryad.dryadGlow._alpha = 0;
   dryad.bx = dryad._x = px + Math.random() * 2;
   dryad.by = dryad._y = py + Math.random() * 2;
   dryad.ax = 0;
   dryad.ay = 0;
   dryad.vx = vx;
   dryad.vy = -Math.random() * 5;
   dryad.vr = vr;
   dryad.t = tStart;
   dryad.gy = gy;
   dryad.radius = radius;
   dryad.radiusTarget = radius;
   dryad.tWait = tWait;
   if(dryad._y < dryadGround - 50)
   {
      dryad.surfacing = true;
   }
   else
   {
      dryad.surfacing = false;
   }
   dryad._x = dryad.bx + dryad.radius * Math.cos(dryad.t);
   dryad.onEnterFrame = moveDryad;
}
function moveDryad()
{
   this.t += this.vr;
   this.radius += (this.radiusTarget - this.radius) / 10;
   this.vx += this.ax;
   this.vy = (this.gy - this.by) / 4;
   if(this.vy > 10)
   {
      this.vy = 10;
   }
   else if(this.vy < -10)
   {
      this.vy = -10;
   }
   this.bx += this.vx;
   this.by += this.vy;
   this._x = this.bx + this.radius * Math.cos(this.t);
   this._y = this.by + this.radius * Math.sin(this.t) + 4 * Math.sin(this.t * 8);
   this._rotation = this.vx;
   if(Math.abs(this.t) > Math.abs(this.tWait) && this.ax == 0)
   {
      this.ax = -1;
      this.radiusTarget = 0;
      this.dryadGlow.onEnterFrame = doGlow;
   }
   if(this._x < -_root.camera._x - 500)
   {
      this.removeMovieClip();
   }
   if(hitWait <= 0 && !char.hurting && this.hit.hitTest(char.hit))
   {
      hitWait = 70;
      hitRecovered = false;
      char.mouseFollow = false;
      char.hitChar(-5, -10, -10, "sting");
      hits++;
      hitsInterface._visible = true;
      hitsInterface["hit" + hits].nextFrame();
      if(hits >= 3)
      {
         doLose();
      }
   }
   if(!this.surfacing && this._y < dryadGround)
   {
      this.surfacing = true;
      for(i = 1; i <= 3; i++)
      {
         addLeafSplash(this._x, this._y);
      }
   }
   else if(this._y > dryadGround)
   {
      this.surfacing = false;
   }
}
function doGlow()
{
   this._alpha += 10;
   if(this._alpha >= 100)
   {
      delete this.onEnterFrame;
   }
}
function chooseDryadConfiguration()
{
   addingDryads = true;
   char.mouseFollow = false;
   if(char.jumping)
   {
      char.airControl = false;
      airSlowDown.wait = 0;
      airSlowDown.onEnterFrame = function()
      {
         char.speed *= 0.85;
         this.wait++;
         if(this.wait > 30)
         {
            delete this.onEnterFrame;
         }
      };
   }
   dryadState++;
   if(dryadState > 4)
   {
      dryadState = 1;
   }
   this["doState" + dryadState]();
}
function doState1()
{
   dryadX = -_root.camera._x + 650;
   dryadY = dryadGround;
   addingDryadsWait = 15;
   tStart = -3.141592653589793;
   tWait = 4.71238898038469;
   radius = 70;
   vr = 0.15;
   vx = 0;
   gy = dryadGround - 30;
}
function doState2()
{
   dryadX = -_root.camera._x + 650;
   dryadY = -_root.camera._y - 20;
   addingDryadsWait = 55;
   tStart = 3.141592653589793;
   tWait = -4.71238898038469;
   radius = 150;
   vr = -0.13;
   vx = 0;
   gy = dryadGround - 90;
}
function doState3()
{
   dryadX = -_root.camera._x + 650;
   dryadY = dryadGround;
   addingDryadsWait = 65;
   tStart = 0;
   tWait = -99999;
   radius = 250;
   vr = -0.07;
   vx = 0;
   gy = dryadGround;
}
function doState4()
{
   dryadX = -_root.camera._x + 700;
   dryadY = dryadGround;
   addingDryadsWait = 35;
   tStart = -3.141592653589793;
   tWait = 99999;
   radius = 170;
   vr = 0.1;
   vx = -1;
   gy = dryadGround - 140;
}
function addLeafSplash(px, py) /*: 3 2 1 */
{
   leaf = dryads.attachMovie("Leaf", dryads.getNextHighestDepth(), dryads.getNextHighestDepth());
   leaf._x = px + Math.random() * 8 - 4;
   leaf._y = py + Math.random() * 4 - 2;
   leaf.vx = Math.random() * 6 - 3;
   leaf.vy = -Math.random() * 4 - 8;
   leaf._rotation = Math.random() * 360;
   leaf._xscale = leaf._yscale = Math.random() * 50 + 50;
   leaf.onEnterFrame = moveLeaf;
}
function moveLeaf()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 5;
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
function doLose()
{
   _root.takeClick._visible = true;
   char.swapDepths(fg);
   char.baseGround = char.ground = 1000;
   loseWait = 0;
   createEmptyMovieClip("loseWaitClip", getNextHighestDepth());
   loseWaitClip.onEnterFrame = function()
   {
      loseWait++;
      if(loseWait > 60)
      {
         delete this.onEnterFrame;
         _root.popup("Woodland/loseScreen.swf");
      }
   };
}
function doRetry()
{
   char.loadScene("ForestCanopy", 50, baseGround, "Woodland");
}
function doQuit()
{
   char.loadScene("Vines2", 320, 0, "Woodland");
}
gameWidth = 640;
baseLoopWidth = 1922;
numLoops = 6;
damp = 0.95;
addingDryads = false;
addingDryadsWait = 0;
addWait = 0;
nextStateX = 600;
dryadState = 0;
hits = 0;
hitWait = 0;
hitRecovered = false;
createEmptyMovieClip("airSlowDown", getNextHighestDepth());
baseGround = dryadGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = baseLoopWidth * numLoops;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Forest Canopy";
roomNo = 632;
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
_root.loadSceneChars(0);
loseText = "Those dryads are more dangerous than they look! Want to try again?";
