function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "norm", 13806194, 7489066, "casual", "prisoner3", "wwSlouch01", "WLgoon", 1, "WLgoon", "lawyer", 1, "chainSaw", 1, "conWorker1");
   char1.avatar.nextFrame();
   char1.isMasked = true;
   char1.animationFrameSuffix = "Ninja";
   delete char1.onRollOver;
   delete char1.onPress;
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 15764267, "squint", "astroKing", "goat1", "SS", "TT_dev", "SS", "SS", 1, "TT_dev", 1, 1);
   char2.avatar.nextFrame();
   char2.isMasked = true;
   char2._visible = false;
   _root.nextFrame();
}
function init()
{
   char._x = 0;
   char._y = baseGround;
   _root.camera._x = 0;
   setLoopingScene();
}
function init2()
{
   startIntro();
   setVehicles();
   setStatues();
   setTower();
   setNPC();
   onEnterFrame = sceneEnterFrame;
}
function startIntro()
{
   _root.takeClick._visible = true;
   char.clickClipTarget(introTarget);
   introTarget.targetFunction = function()
   {
      char.animationFrameSuffix = "Ninja";
      char._xscale = char.charScale;
      _root.manualSay(char, "I've got to find a way\nto stop them before they\nreach the forest!");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         panChar = introPan;
         introPan.wait = 0;
         savedPanMax = _root.panMax;
         _root.panMax = 20;
         introPan.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 120)
            {
               delete this.onEnterFrame;
               _root.panMax = savedPanMax;
            }
            if(this.wait == 60)
            {
               panChar = char;
               _root.takeClick._visible = false;
            }
         };
      };
   };
}
function sceneEnterFrame()
{
   if(char._y == baseGround)
   {
      charOnVehicle = false;
   }
   if(char.jumping && char.currentHit == null && charOnVehicle && !char.soaring)
   {
      char._x += vehicleSpeed;
   }
   if(vehicle3._x > rightLimit)
   {
      _root.takeClick._visible = true;
      panChar = vehicle3;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 60)
         {
            delete onEnterFrame;
            _root.popup("Woodland/loseScreen.swf");
         }
      };
   }
}
function setNPC()
{
   char1.hit._xscale = 1400;
   char1.animationFrameSuffix = "Ninja";
   char1.id = "hit";
   char1.funcName = "enemyHit";
   char1.hitSpin = -4;
   char1.hitVSpeed = -10;
   char1.hitSpeed = 10;
   char1.comicSound = "whack";
   char1.chooseTarget = function()
   {
      char1.action("salute");
   };
   createEmptyMovieClip("char1Mover", getNextHighestDepth());
   char1Mover.onEnterFrame = function()
   {
      char1._x = char1.targetX = fuseBoxPlatform._x;
      char1._xscale = 200 * (char1._x > char._x) - 100;
   };
}
function setLoopingScene()
{
   setLoopingClip(bg, bgVector, baseLoopWidth, downLimit);
   setLoopingClip(bd, bdVector, baseLoopWidth, downLimit);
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
   clip.bm1 = new flash.display.BitmapData(clip.loopWidth, clip.loopHeight, true, 16777215);
   clip.bm1.draw(vectorArt);
   vectorArt._visible = false;
   clip.loop1.attachBitmap(clip.bm1, 1);
   clip.loop2.attachBitmap(clip.bm1, 1);
   clip.loop3.attachBitmap(clip.bm1, 1);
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
   }
}
function addObstacles()
{
   curObsX = 600;
   while(curObsX < baseLoopWidth * (numLoops - 1) - 400)
   {
      curObsX += obsSpacing;
      addObstacle("Obstacle" + obsNum, curObsX);
      obsNum++;
      if(obsNum > 11)
      {
         obsNum = 1;
      }
   }
}
function addObstacle(ObstacleName, posX) /*: 7 6 5 */
{
   obs = bg.attachMovie(ObstacleName, "obstacle" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
   obs._x = posX;
   obs.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this._y = this.baseY;
      for(var _loc4_ in this)
      {
         _loc3_ = this[_loc4_];
         if(_loc3_.id == "hit")
         {
            addHit(_loc3_, this);
         }
      }
      _root.convertToBitmap(this, false);
   };
}
function addHit(hitClip, obsClip)
{
   hitName = hitClip.funcName;
   newHit = attachMovie(hitName, "obstacleHit" + getNextHighestDepth(), getNextHighestDepth());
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
function setVehicles()
{
   for(i = 1; i <= 3; i++)
   {
      vehicle = this["vehicle" + i];
      vehicle.baseSpeed = vehicleSpeed;
      vehicle.t = i;
      vehicle.onEnterFrame = moveVehicle;
      for(var _loc4_ in vehicle)
      {
         _loc3_ = vehicle[_loc4_];
         if(_loc3_.id == "hit")
         {
            addHit(_loc3_, vehicle);
         }
      }
   }
   char.runMaxSpeed = vehicleSpeed + 2;
   wreckingBallPlatform2.id = null;
   vehicle1.tower.towerCrank.onRollOver = _root.useArrow;
   vehicle1.tower.towerCrank.onRelease = vehicle1.tower.towerCrank.onReleaseOutside = function()
   {
      char.clickClipTarget(wreckingBallPlatform1);
   };
   wreckingBallPlatform1.targetFunction = function()
   {
      char._xscale = -char.charScale;
      _root.manualSay(char, "I could drop this wrecking ball on the\nbulldozer, but I'll need to find a\nway to tilt the crane first.");
   };
   ball._visible = false;
   vehicle3.fuseBox.onRollOver = _root.useArrow;
   vehicle3.fuseBox.onRelease = vehicle3.fuseBox.onReleaseOutside = function()
   {
      char.clickClipTarget(fuseBoxPlatform);
   };
   vehicle1.tower.towerCrank.onEnterFrame = function()
   {
      if(char.currentHit == wreckingBallPlatform1 || char.currentHit == wreckingBallPlatform2)
      {
         delete this.onEnterFrame;
      }
      else if(this.hitTest(char))
      {
         delete this.onEnterFrame;
         _root.manualSay(char, "I'll need to land on the\ncrane to reach that lever.");
      }
   };
}
function moveVehicle()
{
   this.speed = this.baseSpeed;
   this._x += this.speed;
}
function addHit(hitClip, vehicleClip)
{
   newName = hitClip._name;
   newHit = attachMovie("PlatformMovingHit2", newName, getNextHighestDepth());
   newHit.offsetX = hitClip._x + 10;
   newHit.offsetY = hitClip._y;
   newHit._x = hitClip._x + vehicleClip._x;
   newHit._y = hitClip._y + vehicleClip._y;
   newHit._xscale = hitClip._xscale;
   newHit._yscale = hitClip._yscale;
   newHit._rotation = hitClip._rotation;
   newHit._alpha = 0;
   newHit.vehicleClip = vehicleClip;
   newHit.onEnterFrame = moveVehicleHit;
   hitClip._visible = false;
}
function moveVehicleHit()
{
   this.speed = this.vehicleClip.speed;
   this._x = this.vehicleClip._x + this.offsetX;
   this._y = this.vehicleClip._y + this.offsetY;
   if(char.currentHit == this)
   {
      charOnVehicle = true;
      if(char.charState != "walk" && char.charState != "run")
      {
         char.speed = 0;
      }
   }
}
function setTower()
{
   towerWall.pushWait = 0;
   towerWall.onEnterFrame = function()
   {
      this._x += vehicle1.speed;
      if(char.currentWallHit == this)
      {
         if(char._xscale > 0)
         {
            char.currentWallHit = null;
            char._x += -5;
         }
         else if(char.charState == "push" && sharedContent.strengthEquipped)
         {
            this.pushWait++;
            if(this.pushWait > 20)
            {
               this.id = null;
               delete this.onEnterFrame;
               char.currentWallHit = null;
               char.mouseFollow = false;
               dropTower();
            }
         }
         else
         {
            this.pushWait = 0;
         }
      }
      else
      {
         this.pushWait = 0;
      }
   };
}
function dropTower()
{
   sharedContent.shakeScene();
   wreckingBallPlatform1.id = null;
   wreckingBallPlatform2.id = "hit";
   vehicle1.tower.towerCrank.onRelease = vehicle1.tower.towerCrank.onReleaseOutside = function()
   {
      char.clickClipTarget(wreckingBallPlatform2);
   };
   wreckingBallPlatform2.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char._xscale = -char.charScale;
      char.action("place");
      placeFunction = function()
      {
         delete placeFunction;
         dropWreckingBall();
      };
   };
   vehicle1.tower.onEnterFrame = function()
   {
      this._rotation += (25 - this._rotation) / 12;
   };
}
function dropWreckingBall()
{
   delete vehicle1.tower.towerCrank.onRollOver;
   delete vehicle1.tower.towerCrank.onRelease;
   delete vehicle1.tower.towerCrank.onReleaseOutside;
   vehicle1.tower.towerCrank.onEnterFrame = function()
   {
      if(this._rotation > -45)
      {
         this._rotation += -5;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   panChar = vehicle2;
   ball.wait = 0;
   ball.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 20)
      {
         ball._visible = true;
         this._x = ballPlatform._x - 60;
         this._y = ballPlatform._y - 200;
         this.onEnterFrame = function()
         {
            this._x = ballPlatform._x - 60;
            this._y += 20;
            if(this._y >= ballPlatform._y)
            {
               delete this.onEnterFrame;
               vehicle1.tower.wreckingBall._visible = false;
               sharedContent.shakeScene();
               vehicle2.nextFrame();
               this.wait = 0;
               setBall();
            }
         };
      }
   };
}
function setBall()
{
   ball.onEnterFrame = function()
   {
      this._x = ballPlatform._x - 60;
      this._y = ballPlatform._y;
      this.wait++;
      if(this.wait == 40)
      {
         _root.takeClick._visible = false;
         panChar = char;
      }
   };
   ball.onRollOver = _root.useArrow;
   ball.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   ball.targetFunction = function()
   {
      char._xscale = -char.charScale;
      if(sharedContent.strengthEquipped)
      {
         pickUpBall();
      }
      else
      {
         _root.manualSay(char, "I'm not strong enough\nto lift it!");
      }
   };
}
function pickUpBall()
{
   _root.takeClick._visible = true;
   delete ball.onRollOver;
   delete ball.onRelease;
   char.action("hurl");
   ball.wait = 0;
   ball.onEnterFrame = function()
   {
      this._x += (char._x - 30 - this._x) / 2;
      this._y += (char._y - 100 - this._y) / 4;
      this.wait++;
      if(this.wait > 25)
      {
         delete this.onEnterFrame;
         throwBall();
      }
   };
}
function throwBall()
{
   panChar = ball;
   ball.vx = 35;
   ball.vy = -30;
   ball.swapDepths(vehicle3.getDepth() - 1);
   ball.onEnterFrame = function()
   {
      this.vy += gravity;
      this._x += this.vx;
      this._y += this.vy;
      if(this.vy > 0 && this._y > truckPlatform._y + 30)
      {
         sharedContent.shakeScene();
         char1.hitChar(-5, -15, 10, "boom");
         char1._xscale = -char1.charScale;
         panChar = char1;
         char1Mover.wait = 0;
         char1Mover.onEnterFrame = function()
         {
            char1.targetX = char1._x;
            this.wait++;
            if(this.wait > 80)
            {
               delete this.onEnterFrame;
               panChar = char;
               _root.takeClick._visible = false;
               setFuseBox();
            }
         };
         this.onEnterFrame = function()
         {
            this._x += vehicle3.speed;
         };
      }
   };
}
function setFuseBox()
{
   fuseBoxPlatform.targetFunction = function()
   {
      if(sharedContent.strengthEquipped)
      {
         _root.takeClick._visible = true;
         char.action("stomp");
         vehicle3.fuseBox.wait = 0;
         vehicle3.fuseBox.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 12)
            {
               delete this.onEnterFrame;
               sharedContent.shakeScene();
               this.nextFrame();
               _root.woodlandBattleProgress._visible = false;
               char.animationFrameSuffix = "";
               char.avatar.gotoAndPlay("stand");
               doPileUp();
            }
         };
      }
      else
      {
         _root.manualSay(char, "It's bolted shut. I\ncan't get it open!");
      }
   };
}
function doPileUp()
{
   delete onEnterFrame;
   createEmptyMovieClip("pileUpper", getNextHighestDepth());
   vehicle3.nextFrame();
   pileUpper.onEnterFrame = function()
   {
      vehicle3.baseSpeed *= 0.8;
      if(vehicle2._x >= vehicle3._x - 600)
      {
         panChar = vehicle2;
         vehicle2.gotoAndStop(3);
         vehicle2.baseSpeed = 0;
         sharedContent.shakeScene();
         this.onEnterFrame = function()
         {
            if(vehicle1._x >= vehicle2._x - 600)
            {
               panChar = vehicle1;
               vehicle1.nextFrame();
               vehicle1.baseSpeed = 0;
               sharedContent.shakeScene();
               this.wait = 0;
               this.onEnterFrame = function()
               {
                  this.wait++;
                  if(this.wait > 90)
                  {
                     delete this.onEnterFrame;
                     getChar2();
                  }
                  else if(this.wait == 80)
                  {
                     panChar = char;
                  }
               };
            }
         };
      }
   };
}
function getChar2()
{
   char.highJump = -30;
   char.clickClipTarget(char2Platform);
   char2Platform.targetFunction = function()
   {
      char._xscale = char.charScale;
      char.action("stomp");
      char2Platform.wait = 0;
      char2Platform.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 90)
         {
            delete this.onEnterFrame;
            char2.onPress();
         }
         else if(this.wait > 12)
         {
            if(!char2.jumping && char2.charState != "action")
            {
               char2.action("cry");
            }
         }
         else if(this.wait == 12)
         {
            showChar2();
            sharedContent.shakeScene();
         }
      };
   };
}
function showChar2()
{
   panChar = char2;
   char2._visible = true;
   char2._x = char2.targetX = char2Platform._x - 50;
   char2._y = char2Platform._y;
   char2.ground = char2.targetY = baseGround;
   char2.vSpeed = -15;
   char2._xscale = -char2.charScale;
   char2.targetFunction = function()
   {
      sharedContent.removeStrength();
   };
   char2.interaction = "phrase";
   char2.talkyText = "I'm sorry, I've learned my\nlesson! I'll leave the\nforest alone, I swear!";
   char2.sayFunction = function()
   {
      _root.manualSay(char2, "Here, you can even take\nthese shards back!");
      char2.sayFunction = function()
      {
         char.avatar.getItem(shardsNum);
         _root.pickedItem = shardsNum;
         _root.popup("getcard.swf");
         getFunction = function()
         {
            delete getFunction;
            char2.maxSpeed = char2.runMaxSpeed;
            char2.clickTarget(-100, baseGround);
            doEnd();
         };
      };
   };
}
function doEnd()
{
   panChar = char;
   char.avatar.completeEvent("woodland_wonBattle");
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 60)
      {
         delete onEnterFrame;
         char._xscale = char.charScale;
         _root.manualSay(char, "I'd better get these shards\nback to the Elf Queen!");
         char.sayFunction = function()
         {
            char.clickClipTarget(introTarget);
            attachMovie("Overlay", "overlay", getNextHighestDepth());
            overlay._x = char._x;
            overlay._y = char._y;
            overlay._alpha = 0;
            overlay.onEnterFrame = function()
            {
               this._x = char._x;
               this._y = char._y;
               this._alpha += 1;
               if(this._alpha >= 100)
               {
                  delete this.onEnterFrame;
                  char.loadScene("Cavern", 2577, 1100, "Woodland");
               }
            };
         };
      }
   };
}
function setStatues()
{
   statueSpacing = 2000;
   for(i = 1; i <= 5; i++)
   {
      statue = this["statue" + i];
      _root.convertToBitmap(statue, false);
      statue = this["statue" + i];
      statue._x = statueSpacing * i;
      statue.onEnterFrame = moveStatue;
   }
}
function moveStatue()
{
   if(this._x < -_root.camera._x - statueSpacing)
   {
      this._x += statueSpacing * 5 + Math.random() * statueSpacing;
      this._xscale = 200 * Math.round(Math.random()) - 100;
   }
}
function doRetry()
{
   char.loadScene(_root.desc, 0, baseGround, _root.island);
}
function doQuit()
{
   sharedContent.hideAmuletMenu();
   char.avatar.deleteItem(amuletNum);
   char.avatar.deleteEvent("woodland_enteredCavern");
   char.avatar.deleteEvent("woodland_chatQueen");
   char.loadScene("SacredTree", 1350, 700, "Woodland");
}
gameWidth = 640;
baseLoopWidth = Math.round(sizeGuide._width);
obsNum = 1;
obsWait = 0;
obsHitArray = new Array();
numLoops = 20;
obsSpacing = 630;
charOnVehicle = false;
vehicleSpeed = 12;
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = baseLoopWidth * numLoops;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Construction Battle";
roomNo = 630;
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
_root.createEmptyMovieClip("woodlandBattleProgress", _root.navDepth - 700);
_root.woodlandBattleProgress.loadMovie("scenes/islandWoodland/assets/battleProgress.swf");
_root.loadSceneChars(2);
loseText = "You didn't stop the construction convoy in time!";
