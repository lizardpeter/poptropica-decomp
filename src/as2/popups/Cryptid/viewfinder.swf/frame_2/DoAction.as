function animateFloater(clip)
{
   clip.vy = FLOATER_VMAX;
   clip.floatTime = 0;
   clip.maxFloatTime = utils.Utils.getRandomNumber(100, 500);
   clip._alpha = 0;
   clip.onEnterFrame = function()
   {
      if(this.floatTime > this.maxFloatTime)
      {
         if(this._y < FLOATER_Y_INIT)
         {
            this.vy += FLOATER_ACC;
            this._y += this.vy;
         }
         else
         {
            this._parent._parent._parent.showFloater();
            delete this.onEnterFrame;
            this.removeMovieClip();
         }
      }
      else
      {
         if(this._y > FLOATER_Y_TARGET)
         {
            this.vy -= FLOATER_ACC;
         }
         else
         {
            this.vy += FLOATER_ACC;
         }
         if(this.vy > FLOATER_VMAX)
         {
            this.vy = FLOATER_VMAX;
         }
         this._y += this.vy;
         if(this._alpha < 100)
         {
            this._alpha += 2;
         }
         this.floatTime++;
      }
   };
}
function animateTail(clip) /*: 8 2 */
{
   caurina.transitions.Tweener.addTween(clip.tail, {transition: "linear", _rotation: 65, time: 0.15});
   caurina.transitions.Tweener.addTween(clip.tail, {transition: "linear", delay: 0.15, _rotation: 0, time: 0.15, onComplete: Delegate.create(this, animateTail, clip)});
}
function updateState(clip, state)
{
   if(state == undefined)
   {
      _loc4_ = ["look", "happy", "mad"];
      state = utils.Utils.pickRandomElement(_loc4_);
   }
   _global.clearTimeout(gEyeTimer);
   caurina.transitions.Tweener.removeTweens(clip.tail);
   clip.gotoAndStop(state);
   switch(state)
   {
      case "ready":
         animateEye([clip.leftEye, clip.rightEye]);
         delayedUpdateState(clip, 3000, 6000);
         break;
      case "happy":
         animateTail(clip);
      case "look":
      case "mad":
         delayedUpdateState(clip, 3000, 750, "ready");
         break;
   }
}
function delayedUpdateState(clip, delayMax, delayMin, state) /*: 7 3 6 4 5 */
{
   _global.setTimeout(Delegate.create(this, updateState, clip, state), utils.Utils.getRandomNumber(delayMin, delayMax));
}
function stopTail(clip)
{
   caurina.transitions.Tweener.removeTweens(clip.tail);
}
function animateEye(clips)
{
   gEyeTimer = _global.setTimeout(Delegate.create(this, animateEye, clips), utils.Utils.getRandomNumber(100, 4000));
   var _loc6_ = false;
   var _loc5_ = 0;
   if(utils.Utils.pickRandomNumber([0, 1]) == 0)
   {
      _loc6_ = true;
      _loc5_ = utils.Utils.getRandomNumber(0, 200);
   }
   for(var _loc3_ = 0; _loc3_ < clips.length; _loc3_++)
   {
      blinkEye(clips[_loc3_].eyeLid);
      if(_loc6_)
      {
         rotateEye(clips[_loc3_].pupil, _loc5_);
      }
   }
}
function blinkEye(clip) /*: 6 1 */
{
   caurina.transitions.Tweener.addTween(clip, {transition: "linear", _yscale: 100, time: 0.15});
   caurina.transitions.Tweener.addTween(clip, {transition: "linear", delay: 0.15, _yscale: 0, time: 0.15});
}
function rotateEye(clip, target) /*: 6 4 5 */
{
   caurina.transitions.Tweener.addTween(clip, {transition: "linear", _rotation: target, time: 0.25});
}
function animateShip(clip, velocity, minSplashRate, maxSplashRate, splashMinScale, spashMaxScale, splashSpeed, gravity) /*: 3 2 0 0 0 0 0 0 0 */
{
   clip.t = 0;
   clip.bx = clip._x;
   clip.by = clip._y;
   clip.splashTime = 0;
   clip.splashMinScale = splashMinScale;
   clip.splashMaxScale = splashMaxScale;
   clip.minSplashRate = minSplashRate;
   clip.maxSplashRate = maxSplashRate;
   clip.splashSpeed = splashSpeed;
   clip.gravity = gravity;
   clip.splashRate = utils.Utils.getRandomNumber(minSplashRate, maxSplashRate);
   if(clip._x > gMidX)
   {
      velocity = -velocity;
   }
   clip.onEnterFrame = function()
   {
      this.t += 0.1;
      this._y = this.by + 4 + 4 * Math.sin(this.t);
      this._rotation = 2 * Math.cos(this.t);
      if(this._x > scene.rightLimit + 400 || this._x < -400)
      {
         this._x = this.bx;
         this._y = this.by;
         this._parent._parent.showMover(undefined, this);
         delete this.onEnterFrame;
      }
      else
      {
         if(this.splashTime > this.splashRate)
         {
            this.splashTime = 0;
            this.splashRate = utils.Utils.getRandomNumber(this.minSplashRate, this.maxSplashRate);
            this._parent._parent.splash(this, -10, 10, this.splashMinScale, this.splashMaxScale, this.splashSpeed, this.gravity);
         }
         else
         {
            this.splashTime++;
         }
         this._x += velocity;
      }
   };
}
function fly(clip, velocity, bob, doNotRotate)
{
   clip.t = 0;
   clip.bx = clip._x;
   clip.by = clip._y;
   clip.gravity = gravity;
   if(clip._x > gMidX)
   {
      velocity = -velocity;
   }
   clip.onEnterFrame = function()
   {
      this.t += 0.1;
      this._y = this.by + bob + bob * Math.sin(this.t);
      if(!doNotRotate)
      {
         this._rotation = bob * 0.25 * Math.cos(this.t);
      }
      if(this._x > scene.rightLimit + 300 || this._x < -300)
      {
         this._x = this.bx;
         this._y = this.by;
         this._parent._parent.showMover(undefined, this);
         delete this.onEnterFrame;
      }
      else
      {
         this._x += velocity;
      }
   };
}
function splash(container, x, y, minScale, maxScale, splashSpeed, gravity) /*: 10 4 9 8 7 5 2 6 */
{
   var _loc3_ = undefined;
   var _loc1_ = undefined;
   if(minScale == undefined)
   {
      minScale = 100;
   }
   if(maxScale == undefined)
   {
      maxScale = 175;
   }
   if(splashSpeed == undefined)
   {
      splashSpeed = 12;
   }
   if(gravity == undefined)
   {
      gravity = 1.5;
   }
   for(i = 1; i <= 15; i++)
   {
      _loc3_ = container.getNextHighestDepth();
      _loc1_ = container.attachMovie("splashDrop", "drop" + _loc3_, _loc3_);
      _loc1_._x = x + Math.random() * 30 - 15;
      _loc1_._y = y + Math.random() * 30 - 15;
      _loc1_.gravity = gravity;
      _loc1_.vx = Math.random() * splashSpeed - splashSpeed * 0.5;
      _loc1_.vy = -Math.random() * (splashSpeed * 0.5) - splashSpeed * 0.75;
      _loc1_._xscale = _loc1_._yscale = utils.Utils.getRandomNumber(minScale, maxScale);
      _loc1_._rotation = Math.random() * 360;
      _loc1_.onEnterFrame = moveDrop;
   }
}
function moveDrop(clip)
{
   this.vy += this.gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 4;
   this._xscale -= 4;
   this._yscale -= 4;
   if(this._alpha < 0)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function animateFish(clip)
{
   clip.t = 0;
   clip.bx = clip._x;
   clip.by = clip._y;
   clip.maxVY = 10;
   clip.vx = -utils.Utils.getRandomNumber(4, 12);
   if(clip._xscale < 0)
   {
      clip.vx = -clip.vx;
   }
   clip.vy = 0;
   clip.acc = 1;
   clip.sink = false;
   clip.rot = 3;
   clip.maxHops = Math.floor(Math.random() * 3);
   clip.totalHops = 0;
   clip.maxDepth = 150;
   clip.splashReady = true;
   clip.onEnterFrame = function()
   {
      if(this.sink)
      {
         if(this.vy < this.maxVY)
         {
            this.vy += this.acc;
         }
         else if(this.totalHops < this.maxHops)
         {
            this.totalHops++;
            this.sink = false;
            this.splashReady = true;
         }
      }
      else if(this.vy > -this.maxVY)
      {
         this.vy -= this.acc;
      }
      else
      {
         this.sink = true;
      }
      this._x += this.vx;
      this._y += this.vy;
      if(this._y - this.by > this.maxDepth)
      {
         this._parent._parent._parent.removeFish(this);
      }
      if(this.by - this._y == 5 || this.by - this._y == 3)
      {
         this.splashReady = false;
         this._parent._parent._parent.splash(this._parent, this._x, this._y);
      }
      else
      {
         this.splashTimer++;
      }
      if(this.sink)
      {
         this._rotation -= this.rot;
      }
      else
      {
         this._rotation += this.rot;
      }
   };
}
function startup() /*: 7 */
{
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   _root.popupClose.btnClose.onRollOver = _root.useArrow;
   say._visible = false;
   this.onEnterFrame = Delegate.create(this, enterFrameEvent);
   scene.nessie._visible = false;
   addItem(scene.dog);
   addItem(scene.seagull);
   addItem(scene.pelican);
   addItem(scene.terrierClose);
   addItem(scene.terrierFar);
   addItem(scene.terrierLeft);
   addItem(scene.terrierRight);
   addItem(scene.balloonBoy);
   addMover(scene.chopper);
   addMover(scene.speedBoat);
   addMover(scene.fishingBoat);
   addMover(scene.bikeBalloon);
   addMover(scene.plane);
   addMover(scene.balloon);
   showItem();
   doFishTimer();
   showMover();
   showFloater();
   caurina.transitions.Tweener.addTween(viewBlocker, {time: 0.5, transition: "linear", _alpha: 0, onComplete: Delegate.create(this, startViewFinder)});
   gIsMember = _root.isActiveMember();
}
function startViewFinder()
{
   gViewFinderActive = true;
}
function showMover(mover, lastMover)
{
   if(mover == undefined)
   {
      if(lastMover != undefined)
      {
         _loc2_ = gMovers.slice();
         utils.ArrayUtils.removeElement(lastMover, _loc2_);
         mover = utils.Utils.pickRandomElement(_loc2_);
      }
      else
      {
         mover = utils.Utils.pickRandomElement(gMovers);
      }
   }
   showItem(mover);
}
function addMover(item)
{
   gMovers.push(item);
}
function addDynamicItem(item)
{
   gItems.push(item);
}
function addItem(item, group)
{
   if(group)
   {
      if(gGroupedItems[group] == undefined)
      {
         gGroupedItems[group] = new Array();
         gGroupedItems[group].push(group);
         gItems.push(group);
      }
      gGroupedItems[group].push(item);
   }
   else
   {
      gItems.push(item);
   }
   item._visible = false;
}
function checkItemHits(item)
{
   gItemTarget = item;
   gCheckItemHits = true;
}
function showItem(item)
{
   if(item == undefined)
   {
      item = utils.Utils.pickRandomElement(gItems);
   }
   trace("showing item : " + item);
   if(typeof item == "string")
   {
   }
   else
   {
      item._visible = true;
   }
   switch(item)
   {
      case scene.nessie:
         checkItemHits(item);
         break;
      case scene.crawfish:
         animateShip(item, 0.5, 20, 60, 10, 35, 3, 0.2);
         checkItemHits(item);
         break;
      case scene.speedBoat:
         animateShip(item, 5, 2, 6, 200, 350, 15, 1);
         break;
      case scene.fishingBoat:
         animateShip(item, 1.5, 20, 60, 75, 200, 6, 0.5);
         break;
      case scene.chopper:
         fly(item, 7, 5, true);
         break;
      case scene.balloonBoy:
         fly(item, 1, 3, true);
         checkItemHits(item);
         break;
      case scene.balloon:
         fly(item, 1.5, 10);
         break;
      case scene.bikeBalloon:
         fly(item, 3, 12, true);
         break;
      case scene.plane:
         fly(item, 6, 10);
         break;
      case "smallFish":
         doFishTimer("smallFish");
         break;
      case "bigFish":
         doFishTimer("bigFish");
         break;
      case scene.dog:
         animateEye([item.leftEye, item.rightEye]);
         checkItemHits(item);
         break;
      case scene.seagull:
         animateEye([item.leftEye, item.rightEye]);
         checkItemHits(item);
         break;
      case scene.pelican:
         animateEye([item.leftEye, item.rightEye]);
         checkItemHits(item);
         break;
      case scene.terrierClose:
      case scene.terrierLeft:
      case scene.terrierRight:
      case scene.terrierFar:
         animateEye([item.leftEye, item.rightEye]);
         checkItemHits(item);
         updateState(gItemTarget);
         break;
   }
}
function showFloater(type) /*: 6 3 */
{
   if(type == undefined)
   {
      type = utils.Utils.pickRandomElement(["modelSailboat", "wheel", "carrot", "popcorn"]);
   }
   var _loc2_ = scene.floaterTarget.getNextHighestDepth();
   var _loc1_ = scene.floaterTarget.attachMovie(type, "floater" + _loc2_, _loc2_, {_x: utils.Utils.getRandomNumber(500, 3200), _y: FLOATER_Y_TARGET});
   _loc1_._xscale = _loc1_._yscale = utils.Utils.getRandomNumber(125, 200);
   if(utils.Utils.pickRandomNumber([0, 1]) == 0)
   {
      _loc1_._xscale = -_loc1_._xscale;
   }
   animateFloater(_loc1_);
}
function doFishTimer(fishType) /*: 8 5 */
{
   if(gActiveFish.length < MAX_FISH)
   {
      if(fishType == undefined)
      {
         fishType = utils.Utils.pickRandomElement(["smallFish", "bigFish"]);
      }
      _loc4_ = scene.fishTarget.getNextHighestDepth();
      _loc3_ = scene.fishTarget.attachMovie(fishType, "fish" + _loc4_, _loc4_, {_x: utils.Utils.getRandomNumber(100, scene.rightLimit - 100), _y: 710});
      _loc3_._xscale = _loc3_._yscale = utils.Utils.getRandomNumber(75, 100);
      if(utils.Utils.pickRandomNumber([0, 1]) == 0)
      {
         _loc3_._xscale = -_loc3_._xscale;
      }
      _loc3_.cacheAsBitmap = true;
      animateFish(_loc3_);
      gActiveFish.push(_loc3_);
   }
   gFishTimer = _global.setTimeout(Delegate.create(this, doFishTimer), utils.Utils.getRandomNumber(500, 2000));
}
function removeFish(clip)
{
   delete clip.onEnterFrame;
   utils.ArrayUtils.removeElement(clip, gActiveFish);
   clip.removeMovieClip();
}
function foundItem(item)
{
   gCheckItemHits = false;
   switch(item)
   {
      case scene.crawfish:
         showSay("Hmm, that ship looks familiar.");
         gItemFoundName = "crawfish";
         break;
      case scene.dog:
         showSay("He looks friendly.");
         animateTail(gItemTarget);
         gItemFoundName = "dog";
         break;
      case scene.seagull:
         showSay("He looks hungry!");
         gItemFoundName = "seagull";
         break;
      case scene.pelican:
         showSay("Catch any fish?");
         gItemFoundName = "pelican";
         break;
      case scene.balloonBoy:
         showSay("Wow, he's still going!");
         gItemFoundName = "balloonBoy";
         break;
      case scene.terrierClose:
         showSay("I hope he doesn't bite!");
      case scene.terrierLeft:
      case scene.terrierRight:
      case scene.terrierFar:
         gItemFoundName = "terrier";
         break;
      case scene.nessie:
         gItemFoundName = "nessie";
         showSay("Wow!  That looks like Nessie!");
         break;
   }
}
function checkHits(item)
{
   if(hit.hitTest(item))
   {
      foundItem(item);
   }
}
function enterFrameEvent()
{
   if(gViewFinderActive)
   {
      if(gCheckItemHits)
      {
         checkHits(gItemTarget);
      }
      _loc5_ = _xmouse;
      _loc4_ = _ymouse;
      _loc2_ = _loc5_ - gMidX;
      _loc1_ = _loc4_ - gMidY;
      _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
      if(_loc3_ < MAX_SCROLL_DISTANCE && _loc3_ > MIN_SCROLL_DISTANCE)
      {
         gVx += (-_loc2_ / 10 - gVx) / 8;
         gVy += (-_loc1_ / 10 - gVy) / 8;
      }
      else
      {
         gVx += -gVx / 8;
         gVy += -gVy / 8;
      }
      scene._x += gVx;
      scene._y += gVy;
      if(scene._x > 0)
      {
         scene._x = 0;
      }
      else if(scene._x < -scene.rightLimit + stageWidth)
      {
         scene._x = -scene.rightLimit + stageWidth;
      }
      if(scene._y > 0)
      {
         scene._y = 0;
      }
      else if(scene._y < -scene.downLimit + stageHeight)
      {
         scene._y = -scene.downLimit + stageHeight;
      }
      if(gViewFinderCounter > gViewFinderMax)
      {
         gViewFinderActive = false;
         closeViewfinder();
      }
      else
      {
         gViewFinderCounter++;
      }
   }
}
function showSay(text) /*: 6 5 */
{
   say.label.autoSize = "center";
   say.label.text = text;
   say.bubble._width = say.label.textWidth + 20;
   say._xscale = say._yscale = 0;
   say._visible = true;
   caurina.transitions.Tweener.addTween(say, {_xscale: 100, _yscale: 100, time: 0.35});
   caurina.transitions.Tweener.addTween(say, {delay: 5, _xscale: 0, _yscale: 0, time: 0.25});
}
function showCoins() /*: 8 */
{
   viewBlocker._alpha = 80;
   gCoinContainer = coinContainer;
   gCoinClips = new Array();
   var _loc5_ = TOTAL_COINS_NON_MEMBER;
   for(var _loc4_ = 0; _loc4_ < TOTAL_COINS_MEMBER; _loc4_++)
   {
      createCoin(_loc4_, true);
   }
   if(gIsMember)
   {
      _loc5_ = TOTAL_COINS_MEMBER;
   }
   else
   {
      gCoinContainer.attachMovie("membersOnly", "membersOnly", gCoinContainer.getNextHighestDepth(), {_x: 235, _y: 405});
   }
   for(var _loc3_ = 0; _loc3_ < _loc5_; _loc3_++)
   {
      createCoin(_loc3_);
   }
   _global.setTimeout(Delegate.create(this, startTimer), 1700);
}
function createCoin(index, background) /*: 12 5 11 */
{
   var _loc4_ = gCoinContainer.getNextHighestDepth();
   var _loc3_ = undefined;
   if(background)
   {
      gCoinContainer.attachMovie("membersOnlyCoin", "coin" + _loc4_, _loc4_, {_x: COIN_X + COIN_WIDTH * index, _y: COIN_Y});
      return;
   }
   _loc3_ = gCoinContainer.attachMovie("coin", "coin" + _loc4_, _loc4_, {_x: COIN_X + COIN_WIDTH * index, _y: COIN_Y});
   gCoinClips.push(_loc3_);
   var _loc2_ = undefined;
   for(var _loc1_ = 0; _loc1_ < COIN_SLICES; _loc1_++)
   {
      _loc2_ = _loc3_["slice" + _loc1_];
      _loc2_._alpha = 0;
   }
   _loc3_._alpha = 0;
   caurina.transitions.Tweener.addTween(_loc3_, {time: 0.25, delay: 0.25 * index, _alpha: 100});
}
function startTimer() /*: 7 */
{
   caurina.transitions.Tweener.addTween(viewBlocker, {time: 0.5, _alpha: 0});
   gViewFinderActive = true;
   var _loc4_ = TOTAL_TIME_NON_MEMBER;
   var _loc2_ = TOTAL_COINS_NON_MEMBER;
   if(gIsMember)
   {
      _loc4_ = TOTAL_TIME_MEMBER;
      _loc2_ = TOTAL_COINS_MEMBER;
   }
   var _loc3_ = _loc4_ / _loc2_;
   for(var _loc1_ = 0; _loc1_ < _loc2_; _loc1_++)
   {
      startCoinTimer(_loc1_, _loc3_, _loc1_ == _loc2_ - 1);
   }
}
function startCoinTimer(index, timePerCoin, lastCoin) /*: 15 11 12 13 */
{
   var _loc14_ = gCoinContainer.getNextHighestDepth();
   var _loc10_ = gCoinClips[index];
   var _loc3_ = undefined;
   var _loc5_ = 0;
   var _loc4_ = timePerCoin / COIN_SLICES;
   for(var _loc2_ = 0; _loc2_ < COIN_SLICES; _loc2_++)
   {
      _loc3_ = _loc10_["slice" + _loc2_];
      _loc3_._alpha = 0;
      _loc5_ = _loc4_ * _loc2_ + timePerCoin * index;
      if(lastCoin && _loc2_ == COIN_SLICES - 1)
      {
         caurina.transitions.Tweener.addTween(_loc3_, {time: _loc4_, delay: _loc5_, _alpha: 80, onComplete: Delegate.create(this, timesUp)});
      }
      else
      {
         caurina.transitions.Tweener.addTween(_loc3_, {time: _loc4_, delay: _loc5_, _alpha: 80});
      }
   }
}
function timesUp()
{
   trace("TIMES UP! " + _root.camera.scene.closeViewFinder + " gItemFoundName : " + gItemFoundName);
   gViewFinderActive = false;
   if(gItemFoundName != "nessie")
   {
      showMessage();
   }
   else
   {
      closeViewfinder();
   }
}
function closeViewfinder()
{
   var sceneScope = eval("_root.camera.scene");
   sceneScope.closeViewFinder(gItemFoundName);
}
function showMessage() /*: 6 */
{
   var _loc3_ = this.attachMovie("timesUpMessage", "timesUpMessage", this.getNextHighestDepth());
   _loc3_._alpha = 0;
   caurina.transitions.Tweener.addTween(_loc3_, {time: 0.5, _alpha: 100});
   _global.setTimeout(Delegate.create(this, closeViewfinder), 4000);
}
function prepareMessageClick()
{
   timesUpMessage.onRelease = Delegate.create(this, closeViewfinder);
}
var FLOATER_Y_TARGET = 900;
var FLOATER_Y_INIT = 1200;
var FLOATER_ACC = 0.2;
var FLOATER_VMAX = 1.5;
var gEyeTimer;
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
var gMidX = stageWidth / 2;
var gMidY = stageHeight / 2;
var gChar = _root.gChar;
var gVx = 0;
var gVy = 0;
var gItems = new Array();
var gGroupedItems = new Object();
var gItemTarget = null;
var gFishTimer;
var gActiveFish = new Array();
var gMovers = new Array();
var gCheckItemHits = false;
var gIsMember = false;
var gCoinContainer;
var gCoinClips;
var gViewFinderActive = false;
var gItemFoundName;
var MIN_SCROLL_DISTANCE = 50;
var MAX_SCROLL_DISTANCE = 400;
var MAX_FISH = 10;
var TOTAL_TIME_MEMBER = 20;
var TOTAL_TIME_NON_MEMBER = 10;
var TOTAL_COINS_MEMBER = 7;
var TOTAL_COINS_NON_MEMBER = 4;
var COIN_SLICES = 8;
var COIN_SPACE = 10;
var COIN_X = 30;
var COIN_Y = 440;
var COIN_WIDTH = 50;
var gViewFinderCounter = 0;
var gViewFinderMax = 900;
startup();
