function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init() /*: 4 */
{
   bottomExit.desc = ["LighthouseInterior", 1683, 3377];
   bottomExit.labelText = "ENTER";
   bottomExit.angle = 360;
   topExit.desc = ["LighthouseInterior", 1518, 1083];
   topExit.labelText = "ENTER";
   topExit.angle = 360;
   boatExit.desc = ["Boat", 0, 0];
   boatExit.labelText = "RETURN TO BOAT";
   boatExit.angle = 360;
   boatExit.targetFunction = bottomExit.targetFunction = function()
   {
      var _loc3_ = _root.camera.scene.char.avatar.FunBrain_so;
      _loc3_.data.ghost_boatSceneX = 324;
      _loc3_.data.ghost_boatSceneY = 1000;
      _loc3_.data.ghost_boatSceneRotation = 74;
      char.exitRoom(this);
   };
   if(char.avatar.checkItem(torchNum) == true)
   {
      torchItem._visible = false;
   }
   else
   {
      torchItem.onRollOver = _root.useArrow;
      torchItem.item = torchNum;
      torchItem.id = "hit";
      torchItem.funcName = "itemHit";
      torchItem.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
}
function init2()
{
   spotlightClick.onRelease = function()
   {
      char.clickClipTarget(spotlightClick);
   };
   spotlightClick.targetFunction = doSpotlight;
   spotlightClick.onRollOver = _root.useArrow;
}
function doSpotlight()
{
   _root.camera.scene.char.avatar.FunBrain_so.data.ghost_inLightHouse = true;
   char.loadScene("Boat");
}
baseGround = 2200;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Lighthouse Exterior";
roomNo = 555;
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
_root.loadSceneChars(0);
