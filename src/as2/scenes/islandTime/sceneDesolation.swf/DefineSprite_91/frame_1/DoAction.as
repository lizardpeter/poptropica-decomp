function init()
{
   if(char.avatar.checkItem(33))
   {
      char1.interaction = "phrase";
      char1.talkyText = "Return to me when the\npast has been restored.";
   }
   else
   {
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char1.interaction = "phrase";
            char1.talkyText = "Return to me when the\npast has been restored.";
            char.avatar.getItem(33);
            _root.pickedItem = 33;
            _root.popup("getcard.swf");
            _root.navBar.btnTime._visible = true;
            char1.sayFunction = null;
         };
         char1.chatFunction3 = null;
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "random");
   char1.createBackPlayer();
   char1.avatar.hairColor = 15658734;
   char1.avatar.facialFrame = 1;
   char1.avatar.packFrame = "sticks";
   char1.avatar.itemFrame = "oldExplorer";
   char1.avatar.marksFrame = "wrinkles";
   char1.avatar.mouthFrame = 2;
   char1.avatar.overpantsFrame = "stains";
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
baseGround = 670;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2000;
upLimit = 0;
downLimit = 700;
roomName = "Future Desolation";
roomNo = 42;
hasItems = false;
numShapes = 10;
spacing = rightLimit / (numShapes - 1);
shapeX = 0;
shapeCount = 0;
bgVector.fg.swapDepths(100000);
btnSign.onRollOver = _root.useArrow;
btnSign.onPress = function()
{
   _root.popup("timesign.swf", true);
};
while(shapeX < rightLimit)
{
   shapeCount++;
   shape = bdVector.shapeBack.duplicateMovieClip("shape" + shapeCount, shapeCount);
   shape.gotoAndStop(Math.ceil(Math.random() * shape._totalframes));
   shape._x = shapeX;
   shape._y += Math.random() * 70 - 35;
   shape._rotation = Math.random() * 30 - 15;
   shape._xscale = shape._yscale += Math.random() * 40 - 20;
   if(Math.random() < 0.5)
   {
      shape._xscale *= -1;
   }
   shapeX += Math.random() * spacing / 2 + spacing / 2;
}
for(shapeX = 0; shapeX < rightLimit; shapeX += Math.random() * spacing / 2 + spacing / 2)
{
   shapeCount++;
   shape = bgVector.shapeFront.duplicateMovieClip("shape" + shapeCount, shapeCount);
   shape.gotoAndStop(Math.ceil(Math.random() * shape._totalframes));
   shape._x = shapeX;
   shape._y += Math.random() * 100 - 50;
   shape._rotation = Math.random() * 30 - 15;
   shape._xscale = shape._yscale += Math.random() * 40 - 20;
   if(Math.random() < 0.5)
   {
      shape._xscale *= -1;
   }
}
_root.makeBackground();
_root.makeBackdrop();
var trans = new flash.geom.Transform(bg);
var trans2 = new flash.geom.Transform(smoke);
var trans3 = new flash.geom.Transform(bd);
redOffset = Math.random() * 170 - 100;
greenOffset = 0;
blueOffset = 0;
var newColorTransform = new flash.geom.ColorTransform(1, 1, 1, 1, redOffset, greenOffset, blueOffset, 0);
trans.colorTransform = newColorTransform;
trans2.colorTransform = newColorTransform;
trans3.colorTransform = newColorTransform;
ashDepth = 5000;
ashWait = 0;
createEmptyMovieClip("ashFall", this.getNextHighestDepth());
ashFall.onEnterFrame = function()
{
   ashWait++;
   if(ashWait > 6)
   {
      ashWait = 0;
      ashDepth++;
      ash = this.attachMovie("Snow", "snow" + ashDepth, ashDepth);
      setColor = new Color(ash);
      setColor.setRGB(0);
      ash._x = -_root.camera._x;
      ash._y = -_root.camera._y + Math.random() * stageHeight;
      ash.velX = Math.random() * 2 + 4;
      ash.velY = Math.random() * 4 - 2;
      ash._xscale = Math.random() * 30 + 30;
      ash._yscale = Math.random() * 30 + 30;
      ash._rotation = Math.random() * 360;
      ash.onEnterFrame = function()
      {
         this._x += this.velX;
         this._y += this.velY;
         if(this._x > -_root.camera._x + stageWidth)
         {
            this.removeMovieClip();
         }
      };
   }
};
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
