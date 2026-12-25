function startup()
{
   sizeGuide._visible = false;
   _root.makeBackdrop();
   _root.makeBackground();
   _root.makeForeground();
   _root.loadSceneChars(2);
   gDragonContainer = this.createEmptyMovieClip("dragonContainer", this.getNextHighestDepth());
}
function initChars()
{
   function loadSharedContent()
   {
      createEmptyMovieClip("sharedContent", getNextHighestDepth());
      sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
   }
   char.createBackPlayer();
   char.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 4664853, "open", "MTHjack", "", "MTHjack", "MTHjack", "MTHjack", "jefferson", "MTHjack", 1, "MTHjack", 1);
   char2.avatar.nextFrame();
   char2.interaction = "phrase";
   char2.talkyText = "You must save the city!";
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 16105299, "open", "MTHjack", 1, 1, "MTHannie", "MTHannie", 2, 1, 1, "camera", 1);
   char1.avatar.nextFrame();
   char1.interaction = "phrase";
   char1.talkyText = "Hurry, you must\nstop the Red Dragon!";
   loadSharedContent();
   gardenBookNum = 300;
   frogBookNum = 301;
   glassesNum = 302;
   kimonoNum = 303;
   grapplingHookNum = 304;
   throwingStarsNum = 305;
   smokeBombsNum = 306;
   ninjaOutfitsNum = 307;
   boStaffNum = 308;
   shukoNum = 309;
   bonsaiScissorNum = 310;
   rottenFishNum = 311;
   amuletNum = 312;
   mortarNum = 313;
   parchmentNum = 314;
   bettingSlipNum = 315;
   haikuNum = 316;
   passportNum = 317;
   medalNum = 1019;
   asteroidShower();
   _root.takeClick._visible = true;
   char.warp(true, Delegate.create(this, warpInComplete));
   char1.warp(true);
   char2.warp(true);
}
function warpInComplete()
{
   char._xscale = -char.charScale;
   _root.manualSay(char, "Where are we now?");
   var _loc3_ = function()
   {
      char1.sayFunction = Delegate.create(this, response2);
      _root.manualSay(char1, "We're near the peak\nof Mount Fuji...");
      delete char.sayFunction;
   };
   var response2 = function()
   {
      char2.sayFunction = Delegate.create(this, startDragon);
      char2._xscale = -100;
      _root.manualSay(char2, "Look up there!\nIt's the Cloud Dragon!");
      delete char1.sayFunction;
   };
   char.sayFunction = Delegate.create(this, _loc3_);
}
function startDragon()
{
   delete char2.sayFunction;
   gDragon = new Actor(gDragonContainer, new flash.geom.Point(this._width + 250, -250), "head");
   gDragon.setScale(100);
   gDragon.create();
   gDragon.setMaxVelocity(50);
   gDragon.setRotation(-112);
   gDragon.setTargetPosition(new flash.geom.Point(1500, 100));
   gDragon.setRotationRate(0.5);
   this.onEnterFrame = Delegate.create(this, enterFrameEvent);
   panChar = gDragon.getClip();
   setTimeout(stopDragon, 5200);
}
function stopDragon()
{
   gDragon.setTarget(null);
   gDragon.setTargetPosition(null);
   gDragon.doFly(false);
   gDoHeadBob = true;
   returnToChar();
}
function returnToChar()
{
   panChar = char;
   char2.sayFunction = function()
   {
      delete char2.sayFunction;
      char1.sayFunction = function()
      {
         _root.takeClick._visible = false;
      };
      _root.manualSay(char1, "Stop the Red Dragon\nbefore it is too late!");
   };
   char2._xscale = 100;
   _root.manualSay(char2, "Hurry!  Climb the mountain\nto reach the Cloud Dragon!");
}
function doHeadBob()
{
   var _loc1_ = gDragon.getClip();
   var _loc2_ = gDragon.getLegClip();
   _loc1_._x += Math.sin(gCounter) * 0.5;
   _loc1_._y += Math.sin(gCounter) * 0.2;
   _loc1_._rotation += Math.sin(gCounter) * 0.2;
   _loc2_._rotation += Math.sin(gCounter) * 0.5;
   gDragonContainer._x += Math.sin(gCounter) * 1.5;
   gDragonContainer._y += Math.sin(gCounter) * 2;
   gCounter += 0.1;
}
function init()
{
}
function init2()
{
   char1.avatar.loadPart("item", "wandOfDianthus");
}
function enterFrameEvent()
{
   if(gDoHeadBob)
   {
      doHeadBob();
   }
   gDragon.update();
}
function asteroidShower()
{
   var xBoost = 1.1;
   var yBoost = 1.05;
   gAsteroids = new fx.Asteroids(_root.navBar, 2, gBoxOffset, _root.camera.scene, "externalAssets/lava.swf");
   gAsteroids.allowExplosions(false);
   gAsteroidsClip = gAsteroids.getMC();
   gCameraX = _root.camera._x;
   gCameraY = _root.camera._y;
   gAsteroidsClip.onEnterFrame = function()
   {
      gAsteroids.update((gCameraX - _root.camera._x) * xBoost, (gCameraY - _root.camera._y) * yBoost);
      gCameraX = _root.camera._x;
      gCameraY = _root.camera._y;
   };
}
var baseGround = char._y + 250;
var gravity = 1.5;
var leftLimit = sizeGuide._x;
var rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
var upLimit = sizeGuide._y;
var downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
var roomName = "Mt Fuji";
var roomNo = 459;
var gBoxOffset = 350;
var gAsteroids;
var gAsteroidsClip;
var gCameraX;
var gCameraY;
var gDragon;
var gDragonContainer;
var gDoHeadBob = false;
var gCounter = 0;
startup();
