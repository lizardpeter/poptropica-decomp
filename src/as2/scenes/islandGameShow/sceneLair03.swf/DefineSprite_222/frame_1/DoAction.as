function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("gameshow_beatSlidePuzzle4"))
   {
      _root.convertToBitmap(hatch.vectorArt, true);
      openHatch();
   }
   else
   {
      setHatch();
   }
}
function init2()
{
}
function setHatch()
{
   hatchExit._visible = false;
   _root.convertToBitmap(hatch.vectorArt, true);
   computer.onRollOver = _root.useArrow;
   computer.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   computer.targetFunction = function()
   {
      _root.popup("GameShow/floorPuzzle4.swf", true, true);
   };
}
function winPuzzle4()
{
   char.avatar.completeEvent("gameshow_beatSlidePuzzle4");
   computer._visible = false;
   openHatch();
   holmes.init();
   holmes.mouthOffsetY = 50;
   _root.manualSay(holmes, "You’ll turn back if you\nknow what’s good for you.");
   holmes.sayFunction = function()
   {
      holmes.mouthOffsetY = -70;
      _root.manualSay(holmes, "You have no idea what power\nawaits you in my true form!");
      holmes.sayFunction = function()
      {
         holmes.mouthOffsetY = 70;
      };
   };
}
function openHatch()
{
   hatchExit._visible = true;
   hatch.onEnterFrame = function()
   {
      this._rotation -= 2;
      if(this._rotation <= -142)
      {
         this._rotation = -142;
         delete this.onEnterFrame;
      }
   };
}
baseGround = 518;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Holmes Lair 3";
roomNo = 514;
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
_root.makeBitmap(bdVector, this, bd, rightLimit, downLimit, true, 16777215, _root.bdScale);
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
