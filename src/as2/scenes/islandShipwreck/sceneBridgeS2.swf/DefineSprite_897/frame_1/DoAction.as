function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 15455166, 10066329, "open", 14, "SRboomer", 1, "SRboomer", "Glighthouse", "eiffel", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   _root.convertToBitmap(steamShip2.ship, true);
   _root.convertToBitmap(steamShip.ship, true);
   _root.convertToBitmap(battleShip.ship, true);
   _root.convertToBitmap(vikingShip.ship, true);
   _root.convertToBitmap(vikingShip.shields, true);
   _root.convertToBitmap(monitors.box, true);
   _root.convertToBitmap(toggles1.box, true);
   _root.convertToBitmap(toggles2.box, true);
   _root.convertToBitmap(toggles3.box, true);
   _root.convertToBitmap(doorControl.box, true);
   sharedContent.makeWater(920, water);
   char1.interaction = "phrase";
   char1.talkyText = "Our cruise director, Starbuck,\nis trapped in the ballroom below.";
   steamShip2.onRollOver = function()
   {
      _root.useArrow();
   };
   steamShip2.onPress = function()
   {
      steamShip2.play();
   };
   steamShip.onRollOver = function()
   {
      _root.useArrow();
   };
   steamShip.onPress = function()
   {
      steamShip.play();
   };
   battleShip.onRollOver = function()
   {
      _root.useArrow();
   };
   battleShip.onPress = function()
   {
      battleShip.play();
   };
   vikingShip.onRollOver = function()
   {
      _root.useArrow();
   };
   vikingShip.onPress = function()
   {
      vikingShip.oars.play();
   };
   bobble.onRollOver = function()
   {
      _root.useArrow();
   };
   bobble.onPress = function()
   {
      bobble.play();
   };
   toggles.onRollOver = function()
   {
      _root.useArrow();
   };
   toggles.onPress = function()
   {
      toggles.Toggle();
   };
   toggles2.onRollOver = function()
   {
      _root.useArrow();
   };
   toggles2.onPress = function()
   {
      toggles2.Toggle();
   };
   toggles3.onRollOver = function()
   {
      _root.useArrow();
   };
   toggles3.onPress = function()
   {
      toggles3.Toggle();
   };
}
function init2()
{
   jet2.FireJet();
   doorControl.control.light._alpha = 100;
   doorControl.control.gotoAndStop(50);
}
function ShutterShip()
{
   if(!shuttered)
   {
      _root.takeClick._visible = true;
      FullScreen.shake(true, _root.camera.scene, [-10, 10], 0.05, false);
      bobble.play();
      if(!jetsFiring)
      {
         jet.FireJet();
      }
      _global.setTimeout(Delegate.create(this, StopShake), 800);
      _global.setTimeout(Delegate.create(this, StopJet), 1400);
   }
}
function StopJet()
{
   jet.StopJet();
}
function StopShake()
{
   panChar = char1;
   _root.manualSay(char1, "Careful!\nWe're in enough trouble as it is!");
   char1.sayFunction = function()
   {
      panChar = char;
      delete char1.sayFunction;
      _root.takeClick._visible = false;
   };
   FullScreen.shake(false, _root.camera.scene);
}
baseGround = 1250;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bridge Stage 2";
roomNo = 577;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
var toggled = 0;
var shuttered = false;
var jetsFiring = false;
