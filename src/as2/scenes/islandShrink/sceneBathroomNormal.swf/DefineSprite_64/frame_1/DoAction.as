function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16750899, 16750899, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1);
   char1.avatar.nextFrame();
   char1._xscale = char1._yscale = char1.charScale = 70;
   delete char1.onRollOver;
   delete char1.onPress;
   char1._xscale *= -1;
   _root.nextFrame();
}
function init()
{
   if(char.avatar.FunBrain_so.data.ShrinkCatInBathroom)
   {
      setCat();
   }
   else
   {
      char1._visible = false;
   }
}
function init2()
{
}
function setCat()
{
   createEmptyMovieClip("catCheck", getNextHighestDepth());
   catCheck.onEnterFrame = function()
   {
      if(Math.abs(char._x - char1._x) < 200)
      {
         delete this.onEnterFrame;
         moveCat();
      }
   };
}
function moveCat()
{
   char1.canRun = true;
   char1.clickClipTarget(doorExit);
   char1.reachedTargetFunction = function()
   {
      char1._visible = false;
      delete char1.onEnterFrame;
   };
   char.avatar.completeEvent("shrink_chasedCat");
}
baseGround = 480;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bathroom Normal";
roomNo = 472;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
char1.isCreature = true;
_root.loadSceneChars(1);
