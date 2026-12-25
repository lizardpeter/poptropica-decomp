function startup()
{
   sizeGuide._visible = false;
   _root.makeBackdrop();
   _root.makeBackground();
   _root.makeForeground();
   _root.loadSceneChars(0);
   gLSO = SharedObject.getLocal("Char", "/");
   _root.navBar.btnInventory._visible = false;
   _root.navBar.btnWardrobe._visible = false;
   _root.navBar.btnMap._visible = false;
   _root.navBar.btnSave._visible = false;
   _root.takeClick._visible = true;
   _root.trackCampaign(gCampaignName, "Scene Loaded");
}
function handleKeyDown()
{
   if(Key.getCode() == 32)
   {
      startEye();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.avatar.updateIslandData("Store", Delegate.create(this, itemDataReady));
   _root.nextFrame();
}
function startGame()
{
   showPreviewCamera();
}
function init()
{
}
function showPreviewCamera()
{
   gPreviewCameraOverlay = _root.navBar.createEmptyMovieClip("previewCameraOverlay", _root.navBar.getNextHighestDepth());
   var _loc4_ = new MovieClipLoader();
   var _loc3_ = new Object();
   _loc3_.onLoadInit = Delegate.create(this, setupCameraOverlay);
   _loc4_.addListener(_loc3_);
   _loc4_.loadClip("popups/Shrink/promo/previewCameraOverlay.swf", gPreviewCameraOverlay);
}
function setupCameraOverlay(mc) /*: 5 2 */
{
   mc._alpha = 0;
   caurina.transitions.Tweener.addTween(mc, {time: 1, _alpha: 100});
   if(gReplay)
   {
      showClickToStart();
   }
   else
   {
      gPreviewCameraOverlay.clickToStart._visible = false;
      setTimeout(Delegate.create(this, showClickToStart), 9000);
   }
   gCameraTimer = setTimeout(Delegate.create(this, doCameraPreview), 1000);
}
function doCameraPreview()
{
   if(gPreviewCameraOverlay != null)
   {
      updatePreviewCamera();
      gCameraTimer = setTimeout(Delegate.create(this, doCameraPreview), 5000);
   }
}
function showClickToStart()
{
   _root.takeClick._visible = false;
   _root.useArrow();
   gPreviewCameraOverlay.clickToStart._visible = true;
   gPreviewCameraOverlay.onPress = Delegate.create(this, cancelPreviewCamera);
}
function cancelPreviewCamera()
{
   createHud();
   clearTimeout(gCameraTimer);
   delete gPreviewCameraOverlay.onPress;
   gPreviewCameraOverlay.removeMovieClip();
   gPreviewCameraOverlay = null;
   _root.camera.scene.panChar.filters = null;
   _root.camera.scene.panChar = char;
   gKeyListener.onKeyDown = Delegate.create(this, handleKeyDown);
   Key.addListener(gKeyListener);
   gPhysics.__set__lock(false);
}
function updatePreviewCamera()
{
   var _loc2_ = new flash.filters.GlowFilter(16776960, 1, 20, 20, 6, 1);
   _root.camera.scene.panChar.filters = null;
   _root.camera.scene.panChar = gCameraTargets[gCameraTargetIndex];
   _root.camera.scene.panChar.filters = [_loc2_];
   gPreviewCameraOverlay.title.text = ITEM_PRIZE_NAMES[gCameraTargetIndex];
   gPreviewCameraOverlay.detail.text = ITEM_PRIZE_DESC[gCameraTargetIndex];
   gCameraTargetIndex++;
   if(gCameraTargetIndex == gCameraTargets.length)
   {
      gCameraTargetIndex = 0;
   }
}
function getPrizeIndex()
{
   var _loc3_ = _root.isActiveMember();
   if(!_loc3_)
   {
      gCurrentMaxPrizeIndex = MAX_PRIZE_INDEX;
   }
   else
   {
      gCurrentMaxPrizeIndex = MAX_PRIZE_INDEX_MEMBER;
   }
   for(var _loc2_ = gCurrentMaxPrizeIndex; _loc2_ > -1; _loc2_--)
   {
      trace("char st checking prize : " + PRIZE_ORDER[_loc2_] + " : " + char.avatar.checkItem(PRIZE_ORDER[_loc2_], "Store"));
      if(char.avatar.checkItem(PRIZE_ORDER[_loc2_], "Store"))
      {
         return _loc2_ + 1;
      }
   }
   return 0;
}
function init2()
{
   gGameReady = true;
   setupGame();
}
function itemDataReady()
{
   gItemDataReady = true;
   if(gGameReady)
   {
      setupGame();
   }
}
function setupGame()
{
   trace("setup game : gGameSetupComplete : " + gGameSetupComplete + " gItemDataReady : " + gItemDataReady + " gGameReady : " + gGameReady);
   if(gGameSetupComplete || !gItemDataReady || !gGameReady)
   {
      return;
   }
   gGameSetupComplete = true;
   gPrizeIndex = getPrizeIndex();
   gLSO.data.shrinkRayPromo_win = false;
   if(char.avatar.checkItem(ITEM_BOUNCE_MEMBER, "Store") && char.avatar.checkItem(ITEM_FLOAT_MEMBER, "Store") && char.avatar.checkItem(ITEM_BASH_MEMBER, "Store"))
   {
      gPointMultiplier = 5;
      gCannonMultiplier = 2.5;
      gEnableGlobe = true;
   }
   var _loc4_ = new Player(char);
   char.avatar.loadPart("item", 1);
   char.avatar.removeAllSpecialAbilities();
   var _loc3_ = false;
   if(char.avatar.checkItem(ITEM_FLOAT_MEMBER, "Store"))
   {
      _loc3_ = true;
      char.avatar.loadPart("marks", 1);
      char.avatar.loadPart("facial", 1);
      char.avatar.hair._visible = true;
      char.avatar.hair._alpha = 100;
      char.avatar.loadPart("hair", "ShrinkRayPromo3");
      char.avatar.hairFrame = "ShrinkRayPromo3";
      _loc4_.__set__gravity(0.25);
      if(gCannonMultiplier < 1.25)
      {
         gCannonMultiplier = 1.25;
      }
      if(gPointMultiplier < 2)
      {
         gPointMultiplier = 2;
      }
   }
   if(char.avatar.checkItem(ITEM_BOUNCE_MEMBER, "Store"))
   {
      char.avatar.overshirtFrame = "ShrinkRayPromo5";
      char.avatar.loadPart("overshirt", "ShrinkRayPromo5");
      gBounceRate = 0.99;
   }
   else if(char.avatar.checkItem(ITEM_BOUNCE, "Store"))
   {
      char.avatar.overshirtFrame = "ShrinkRayPromo4";
      char.avatar.loadPart("overshirt", "ShrinkRayPromo4");
      gBounceRate = 0.75;
   }
   gPhysics = new Physics(this);
   gPhysics.__set__lock(true);
   if(char.avatar.checkItem(ITEM_BASH_MEMBER, "Store"))
   {
      char.avatar.loadPart("facial", "ShrinkRayPromo2");
      char.avatar.facialFrame = "ShrinkRayPromo2";
      if(gCannonMultiplier < 2)
      {
         gCannonMultiplier = 2;
      }
      if(gPointMultiplier < 3)
      {
         gPointMultiplier = 3;
      }
      gPhysics.__set__friction(0.99);
   }
   else if(char.avatar.checkItem(ITEM_BASH, "Store"))
   {
      if(!_loc3_)
      {
         char.avatar.loadPart("facial", "ShrinkRayPromo1");
         char.avatar.facialFrame = "ShrinkRayPromo1";
      }
      gPhysics.__set__friction(0.75);
   }
   trace("Char stats :: gravity : " + _loc4_.__get__gravity() + " vel mult : " + gVelocityMultiplier + " friction : " + gPhysics.__get__friction() + "prize index : " + gPrizeIndex + " max prize : " + gCurrentMaxPrizeIndex + " gBounceRate : " + gBounceRate + " gCannonMultiplier : " + gCannonMultiplier);
   gPhysics.addPlayer(new Player(char));
   gPhysics.addEventListener("GameOver", Delegate.create(this, gameOver));
   gPhysics.addEventListener("ReachedExit", Delegate.create(this, doWin));
   gPhysics.addEventListener("AddPoints", Delegate.create(this, addPoints));
   gPhysics.addEventListener("CheckItem", Delegate.create(this, checkItem));
   gPhysics.__set__pointMultiplier(gPointMultiplier);
   addModifiers();
   this.onEnterFrame = Delegate.create(this, update);
   gLSO.data.shrinkRayPromo_score = 0;
   if(!gLSO.data.shrinkRayPromo_restart)
   {
      _root.popup("Shrink/promo/start.swf");
      if(gPrizeIndex > 0)
      {
         gReplay = true;
      }
   }
   else
   {
      gLSO.data.shrinkRayPromo_restart = false;
      gReplay = true;
      setTimeout(Delegate.create(this, startGame), 500);
   }
   char._xscale = -char.charScale;
   gLSO.flush();
   gItemViewer = new ItemViewer(_root.navBar);
}
function createHud()
{
   gScoreHud = _root.navBar.createEmptyMovieClip("scoreHud", _root.navBar.getNextHighestDepth());
   var _loc4_ = new MovieClipLoader();
   var _loc3_ = new Object();
   _loc3_.onLoadInit = Delegate.create(this, setupHud);
   _loc4_.addListener(_loc3_);
   _loc4_.loadClip("popups/Shrink/promo/itemMeter.swf", gScoreHud);
}
function setupHud(clip) /*: 4 0 */
{
   if(gPrizeIndex <= MAX_PRIZE_INDEX_MEMBER)
   {
      gScoreHud.newRankScore.text = PRIZE_SCORE[gPrizeIndex];
      gScoreHud.bar._yscale = 0;
      gScoreHud.items.gotoAndStop(gPrizeIndex + 1);
   }
   else
   {
      gScoreHud.newRankLabel._visible = false;
      gScoreHud.newRankScore._visible = false;
      gScoreHud.items.gotoAndStop("final");
      gFinal = true;
   }
   if(gScoreHud.items.item.skinShape)
   {
      _loc1_ = new Color(gScoreHud.items.item.skinShape);
      _loc1_.setRGB(char.avatar.skinColor);
   }
   gScoreHud._alpha = 0;
   caurina.transitions.Tweener.addTween(gScoreHud, {_alpha: 100, time: 0.5});
}
function addPoints(event)
{
   var _loc3_ = Math.random();
   if(_loc3_ > 0.75)
   {
      char.avatar.head.eyes.gotoAndStop("laugh");
      char.avatar.head.mouth.gotoAndPlay("laugh");
   }
   else if(_loc3_ > 0.5)
   {
      char.avatar.head.eyes.gotoAndStop("open");
      char.avatar.head.mouth.gotoAndPlay("ooh");
   }
   else if(_loc3_ > 0.25)
   {
      char.avatar.head.eyes.gotoAndStop("laugh");
      char.avatar.head.mouth.gotoAndPlay("ooh");
   }
   else
   {
      char.avatar.head.eyes.gotoAndStop("open");
      char.avatar.head.mouth.gotoAndPlay("laugh");
   }
   gScore += Number(event.points);
   utils.ImageUtils.customBounceTransition(gScoreHud.score);
   gLSO.data.shrinkRayPromo_score = gScore;
   gLSO.flush();
   if(gScore >= PRIZE_SCORE[gPrizeIndex])
   {
      gScoreHud.newRankLabel.htmlText = "<FONT color=\"#FF9900\">UNLOCKED!</FONT>";
      gScoreHud.newRankScore.text = "";
      gScoreHud.itemBg.gotoAndStop("won");
      gScoreHud.bar._yscale = 100;
      gWon = true;
   }
   else
   {
      _loc2_ = gPrizeIndex;
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      _loc1_ = gScore / PRIZE_SCORE[_loc2_];
      if(_loc1_ > 1)
      {
         _loc1_ = 1;
      }
      gScoreHud.bar._yscale = _loc1_ * 100;
   }
}
function checkItem(event)
{
   if(!char.avatar.checkItem(event.item, "Store"))
   {
      _loc2_ = new Object();
      _loc2_.item3218 = "Grape Gum";
      _loc2_.item3219 = "Sparkle Power";
      _loc2_.item3220 = "Soda Bottle";
      _loc2_.item3221 = "Balloon";
      _loc2_.item3222 = "Crayons";
      _loc4_ = _loc2_["item" + event.item];
      char.avatar.getItem(event.item, "Store");
      _root.trackCampaign(gCampaignName, "GotPrize", _loc4_);
      gItemViewer.add("items/item" + event.item + ".swf");
   }
}
function updatePoints()
{
   if(Number(gScoreHud.score.label.text) != gScore)
   {
      _loc2_ = 100;
      _loc3_ = gScore - Number(gScoreHud.score.label.text);
      _loc1_ = gScore;
      if(_loc3_ > 100000)
      {
         _loc2_ = 10000;
      }
      else if(_loc3_ > 10000)
      {
         _loc2_ = 1000;
      }
      if(Number(gScoreHud.score.label.text) + _loc2_ < gScore)
      {
         _loc1_ = Number(gScoreHud.score.label.text) + _loc2_;
      }
      if(gWon)
      {
         _loc1_ = "<FONT color=\"#FFFe65\">" + _loc1_ + "</FONT>";
      }
      gScoreHud.score.label.htmlText = _loc1_;
   }
}
function addModifiers()
{
   for(var _loc3_ in this)
   {
      switch(this[_loc3_].type)
      {
         case "launcher":
            gPhysics.addModifier(new Launcher(this[_loc3_], 30 * gCannonMultiplier), true);
            break;
         case "bouncer":
            gPhysics.addModifier(new Bouncer(this[_loc3_], 20 * gVelocityMultiplier));
            break;
         case "exit":
            gPhysics.addExit(new Exit(this[_loc3_]));
            break;
         case "timedBouncer":
            gPhysics.addModifier(new TimedBouncer(this[_loc3_], 20 * gVelocityMultiplier));
            break;
         case "rail":
            gPhysics.addModifier(new Rail(this[_loc3_], this[_loc3_].points, this[_loc3_].velocity, this[_loc3_].power * gVelocityMultiplier, this[_loc3_].angle));
            break;
         case "platform":
            gPhysics.addModifier(new Platform(this[_loc3_], gBounceRate * 0.8));
            break;
         case "platformBounce":
            gPhysics.addModifier(new Platform(this[_loc3_], gBounceRate * 1.25));
            break;
         case "wall":
            gPhysics.addModifier(new Wall(this[_loc3_], gBounceRate));
            break;
         case "collapsible":
            gPhysics.addCollapsible(new CollapsibleElement(this[_loc3_], this[_loc3_].mass), this[_loc3_].group);
            break;
         case "sceneObject":
            gPhysics.addModifier(new SceneObject(this[_loc3_], gBounceRate * 0.9));
            break;
         case "movingObject":
            _loc2_ = gBounceRate * 0.9;
            if(this[_loc3_].friction)
            {
               _loc2_ = this[_loc3_].friction;
            }
            gPhysics.addModifier(new MovingObject(this[_loc3_], _loc2_ * 0.9, this[_loc3_].points, this[_loc3_].velocity, this[_loc3_].power * gVelocityMultiplier));
            break;
         case "blimp":
            gPhysics.addModifier(new Blimp(this[_loc3_], this[_loc3_].friction * 0.9, this[_loc3_].points, this[_loc3_].velocity, this[_loc3_].power * gVelocityMultiplier));
            break;
         case "bottle":
            gPhysics.addModifier(new Bottle(this[_loc3_], gBounceRate * 0.8));
            break;
         case "balloon":
            gPhysics.addModifier(new Balloon(this[_loc3_], gBounceRate * 0.9));
            break;
         case "pointsBubble":
            gPhysics.addModifier(new PointsBubble(this[_loc3_], this[_loc3_].points, this[_loc3_].maxUses));
            break;
         case "globe":
            gPhysics.addModifier(new Globe(this[_loc3_], gEnableGlobe));
            break;
      }
   }
   gPhysics.addModifier(new BoundingWall(0, 5000, 0.5));
   gPhysics.addModifier(new BoundingPlatform(-1000, baseGround, 0.5));
}
function update()
{
   gPhysics.update();
   updatePoints();
}
function startEye() /*: 5 */
{
   if(gCameraOverlay != null)
   {
      endEye();
      return;
   }
   gCameraOverlay = this.attachMovie("cameraOverlay", "cameraOverlay", this.getNextHighestDepth(), {_x: -_root.camera._x, _y: -_root.camera._y});
   gCameraOverlay.onPress = gCameraOverlay.onRelease = endEye;
   gCameraOverlay.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   gCameraTarget = _root.camera.scene.createEmptyMovieClip("cameraTarget", _root.camera.scene.getNextHighestDepth());
   gCameraTarget._x = _root.camera.scene.char._x;
   gCameraTarget._y = _root.camera.scene.char._y;
   _root.camera.scene.panChar = gCameraTarget;
   eyeFadeIn();
}
function moveEye()
{
   gCameraOverlay._x = -_root.camera._x;
   gCameraOverlay._y = -_root.camera._y;
   gCameraTarget._x += (_root.camera._xmouse - gCameraTarget._x) / 4;
   gCameraTarget._y += (_root.camera._ymouse - gCameraTarget._y) / 4;
}
function endEye()
{
   delete gCameraTarget.onEnterFrame;
   _root.camera.scene.panChar = char;
   gCameraTarget.removeMovieClip();
   gCameraOverlay.removeMovieClip();
   gCameraOverlay = null;
}
function eyeFadeIn()
{
   gCameraTarget.onEnterFrame = Delegate.create(this, moveEye);
}
function eyeFadeOut() /*: 6 */
{
   caurina.transitions.Tweener.addTween(gCameraOverlay, {time: 0.5, _alpha: 0, transition: "linear", onComplete: Delegate.create(this, eyeFadeOut)});
}
function showTimer()
{
   gGameTimer = new GameTimer(this, gScoreHud, gScoreHud.time, 1000, 200000, 0, true);
   gGameTimer.addEventListener("TimesUp", Delegate.create(this, gameOver));
}
function startTimer()
{
   showTimer();
   gGameTimer.startTimer();
}
function gameOver() /*: 4 */
{
   if(!gGameOver)
   {
      gLSO.data.shrinkRayPromo_bonus = 1500 * gPointMultiplier;
      if(gScore + Number(gLSO.data.shrinkRayPromo_bonus) >= PRIZE_SCORE[gPrizeIndex] && !gFinal)
      {
         gLSO.data.shrinkRayPromo_win = true;
      }
      gLSO.flush();
      gGameOver = true;
      _root.popup("Shrink/promo/win.swf");
      _root.popupClip._alpha = 0;
      caurina.transitions.Tweener.addTween(_root.popupClip, {time: 0.5, _alpha: 100});
      destroy();
   }
}
function doWin() /*: 4 */
{
   if(!gGameOver)
   {
      gLSO.data.shrinkRayPromo_bonus = 1500 * gPointMultiplier;
      gLSO.data.shrinkRayPromo_win = true;
      gLSO.flush();
      gGameOver = true;
      _root.popup("Shrink/promo/win.swf");
      _root.popupClip._alpha = 0;
      caurina.transitions.Tweener.addTween(_root.popupClip, {time: 0.5, _alpha: 100});
      destroy();
   }
}
function destroy()
{
}
var baseGround = 3200;
var gravity = 1.5;
var leftLimit = sizeGuide._x;
var rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
var upLimit = sizeGuide._y;
var downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
var roomName = "Shrink Ray Promo";
var roomNo = 0;
var gPhysics;
var gItemViewer;
var gKeyListener = new Object();
var gCameraOverlay;
var gCameraTarget;
var gLSO;
var gGameOver = false;
var gScore = 0;
var gBonus = 0;
var gGameTimer;
var TIME_BONUS = 500;
var gVelocityMultiplier = 1;
var gCannonMultiplier = 0.7;
var gPointMultiplier = 1;
var gBounceRate = 0.4;
var gEnableGlobe = false;
var gWon = false;
var gFinal = false;
var ITEM_BOUNCE = 3214;
var ITEM_BASH = 3210;
var ITEM_BOUNCE_MEMBER = 3213;
var ITEM_BASH_MEMBER = 3212;
var ITEM_FLOAT_MEMBER = 3211;
var PRIZE_ORDER = [ITEM_BASH, ITEM_BOUNCE, ITEM_FLOAT_MEMBER, ITEM_BASH_MEMBER, ITEM_BOUNCE_MEMBER];
var PRIZE_NAME = ["Hard Helmet", "Bounce Ball", "Propeller Hat", "Spiked Hard Helmet", "Spiked Bounce Ball"];
var ITEM_PRIZE_NAMES = ["Car", "Snow Globe", "Poptropica Blimp", "Crayons", "Soda Bottle", "Balloon", "Grape Bubble Gum"];
var ITEM_PRIZE_DESC = ["Take a ride to reach new areas!", "Hit this with the Spiked Bounce Ball for the\ngrand prize!", "Hit this for extra points!", "Hit these for a new item!", "Hit this hard enough to get a special item!", "Bounce off a balloon to get a new Shrinkray prize!", "Hit these packs of gum to get a new flavor to chew!"];
var PRIZE_SCORE = [40000, 60000, 80000, 225000, 600000];
var MAX_PRIZE_INDEX_MEMBER = 4;
var MAX_PRIZE_INDEX = 1;
var gPrizeIndex = 0;
var gCurrentMaxPrizeIndex;
var gPreviewCameraOverlay = null;
var gCameraTargetIndex = 0;
var gCameraTargets = [car, globe, blimp, crayon, bottle, balloon, gum];
var gCameraTimer;
var gCrayonReward = 3222;
var gSodaReward = 3220;
var gBalloonReward = 3221;
var gGumReward = 3218;
var gReplay = false;
var gCampaignName = "ShrinkPromo";
var gGameSetupComplete = false;
var gItemDataReady = false;
var gGameReady = false;
startup();
