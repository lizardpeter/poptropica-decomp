function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
}
function init2()
{
}
function ninjaMenuLoaded()
{
   initSpears();
}
function initSpears()
{
   var _loc3_ = 0;
   var _loc2_ = this["spear" + _loc3_];
   while(_loc2_ != null)
   {
      _loc2_.init();
      hitManager.addHit(_loc2_);
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["spear" + _loc3_];
   }
}
baseGround = 7012;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fortress Cliff";
roomNo = 453;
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
medalNum = 1019;
collisionOrientation = 2;
_root.loadSceneChars(0);
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
