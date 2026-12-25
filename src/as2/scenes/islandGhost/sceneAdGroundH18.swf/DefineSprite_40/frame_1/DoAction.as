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
function init()
{
   if(char.avatar.checkEvent("ghost_turnedToNight"))
   {
      sharedContent.turnToNight();
   }
}
function init2()
{
}
function addTwinkle(px, py, scale) /*: 4 3 2 1 */
{
   twinkle = bg.attachMovie("StarTwinkle", "twinkle" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
   twinkle._x = px;
   twinkle._y = py;
   twinkle._xscale = twinkle._yscale = scale;
   twinkle.t = Math.random() * 6;
   twinkle.onEnterFrame = moveTwinkle;
}
function moveTwinkle()
{
   this.t += 0.1;
   this._rotation += 3;
   this._alpha = 200 * Math.sin(this.t) - 100;
}
baseGround = char._y;
gravity = 1.5;
leftLimit = 0;
rightLimit = 776;
upLimit = 0;
downLimit = 480;
ad = true;
roomName = "Ad Ground Horizontal";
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
_root.makeBackground();
_root.loadSceneChars(0);
