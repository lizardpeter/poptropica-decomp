function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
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
   if(char.avatar.checkEvent("woodland_wonGoblins"))
   {
      char.loadScene("GoblinChaseComplete",50,572,_root.island);
   }
   char._x = -50;
   char._y = baseGround;
   _root.camera._x = 0;
   setLoopingScene();
   addObstacles();
   setZipline();
}
function init2()
{
   startIntro();
}
function startIntro()
{
   _root.takeClick._visible = true;
   panChar = introPan;
   char.clickClipTarget(introTarget);
   char.runMaxSpeed = 8;
   introTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
      shakeScene();
      introWait = 0;
      onEnterFrame = function()
      {
         introWait++;
         if(introWait == 90)
         {
            makeCreatures();
         }
         else if(introWait > 115)
         {
            _root.panMax = 20;
            panChar = char;
            char.runMaxSpeed = 12;
            _root.takeClick._visible = false;
            char.avatar.mouthFrame = 35;
            char.action("grief");
            onEnterFrame = sceneEnterFrame;
         }
      };
   };
}
function shakeScene()
{
   i = 1;
   while(i <= 3)
   {
      leaf = bg.attachMovie("Leaf","leaf" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
      leaf._x = i * 80;
      leaf._y = 180 - i * 30;
      leaf.vy = 0;
      leaf.bx = leaf._x;
      leaf.t = Math.random() * 6;
      leaf._xscale = leaf._yscale = Math.random() * 25 + 75;
      leaf.onEnterFrame = moveLeaf;
      i++;
   }
   createEmptyMovieClip("sceneShaker",getNextHighestDepth());
   sceneShaker.t = 0;
   sceneShaker.mag = 4;
   sceneShaker.onEnterFrame = function()
   {
      this.t += 0.7853981633974483;
      scene._y = Math.abs(this.mag * Math.sin(this.t));
      this.mag -= 0.1;
      if(this.mag <= 0)
      {
         delete this.onEnterFrame;
         scene._y = 0;
      }
   };
}
function moveLeaf()
{
   this.vy += gravity;
   this.vy *= 0.65;
   this.t += 0.1;
   this._x = this.bx + 50 * Math.sin(this.t);
   this._y += this.vy;
   this._rotation = -40 * Math.sin(this.t);
   if(this._y > baseGround)
   {
      this.removeMovieClip();
   }
}
function sceneEnterFrame()
{
   if(char.avatar.head.mouth._currentframe == 35)
   {
      char.avatar.head.mouth.play();
   }
   if(char.avatar.head.mouth._currentframe < 35 || char.avatar.head.mouth._currentframe > 60)
   {
      char.avatar.head.mouth.gotoAndPlay(35);
   }
   i = 0;
   while(i < obsHitArray.length)
   {
      curObsHit = obsHitArray[i];
      if(curObsHit._x < - _root.camera._x - 100 || curObsHit._x > - _root.camera._x + gameWidth + 100)
      {
         curObsHit.id = null;
      }
      else
      {
         curObsHit.id = "hit";
      }
      i++;
   }
}
function setZipline()
{
   zipline._x += baseLoopWidth * (numLoops - 1);
   cliffPan._x += baseLoopWidth * (numLoops - 1);
   i = 0;
   while(i <= 5)
   {
      this["ziplineHit" + i]._x += baseLoopWidth * (numLoops - 1);
      i++;
   }
   ziplineVX = 8;
   ziplineVY = 1.35;
   ziplineHit0.onEnterFrame = function()
   {
      if(char._x > this._x)
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(this);
         winning = true;
      }
      if(char.currentHit == this)
      {
         delete this.onEnterFrame;
         zipline.runeStone._visible = false;
         if(!char.avatar.checkItem(rune5Num))
         {
            char.avatar.getItem(rune5Num);
         }
         char.avatar.completeEvent("woodland_wonGoblins");
         _root.pickedItem = rune5Num;
         _root.popup("getcard.swf");
         getFunction = function()
         {
            delete getFunction;
            winning = true;
            _root.takeClick._visible = true;
            _root.panMax = 10;
            panChar = cliffPan;
            char.mouseFollow = false;
            char.airControl = false;
            char.speed = 0;
            i = 1;
            while(i <= numCreatures)
            {
               curCreature = creatures["mc" + i];
               if(curCreature._x < cliffPan._x - 1100)
               {
                  curCreature._x = cliffPan._x - 1100 - Math.random() * 500;
               }
               i++;
            }
            ziplineHit0.wait = 0;
            ziplineHit0.onEnterFrame = function()
            {
               if(char.charState != "action")
               {
                  char._xscale = char.charScale;
                  char.action("tremble");
               }
               this._x += ziplineVX;
               this._y += ziplineVY;
               zipline._x += ziplineVX;
               zipline._y += ziplineVY;
               char._x += ziplineVX;
               char._y += ziplineVY;
               this.wait++;
               if(this.wait > 210)
               {
                  delete this.onEnterFrame;
                  char.loadScene("SacredTree",100,-100,"Woodland");
               }
            };
         };
      }
   };
}
function setLoopingScene()
{
   setLoopingClip(bg,bgVector,baseLoopWidth,downLimit);
   setLoopingClip(fg,fgVector,baseLoopWidth,downLimit);
}
function setLoopingClip(clip, vectorArt, loopWidth, loopHeight)
{
   clip.loopWidth = loopWidth;
   clip.loopHeight = loopHeight;
   clip.createEmptyMovieClip("loop1",1);
   clip.createEmptyMovieClip("loop2",2);
   clip.createEmptyMovieClip("loop3",3);
   clip.loop1._x = - clip.loopWidth;
   clip.loop3._x = clip.loopWidth;
   clip.bm1 = new flash.display.BitmapData(clip.loopWidth,clip.loopHeight,true,16777215);
   clip.bm1.draw(vectorArt);
   vectorArt.nextFrame();
   clip.bm2 = new flash.display.BitmapData(clip.loopWidth,clip.loopHeight,true,16777215);
   clip.bm2.draw(vectorArt);
   vectorArt._visible = false;
   clip.loop1.attachBitmap(clip.bm1,1);
   clip.loop2.attachBitmap(clip.bm1,1);
   clip.loop3.attachBitmap(clip.bm1,1);
   clip.onEnterFrame = loopClip;
}
function loopClip()
{
   i = 1;
   while(i <= 3)
   {
      loop = this["loop" + i];
      if(loop._x + _root.camera._x + this._x < (- this.loopWidth) * 2)
      {
         loop._x += this.loopWidth * 3;
      }
      else if(loop._x + _root.camera._x + this._x > this.loopWidth)
      {
         loop._x += (- this.loopWidth) * 3;
      }
      if(loop._x + this._x >= rightLimit - this.loopWidth)
      {
         if(!loop.swappedBitmap)
         {
            loop.swappedBitmap = true;
            loop.attachBitmap(this.bm2,1);
         }
      }
      else if(loop.swappedBitmap)
      {
         loop.swappedBitmap = false;
         loop.attachBitmap(this.bm1,1);
      }
      i++;
   }
}
function addObstacles()
{
   curObsX = 600;
   while(curObsX < baseLoopWidth * (numLoops - 1) - 400)
   {
      curObsX += obsSpacing;
      addObstacle("Obstacle" + obsNum,curObsX);
      obsNum++;
      if(obsNum > 11)
      {
         obsNum = 1;
      }
   }
}
function addObstacle(ObstacleName, posX)
{
   obs = bg.attachMovie(ObstacleName,"obstacle" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
   obs._x = posX;
   obs.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this._y = this.baseY;
      var _loc3_;
      for(var _loc4_ in this)
      {
         _loc3_ = this[_loc4_];
         if(_loc3_.id == "hit")
         {
            addHit(_loc3_,this);
         }
      }
      if(this.goblinHead)
      {
         this.goblinHead._visible = false;
         delete this.goblinHead.onEnterFrame;
         goblinHead = bg.attachMovie("GoblinHead","goblinHead" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
         goblinHead._x = this._x + this.goblinHead._x;
         goblinHead._y = this._y + this.goblinHead._y;
      }
      if(this.spearHand)
      {
         this.spearHand._visible = false;
         delete this.spearHand.onEnterFrame;
         spearHand = bg.attachMovie("SpearHand","spearHand" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
         spearHand._x = this._x + this.spearHand._x;
         spearHand._y = this._y + this.spearHand._y;
      }
      _root.convertToBitmap(this,false);
   };
}
function addHit(hitClip, obsClip)
{
   hitName = hitClip.funcName;
   newHit = attachMovie(hitName,"obstacleHit" + getNextHighestDepth(),getNextHighestDepth());
   newHit._x = hitClip._x + obsClip._x;
   newHit._y = hitClip._y + obsClip._y;
   newHit._xscale = hitClip._xscale;
   newHit._yscale = hitClip._yscale;
   newHit._rotation = hitClip._rotation;
   newHit._alpha = 0;
   obsHitArray.push(newHit);
   hitClip._visible = false;
   hitClip._x = hitClip._y = 0;
   hitClip._xscale = hitClip._yscale = 0;
}
function addMudSplash()
{
   mud = creatures.attachMovie("Mud",creatures.getNextHighestDepth(),creatures.getNextHighestDepth());
   mud._x = char._x + Math.random() * 8 - 4;
   mud._y = char._y;
   mud.vx = Math.random() * 6 - 3;
   mud.vy = (- Math.random()) * 4 - 8;
   mud._rotation = Math.random() * 360;
   mud._xscale = mud._yscale = Math.random() * 50 + 50;
   mud.onEnterFrame = moveMud;
}
function moveMud()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > baseGround)
   {
      this.removeMovieClip();
   }
}
function makeCreatures()
{
   j = 1;
   while(j <= numTypes)
   {
      i = 1;
      while(i <= vectorArt.creature._totalframes)
      {
         this["bm" + vectorArt._currentframe + "_" + i] = new flash.display.BitmapData(vectorArt._width,vectorArt._height,true,16777215);
         curBM = this["bm" + vectorArt._currentframe + "_" + i];
         curBM.draw(vectorArt);
         vectorArt.creature.nextFrame();
         i++;
      }
      vectorArt.nextFrame();
      j++;
   }
   vectorArt._visible = false;
   i = 1;
   var _loc2_;
   var _loc3_;
   var _loc4_;
   while(i <= numCreatures)
   {
      mc = creatures.createEmptyMovieClip("mc" + i,i);
      mc.createEmptyMovieClip("art",1);
      mc.ground = baseGround;
      mc._x = Math.random() * 400 - 500;
      mc._y = mc.ground - Math.random() * 20;
      mc.vx = mc.baseVX = 8;
      mc.vy = (- Math.random()) * 10;
      mc.vr = 0;
      mc.typeNum = i % numTypes + 1;
      vectorArt.gotoAndStop(mc.typeNum);
      mc.animationFrames = vectorArt.creature._totalframes;
      mc.frameNum = Math.ceil(Math.random() * mc.animationFrames);
      mc.art._x -= vectorArt.creature._x;
      mc.art._y -= vectorArt.creature._y;
      mc.animationWait = 0;
      mc.t = 0;
      mc.onEnterFrame = moveCreature;
      _loc2_ = new flash.geom.ColorTransform();
      _loc3_ = Math.random() * 60 - 30;
      _loc2_.redOffset = (- _loc3_) / 2;
      _loc2_.greenOffset = _loc3_;
      _loc2_.blueOffset = (- _loc3_) / 2;
      _loc4_ = new flash.geom.Transform(mc);
      _loc4_.colorTransform = _loc2_;
      i++;
   }
}
function moveCreature()
{
   animateBitmaps(this);
   this.vy += gravity;
   this._x += this.vx + this.onGround * 4;
   this._y += this.vy;
   this._rotation = this.vy;
   if(this._y >= this.ground)
   {
      this.onGround = true;
      this._y = this.ground;
      this.vy = 0;
   }
   else
   {
      this.onGround = false;
   }
   if(this._x > char._x)
   {
      this._x += (char._x - this._x) / 4;
      if(this.onGround)
      {
         this.vx = (- Math.random()) * 5;
         this.vy = (- Math.random()) * 10 - 5;
      }
      if(!this.caughtChar)
      {
         this.caughtChar = true;
         catchChar();
      }
   }
   else
   {
      if(this.onGround)
      {
         this.vx = this.baseVX;
      }
      if(this.caughtChar)
      {
         this.caughtChar = false;
         goblinHits--;
      }
   }
   if(this.onGround && Math.random() * 10 < 1)
   {
      this.vy = (- Math.random()) * 15;
   }
   i = 0;
   while(i < obsHitArray.length)
   {
      curObsHit = obsHitArray[i];
      if(curObsHit.id == "hit" && (curObsHit.funcName == "wallHit" || curObsHit.funcName == "enemyHit"))
      {
         if(this.vy >= 0 && this._x < curObsHit._x && this.hitTest(curObsHit))
         {
            this.vy = -15 - Math.random() * 4;
            if(this.vy < -25)
            {
               this.vy = -25;
            }
            return undefined;
         }
      }
      i++;
   }
   if(Math.random() * 260 < 1)
   {
      addSpear(this._x,this._y - 30);
   }
   if(this._x > cliffPan._x)
   {
      this.ground = baseGround + 1000;
      if(this.onGround)
      {
         this.vy = (- Math.random()) * 10 - 5;
      }
   }
}
function animateBitmaps(clip)
{
   clip.animationWait++;
   if(clip.animationWait > animationDelay)
   {
      clip.animationWait = 0;
      clip.art.attachBitmap(scene["bm" + clip.typeNum + "_" + clip.frameNum],1,false,true);
      clip.frameNum++;
      if(clip.frameNum > clip.animationFrames)
      {
         clip.frameNum = 1;
      }
   }
}
function addSpear(px, py)
{
   spear = creatures.attachMovie("Spear","spear" + creatures.getNextHighestDepth(),creatures.getNextHighestDepth());
   _root.convertToBitmap(spear.vectorArt,false);
   spear._x = px;
   spear._y = py;
   spear.vx = 15 + Math.random() * 5;
   spear.vy = -15 - Math.random() * 15;
   if(Math.random() < 0.2)
   {
      spear.vx += 10;
      spear.vy += -10;
   }
   spear.onEnterFrame = moveSpear;
}
function moveSpear()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation = this.vy;
   if(this._y > baseGround + 30)
   {
      this.removeMovieClip();
   }
}
function catchChar()
{
   goblinHits++;
   if(goblinHits > 10 && !losing && !winning)
   {
      losing = true;
      delete ziplineHit0.onEnterFrame;
      _root.takeClick._visible = true;
      char.mouseFollow = false;
      char.airControl = false;
      char.speed = 0;
      loseWait = 0;
      createEmptyMovieClip("loseWaitClip",getNextHighestDepth());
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
}
function doRetry()
{
   char.loadScene("GoblinChase",100,baseGround,"Woodland");
}
function doQuit()
{
   char.loadScene("BioluminescentBog",5718,694,"Woodland");
}
gameWidth = 640;
baseLoopWidth = 1924;
obsNum = 1;
obsWait = 0;
obsHitArray = new Array();
numLoops = 8;
obsSpacing = 630;
scene = this;
numCreatures = 30;
numTypes = 2;
animationDelay = 0;
goblinHits = 0;
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = baseLoopWidth * numLoops;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Goblin Chase";
roomNo = 626;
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
loseText = "The goblins were too fast for you. Want to try again?";
