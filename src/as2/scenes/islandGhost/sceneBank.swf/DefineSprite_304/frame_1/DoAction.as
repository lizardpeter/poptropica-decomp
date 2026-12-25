function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 16703704, 4470824, "casual", "teethGrin2", 1, 1, "girlHair4", "shirtVest1", "tailor", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.isMasked = true;
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("ghost_bankClosed"))
   {
      char1._visible = false;
      tellerWindow.gotoAndStop(tellerWindow._totalframes);
   }
   else
   {
      setTeller();
   }
   setInteractives();
}
function init2()
{
}
function useMoney()
{
   _root.manualSay(char, "Looks like they're closing up.\nBut maybe I can still make a\ndeposit downstairs at the vault.");
}
function setTeller()
{
   char1.setMask(tellerMask);
   char1.avatarStartY -= 45;
   char1.talkHeight = 150;
   char1.interaction = "phrase";
   char1.talkyText = "Sorry, but it’s time I close\nup shop and get home before\nit gets too dark.";
   char1.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "I don’t know what’s scarier\nabout this town, the ghosts\nor the kooks running around\ntrying to find them.");
      char1.sayFunction = function()
      {
         char1.action("salute");
         tellerWindow.play();
      };
   };
}
function closeBank()
{
   _root.takeClick._visible = false;
   char1._visible = false;
   tellerWindow.gotoAndStop(tellerWindow._totalframes);
   char.avatar.completeEvent("ghost_bankClosed");
}
function setInteractives()
{
   atm.onRollOver = _root.useArrow;
   atm.onRelease = function()
   {
      _root.manualSay(char, "I don't have an ATM card.");
   };
   poster.onRollOver = _root.useArrow;
   poster.onRelease = function()
   {
      _root.manualSay(char, "I'm really not interested.");
   };
   var _loc2_ = new Date();
   minutes = _loc2_.getMinutes();
   hours = _loc2_.getHours() + minutes / 60;
   minuteHand._rotation = 360 * (minutes / 60);
   hourHand._rotation = 360 * (hours / 12);
}
baseGround = 610;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hemlock Bank";
roomNo = 548;
detectorNum = 371;
scannerNum = 372;
thermometerNum = 373;
cameraNum = 374;
torchNum = 375;
sardinesNum = 376;
pickaxeNum = 377;
bunsNum = 378;
violinNum = 379;
mugShotNum = 380;
noteNum = 381;
binocularsNum = 382;
keyNum = 384;
saltNum = 385;
moneyNum = 386;
locketNum = 387;
ringNum = 388;
scrapbookNum = 389;
pamphletNum = 390;
photoNum = 391;
medalNum = 1023;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
