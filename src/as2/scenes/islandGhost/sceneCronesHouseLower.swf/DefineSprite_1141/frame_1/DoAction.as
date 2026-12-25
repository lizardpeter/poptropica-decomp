function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   sharedContent.makeDark();
   sharedContent.darkOverlay.shape.nextFrame();
   sharedContent.darkOveray._alpha = 75;
   if(char.avatar.checkEvent("ghost_stairsBroke"))
   {
      stairs.gotoAndStop("broken");
      bigCrate._x = 650;
      smallCrate._x = 195;
      smallCrate._y = 1630;
      stairs1.id = "nohit";
      stairs3.id = "nohit";
      smallCrate._visible = false;
      smallCrate.id = "nohit";
      boxHit2.id = "nohit";
   }
   else
   {
      smallCrate2._visible = false;
      smallCrate2.id = "nohit";
      boxHit3.id = "nohit";
   }
   if(char.avatar.checkEvent("ghost_removedCloth"))
   {
      cloth._visible = false;
   }
   else
   {
      setupCloth();
   }
}
function init2()
{
}
function setupCloth()
{
   cloth.onRollOver = _root.useArrow;
   cloth.onRelease = function()
   {
      cloth.onEnterFrame = function()
      {
         if(cloth._alpha > 0)
         {
            cloth._alpha -= 3;
         }
         else
         {
            cloth._alpha = 0;
            cloth._visible = false;
            _root.manualSay(char, "It’s only a sewing dummy.\nPhew!");
            char.avatar.completeEvent("ghost_removedCloth");
            delete cloth.onEnterFrame;
         }
      };
   };
}
baseGround = 1630;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Crones House Lower";
roomNo = 554;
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
this.onEnterFrame = function()
{
   if(bigCrate._x < 220)
   {
      bigCrate._x = 220;
   }
   if(bigCrate._x > 2170)
   {
      bigCrate._x = 2170;
   }
   if(smallCrate._x < 195)
   {
      smallCrate._x = 195;
   }
   if(smallCrate._x > 2195)
   {
      smallCrate._x = 2195;
   }
   if(smallCrate2._x < 195)
   {
      smallCrate2._x = 195;
   }
   if(smallCrate2._x > 2195)
   {
      smallCrate2._x = 2195;
   }
   if(char.currentHit == this.stairs1)
   {
      char.ground = baseGround;
      char.currentHit = null;
      stairs1.id = "nohit";
      stairs3.id = "nohit";
      stairs.play();
      char.avatar.completeEvent("ghost_stairsBroke");
   }
   if(smallCrate._y < 1400 && smallCrate._visible)
   {
      bigCrate._x = 429;
   }
};
