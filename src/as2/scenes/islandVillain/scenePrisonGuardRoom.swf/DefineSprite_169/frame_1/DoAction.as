function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, 1, 13806194, 4536617, "squint", 69, 1, 1, "sears6", "securityguard1", "securityguard1", 1, 1, 1, "securityguard1");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, 1, 9531729, 0, "squint", 19, 1, 1, "sears1", "securityguard1", "securityguard1", 1, 1, "securityguard1", "securityguard1");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   initialChairsDepth = chair2.getDepth();
   deskPlat.onEnterFrame = deskEF;
   elevatorExit._x = 1360;
   if(char.avatar.checkEvent("villain_day2Start"))
   {
      char1._visible = false;
      char2._visible = false;
      delete char1.onRollOver;
      delete char1.onPress;
      delete char2.onRollOver;
      delete char2.onPress;
   }
   else
   {
      setupFirstDialog();
   }
   setupElevator();
}
function init2()
{
}
function setupFirstDialog()
{
   char1.interaction = "phrase";
   char2.interaction = "phrase";
   char1.talkyText = "Jupiter’s lured in another\nsucker, huh?";
   char2.talkyText = "Lock ‘em up and\nthrow away the key,\nthat’s what I say!";
}
function setupElevator()
{
   elevatorButton.onRollOver = _root.useArrow;
   elevatorButton.onPress = function()
   {
      buttons.gotoAndStop(2);
      startElevator();
      delete this.onRollOver;
      delete this.onPress;
   };
}
function startElevator()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         doors.gotoAndPlay("open");
         arrows.gotoAndStop(2);
         elevatorExit._x = 997;
         delete this.onEnterFrame;
         waitForClose();
      }
   };
}
function waitForClose()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 180)
      {
         doors.gotoAndPlay("close");
         arrows.gotoAndStop(1);
         buttons.gotoAndStop(1);
         elevatorExit._x = 1360;
         setupElevator();
         delete this.onEnterFrame;
      }
   };
}
function deskEF()
{
   if(char.currentHit == deskPlat)
   {
      if(char.getDepth() > chairs.getDepth())
      {
         chairs.swapDepths(char.getDepth() + 1);
      }
   }
   else if(char.currentHit == null && char._y == baseGround)
   {
      if(chairs.getDepth() != initialChairsDepth)
      {
         chairs.swapDepths(initialChairsDepth);
      }
   }
   if(char2.getDepth() < chairs.getDepth())
   {
      chairs.swapDepths(char2.getDepth() - 1);
   }
}
baseGround = 460;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Prison Guard Room";
roomNo = 692;
medallionNum = 1030;
tridentNum = 480;
turpentineNum = 481;
emptySprayerNum = 482;
fullSprayerNum = 483;
shrinkingPotionNum = 484;
crystalKeyNum = 485;
walkieTalkieNum = 486;
diamondDrillNum = 487;
stopWatchNum = 488;
astrolabeNum = 489;
modelShipNum = 490;
paintBrushNum = 491;
goldenCarrotNum = 492;
overrideCodesNum = 493;
var initialChairsDepth;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
