function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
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
   var _loc3_ = _root.createEmptyMovieClip("ninjaMenu", _root.getNextHighestDepth());
   _loc3_.loadMovie("scenes/islandJapan/assets/ninjaMenu.swf");
   this.collideManager = new CollisionManager(this);
   collideManager.setChar(this.char);
   sharedContent.setNinja();
   collideManager.doStart();
   for(i = 1; i <= 3; i++)
   {
      btn = this["btn" + i];
      btn.num = i;
      btn.onRollOver = _root.useArrow;
      btn.onRelease = function()
      {
         switch(this.num)
         {
            case 1:
               char.avatar.itemFrame = "ninjaStaff";
               break;
            case 2:
               char.avatar.itemFrame = "ninjaStar";
               break;
            case 3:
               char.avatar.itemFrame = "ninjaBomb";
               break;
         }
         char.avatar.setParts();
      };
   }
}
function init2()
{
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 0;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(1);
