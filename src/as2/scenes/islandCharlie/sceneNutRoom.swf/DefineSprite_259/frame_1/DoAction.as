function init()
{
   initNutPile();
   nutRoom.init(this);
   exitMaze.desc = ["MazeLoop", 1130, 384];
   exitMaze.angle = 360;
   exitMaze.labelText = "ENTER";
}
function init2()
{
   nutRoom.init2();
   if(char._x > char3._x)
   {
      char3._xscale = -char3.charScale;
   }
   char3.interaction = "phrase";
   char3.talkyText = "These squirrels are specially\ntrained for getting the nuts\nout of walnuts.";
   if(Math.abs(char._x - char3._x) < 320)
   {
      _root.takeClick._visible = true;
      char3.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
      };
      _root.manualSay(char3, char3.talkyText);
   }
}
function initNutPile()
{
   var _loc3_ = new flash.display.BitmapData(nutPile._width, nutPile._height, true, 0);
   _loc3_.draw(nutPile);
   var _loc2_ = this.createEmptyMovieClip("tempNuts", this.getNextHighestDepth());
   _loc2_.attachBitmap(_loc3_, 1, null, true);
   _loc2_._x = nutPile._x;
   _loc2_._y = nutPile._y;
   _loc2_.swapDepths(nutPile);
   nutPile.removeMovieClip();
   _loc2_._name = "nutPile";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 10719620, "open", "wkmrveruca01", "mthbonsaiwoman", 1, "wkmrveruca01", "mtrich01", "mtrich01", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, 1, 13806194, 10701575, "casual", "mthfemwar", "astroprincess", 1, "wkveruca01", "wkveruca01", "wkveruca01", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 7829367, "open", "wkwonka", "wkwonka", 1, "wkwonka", "wkwonka", "wkwonka", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3.isMasked = true;
   _root.nextFrame();
}
baseGround = 700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Nut Room";
roomNo = 726;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(3);
