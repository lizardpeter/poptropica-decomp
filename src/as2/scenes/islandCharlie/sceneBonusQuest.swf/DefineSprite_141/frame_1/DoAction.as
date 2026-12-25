function initChars()
{
   char.createBackPlayer();
   char.avatar.packFrame = "parachute";
   char.avatar.nextFrame();
   char = null;
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 4536617, "squint", "rat", "pmagic1", "oldpilot", "bald", "oldpilot", "oldpilot", 1, 1, "oldpilot", 1);
   char1.avatar.packFrame = "parachute";
   char1.avatar.nextFrame();
   char1 = null;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16441545, 15764268, "squint", "rat", "zeus", "oldpilot", "bald", "oldpilot", "oldpilot", 1, 1, "oldpilot", 1);
   char2.avatar.packFrame = "parachute";
   char2.avatar.nextFrame();
   char2 = null;
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 7686703, 10066329, "squint", "rat", "mustache3", "oldpilot", "bald", "oldpilot", "oldpilot", 1, 1, "oldpilot", 1);
   char3.avatar.packFrame = "parachute";
   char3.avatar.nextFrame();
   char3 = null;
   _root.nextFrame();
}
function init()
{
}
function init2()
{
}
function startFlightControl()
{
   redColorTransform = new flash.geom.ColorTransform(1, 1, 1, 1, 100, -50, -50, 0);
   nullColorTransform = new flash.geom.ColorTransform();
   _root.camera._x = -elevator._x;
   _root.camera._y = -downLimit + 480;
   createEmptyMovieClip("cameraPan", getNextHighestDepth());
   panChar = cameraPan;
   elevator.slowV = 11;
   elevator.fastV = elevator.slowV + 5;
   elevator._rotation = -90;
   addFlyer(elevator, 5, elevator.slowV);
   _root.convertToBitmap(elevator.vectorArt, true);
   for(i = 1; i <= 3; i++)
   {
      curEnemy = this["enemy" + i];
      _root.convertToBitmap(curEnemy.vectorArt, true);
      curEnemy._rotation = -90;
   }
   addFlyer(enemy1, 5, elevator.slowV - 2);
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   bg.onPress = function()
   {
      if(vaporLeft > 0)
      {
         droppingVapor = true;
      }
   };
   bg.onRelease = bg.onReleaseOutside = function()
   {
      droppingVapor = false;
   };
   vaporBMD = new flash.display.BitmapData(rightLimit, downLimit, true, 16777215);
   vapor.attachBitmap(vaporBMD, 1);
   createEmptyMovieClip("vaporVector", getNextHighestDepth());
   vaporVector._visible = false;
   vaporBlur = new flash.filters.BlurFilter(4, 4, 1);
   colorMatrix = new Array();
   colorMatrix = colorMatrix.concat([1, 0, 0, 0, 0]);
   colorMatrix = colorMatrix.concat([0, 1, 0, 0, 0]);
   colorMatrix = colorMatrix.concat([0, 0, 1, 0, 0]);
   colorMatrix = colorMatrix.concat([0, 0, 0, 0.97, 0]);
   vaporFilter = new flash.filters.ColorMatrixFilter(colorMatrix);
   loadVaporMeter();
   vaporLeft = 0;
   numCandyClouds = 0;
   addCandyCloudGroup(rightLimit * 0.5, downLimit * 0.6);
   addCandyCloudGroup();
   timeOutWait = 0;
   _root.panMax = 30;
   recipesCollected = 0;
   arrowDirection.t = 0;
   startTime = 40;
   timeLeft = startTime;
   timeWait = 0;
   vaporMeter.timeClip.fldTime.text = timeLeft;
   onEnterFrame = updateScene;
}
function updateScene()
{
   if(!elevator.destroyed)
   {
      addVapor(-2.356194490192345, 1);
      addVapor(2.356194490192345, 2);
      vaporBMD.draw(vaporVector);
   }
   vaporBMD.applyFilter(vaporBMD, vaporBMD.rectangle, new flash.geom.Point(0, 0), vaporFilter);
   cameraPan._x = elevator._x;
   cameraPan._y = elevator._y + 75;
   if(droppingVapor)
   {
      vaporLeft -= 1;
      if(vaporLeft <= 0)
      {
         vaporLeft = 0;
         droppingVapor = false;
         addCandyCloudGroup();
      }
      elevator.v = elevator.fastV;
   }
   else
   {
      elevator.v = elevator.slowV;
   }
   vaporMeter.bar._xscale += (vaporLeft - vaporMeter.bar._xscale) / 2;
   if(timeOutWait > 0)
   {
      timeOutWait--;
   }
   else if(showNextEnemy)
   {
      showNextEnemy = false;
      nextEnemyNum = recipesCollected + 1;
      panChar = this["enemy" + nextEnemyNum];
      timeOutWait = 90;
      addFlyer(this["enemy" + nextEnemyNum], 4 + nextEnemyNum, elevator.slowV - 2 + nextEnemyNum / 3);
      if(!gameOver)
      {
         timeLeft = startTime;
         timeWait = 0;
         vaporMeter.timeClip.fldTime.text = timeLeft;
         vaporMeter.timeClip._visible = true;
      }
   }
   else
   {
      panChar = cameraPan;
   }
   arrowDirection.dx = arrowTarget._x - elevator._x;
   arrowDirection.dy = arrowTarget._y - elevator._y;
   arrowDirection.d = Math.sqrt(arrowDirection.dx * arrowDirection.dx + arrowDirection.dy * arrowDirection.dy);
   arrowDirection.radians = Math.atan2(arrowDirection.dy, arrowDirection.dx);
   arrowDirection._rotation = 180 * arrowDirection.radians / 3.141592653589793;
   arrowDirection._x = elevator._x;
   arrowDirection._y = elevator._y;
   if(arrowDirection.d > 300)
   {
      arrowDirection._visible = true;
   }
   else
   {
      arrowDirection._visible = false;
   }
   arrowDirection.t += 0.2;
   arrowDirection._alpha = 50 * Math.sin(arrowDirection.t) + 50;
   if(vaporMeter.timeClip._visible)
   {
      timeWait++;
      if(timeWait > 30 && timeLeft > 0 && !gameOver)
      {
         timeWait = 0;
         timeLeft--;
         vaporMeter.timeClip.fldTime.text = timeLeft;
         if(timeLeft <= 0)
         {
            loseGame();
         }
      }
   }
}
function loadVaporMeter()
{
   vaporMeter = _root.createEmptyMovieClip("charlieVaporMeter", _root.navDepth - 100);
   var _loc3_ = new MovieClipLoader();
   var _loc2_ = new Object();
   _loc3_.addListener(_loc2_);
   _loc3_.loadClip("scenes/islandCharlie/assets/vaporMeter.swf", vaporMeter);
   _loc2_.onLoadInit = function()
   {
      vaporMeter.warning._visible = false;
      vaporMeter.timeClip.fldTime.text = timeLeft;
      vaporMeter.bar._xscale = 0;
   };
}
function addFlyer(clip, vrMax, v) /*: 4 1 3 2 */
{
   clip.char._xscale = clip.char.charScale;
   clip.v = v;
   clip.vx = 0;
   clip.vy = 0;
   clip.vr = 0;
   clip.vrMax = vrMax;
   clip.radians = 0;
   clip.targeting = false;
   clip.hurtWait = 0;
   clip.flashWait = 0;
   clip.flashing = false;
   clip.damageTaken = 0;
   clip.fireWait = 0;
   clip.targetX = rightLimit / 2;
   clip.targetY = downLimit / 2;
   clip.onEnterFrame = fly;
   clip.trans = new flash.geom.Transform(clip);
   if(clip == elevator)
   {
      clip.char.avatar.gotoAndPlay("standNinja");
   }
   else
   {
      clip.char.avatar.gotoAndPlay("ride");
      clip.char._xscale *= -1;
   }
   arrowTarget = clip;
}
function fly()
{
   if(this == elevator)
   {
      if(timeOutWait <= 0)
      {
         this.dx = _xmouse - this._x;
         this.dy = _ymouse - this._y;
      }
   }
   else
   {
      this.dx = this.targetX - this._x;
      this.dy = this.targetX - this._y;
      this.d = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
      if(this.d < 150 && Math.random() * 30 < 1 || Math.random() * 60 < 1)
      {
         this.targetX = Math.random() * (rightLimit - 400) + 200;
         this.targetY = Math.random() * (downLimit - 400) + 200;
      }
      if(this.hurtWait <= 0 && doHitTest(this._x, this._y, vaporBMD))
      {
         hurtFlyer(this);
      }
   }
   if(this.hurtWait > 0)
   {
      this.hurtWait--;
      this.flashWait++;
      if(this.flashWait > 2)
      {
         this.flashWait = 0;
         this.flashing = !this.flashing;
      }
      this._rotation += 3 * Math.sin(this.hurtWait * 0.7);
   }
   else
   {
      this.flashing = false;
   }
   if(this.flashing && !this.destroyed)
   {
      this.trans.colorTransform = redColorTransform;
   }
   else
   {
      this.trans.colorTransform = nullColorTransform;
   }
   this.gr = 180 * Math.atan2(this.dy, this.dx) / 3.141592653589793;
   this.dr = this.gr - this._rotation;
   if(this.dr > 180)
   {
      this.dr -= 360;
   }
   else if(this.dr < -180)
   {
      this.dr += 360;
   }
   this.vr = this.dr / 6;
   if(this.vr > this.vrMax)
   {
      this.vr = this.vrMax;
   }
   else if(this.vr < -this.vrMax)
   {
      this.vr = -this.vrMax;
   }
   this._rotation += this.vr;
   this.radians = 3.141592653589793 * this._rotation / 180;
   this.vx = this.v * Math.cos(this.radians);
   this.vy = this.v * Math.sin(this.radians);
   this._x += this.vx;
   this._y += this.vy;
   for(i = 0; i < this.damageTaken; i++)
   {
      addSmoke(this);
   }
}
function hurtFlyer(clip)
{
   if(clip.destroyed || gameOver)
   {
      return;
   }
   clip.hurtWait = 30;
   clip.flashWait = 0;
   clip.flashing = true;
   clip.damageTaken++;
   if(clip == elevator && clip.damageTaken >= 5 || clip != elevator && clip.damageTaken >= 3)
   {
      destroyFlyer(clip);
   }
   clip.crack.nextFrame();
}
function destroyMissile(clip)
{
   makeExplosion(clip._x, clip._y, 0.2);
   missileFired = false;
   delete clip.onEnterFrame;
   clip.removeMovieClip();
}
function destroyFlyer(clip)
{
   delete clip.onEnterFrame;
   clip.trans.colorTransform = nullColorTransform;
   makeExplosion(clip._x, clip._y);
   clip.vectorArt._visible = false;
   clip.destroyed = true;
   clip.crack._visible = false;
   clip.blade._visible = false;
   clip.hurtWait = 0;
   clip._rotation = 0;
   clip.char._rotation = 0;
   clip.char._x = 0;
   clip.char._y = 0;
   clip.char.avatar.gotoAndPlay("falling");
   clip.char.avatar.pack.chute.play();
   clip.bx = clip._x;
   clip.t = 0;
   clip.onEnterFrame = dropParachuter;
   if(clip == elevator)
   {
      loseGame();
   }
   else
   {
      panChar = clip;
      timeOutWait = 50;
      showNextEnemy = true;
      getRecipe();
      vaporMeter.timeClip._visible = false;
   }
}
function getRecipe()
{
   recipesCollected++;
   vaporMeter["recipe" + recipesCollected].play();
   if(recipesCollected >= 3)
   {
      winGame();
   }
}
function winGame()
{
   if(gameOver)
   {
      return;
   }
   setGameOver();
   elevator.char.avatar.completeEvent("charlie_recoveredRecipes");
   gameOverClip.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 120)
      {
         delete this.onEnterFrame;
         elevator.char.loadScene("ChocolateRoom", 900, 1290);
      }
   };
}
function loseGame()
{
   if(gameOver)
   {
      return;
   }
   setGameOver();
   gameOverClip.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 90)
      {
         delete this.onEnterFrame;
         _root.popup("Charlie/loseScreen.swf");
         loseText = "You can't let those thieves get away, or Wonka's secret recipes will be lost!";
         doQuit = function()
         {
            elevator.char.loadScene("ChocolateRoom", 900, 1290);
         };
         doRetry = function()
         {
            elevator.char.loadScene(_root.desc);
         };
      }
   };
}
function setGameOver()
{
   gameOver = true;
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   delete bg.onPress;
   delete bg.onRelease;
   delete bg.onReleaseOutside;
   _root.pointer.gotoAndStop("loading");
   createEmptyMovieClip("gameOverClip", getNextHighestDepth(), getNextHighestDepth());
   gameOverClip.wait = 0;
}
function dropParachuter()
{
   this._y += 5;
   this.t += 0.1;
   this._x = this.bx + 30 * Math.sin(this.t);
   if(this._y > downLimit + 50)
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
}
function makeExplosion(px, py, overallScale) /*: 4 3 2 1 */
{
   if(overallScale == undefined)
   {
      overallScale = 1;
   }
   for(i = 1; i <= 3; i++)
   {
      if(i == 2)
      {
         attachName = "ExplosionFire";
      }
      else
      {
         attachName = "ExplosionCloud";
      }
      exp = fg.attachMovie(attachName, "exp" + fg.getNextHighestDepth(), fg.getNextHighestDepth());
      exp._x = px;
      exp._y = py;
      exp._xscale = exp._yscale = (100 - i * 20) * overallScale;
      exp._rotation = i * 30;
      exp.vScale = 20 * overallScale;
      exp.onEnterFrame = fadeExplosion;
   }
}
function fadeExplosion()
{
   this.vScale *= 0.9;
   this._xscale = this._yscale += this.vScale;
   this._alpha -= 5;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function fireMissile(clip)
{
   missileFired = true;
   missile = attachMovie("Missile", "missile" + getNextHighestDepth(), getNextHighestDepth());
   missile._x = clip._x + clip.gunRadius * Math.cos(clip.radians + clip.gunRadians);
   missile._y = clip._y + clip.gunRadius * Math.sin(clip.radians + clip.gunRadians);
   addFlyer(missile, 3, elevator.slowV + 1);
   missile.isMissile = true;
   missile.damageTaken = 1;
   missile.radians = clip.radians;
   missile._rotation = clip._rotation;
}
function fireCandy(clip)
{
   candy = attachMovie("Candy", "candy" + getNextHighestDepth(), getNextHighestDepth());
   candy.gotoAndStop(Math.ceil(Math.random() * candy._totalframes));
   candy._x = clip._x + clip.gunRadius * Math.cos(clip.radians + clip.gunRadians);
   candy._y = clip._y + clip.gunRadius * Math.sin(clip.radians + clip.gunRadians);
   candy.radians = clip.radians;
   candy.v = elevator.slowV + 3;
   candy.vx = candy.v * Math.cos(candy.radians);
   candy.vy = candy.v * Math.sin(candy.radians);
   candy.life = 90;
   candy.onEnterFrame = moveCandy;
}
function moveCandy()
{
   this._x += this.vx;
   this._y += this.vy;
   this.life--;
   if(this.life < 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
   if(timeOutWait <= 0 && elevator.hurtWait <= 0 && elevator.hitTest(this._x + _root.camera._x + _root._x, this._y + _root.camera._y + _root._y, true))
   {
      hurtFlyer(elevator);
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
   if(doHitTest(this._x, this._y, vaporBMD))
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function addVapor(rad, depth)
{
   v = vaporVector.attachMovie("Vapor", "vapor" + depth, depth);
   if(droppingVapor)
   {
      v.nextFrame();
   }
   v._x = elevator._x + 50 * Math.cos(rad + elevator.radians) + Math.random() * 10 - 5;
   v._y = elevator._y + 50 * Math.sin(rad + elevator.radians) + Math.random() * 10 - 5;
   v._xscale = v._yscale = Math.random() * 75 + 75;
   v._rotation = Math.random() * 360;
}
function addSmoke(clip)
{
   smoke = fg.attachMovie("Smoke", "smoke" + fg.getNextHighestDepth(), fg.getNextHighestDepth());
   _root.convertToBitmap(smoke.vectorArt, false);
   smoke._x = clip._x + Math.random() * 20 - 10;
   smoke._y = clip._y + Math.random() * 20 - 10;
   smoke._xscale = smoke._yscale = Math.random() * 100 + 50;
   smoke._rotation = Math.random() * 360;
   smoke.onEnterFrame = fadeSmoke;
}
function fadeSmoke()
{
   this._alpha -= 5;
   this._xscale = this._yscale += 2;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function doHitTest(px, py, h) /*: 4 2 1 3 */
{
   if((h.getPixel32(px, py) >> 24 & 255) / 255 > 0.2)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function addCandyCloudGroup(px, py) /*: 3 2 1 */
{
   if(px == undefined)
   {
      px = Math.random() * (rightLimit - 400) + 200;
   }
   if(py == undefined)
   {
      py = Math.random() * (downLimit - 400) + 200;
   }
   for(i = 1; i <= 10; i++)
   {
      addCandyCloud(px + Math.random() * 140 - 70, py + Math.random() * 80 - 40);
   }
}
function addCandyCloud(px, py) /*: 4 3 2 */
{
   if(px == undefined)
   {
      px = Math.random() * rightLimit;
   }
   if(py == undefined)
   {
      py = Math.random() * downLimit;
   }
   cc = bg.attachMovie("CandyCloud", "candyCloud" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
   _root.convertToBitmap(cc.vectorArt, false);
   cc._rotation = Math.floor(Math.random() * 4) * 90;
   cc._x = px;
   cc._y = py;
   cc._alpha = 0;
   cc.onEnterFrame = checkCandyCloud;
   numCandyClouds++;
}
function checkCandyCloud()
{
   if(this._alpha < 100)
   {
      this._alpha += 10;
   }
   else if(this.hitTest(elevator))
   {
      collectCandyCloud();
      this.onEnterFrame = absorbCandyCloud;
   }
}
function absorbCandyCloud()
{
   this._x += (elevator._x - this._x) / 4;
   this._y += (elevator._y - this._y) / 4;
   this._xscale = this._yscale += -5;
   if(this._xscale <= 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function collectCandyCloud()
{
   vaporLeft += 10;
   if(vaporLeft > 100)
   {
      vaporLeft = 100;
   }
   if(!vaporMeter._visible)
   {
      vaporMeter._visible = true;
   }
   numCandyClouds--;
   if(numCandyClouds < 11)
   {
      addCandyCloudGroup();
   }
}
baseGround = 400;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Charlie Bonus Quest";
roomNo = 0;
char = elevator.char;
char1 = enemy1.char;
char2 = enemy2.char;
char3 = enemy3.char;
_root.navBar._visible = false;
_root.popup("Charlie/bonusQuestInstructions.swf", true, false, true);
_root.closePopupFunction = function()
{
   delete _root.closePopupFunction;
   startFlightControl();
};
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(3);
