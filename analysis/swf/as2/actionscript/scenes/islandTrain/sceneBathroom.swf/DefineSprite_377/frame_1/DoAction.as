function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTrain/assets/sharedContent.swf");
}
function loadTrainData(charList)
{
   var _loc3_ = _root.popupBack.getDepth() - 1;
   while(_root.getInstanceAtDepth(_loc3_) != null)
   {
      _loc3_ = _loc3_ - 1;
   }
   var _loc4_ = _root.createEmptyMovieClip("TrainDataClip",_loc3_);
   this.TrainDataClip = _loc4_;
   var loader = new MovieClipLoader();
   loader.addListener(this);
   loader.loadClip("./scenes/islandTrain/assets/trainData.swf",_loc4_);
   this.onLoadInit = function()
   {
      loader.removeListener(this);
      delete loader;
      delete this.onLoadInit;
      TrainDataClip.loadTrainChars(charList);
   };
}
function trainDataLoaded(clueMgr)
{
   this.clueManager = clueMgr;
   _root.nextFrame();
}
function addClue(id)
{
   this.clueManager.addClue(id);
}
function removeClue(id)
{
   this.clueManager.removeClue(id);
}
function clueActive(s)
{
   return this.clueManager.clueActive(s);
}
function clueFound(s)
{
   return this.clueManager.clueFound(s);
}
function loadBackdrop()
{
   createEmptyMovieClip("bdMoving",bd.getDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc1_.onLoadInit = function()
   {
      bdMoving.loadBackdrop();
   };
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandTrain/assets/backdropLoader.swf",bdMoving);
}
function stopTrain()
{
   bdMoving.stopTrain();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   toiletHit._y = -550;
   char1._visible = false;
   setMirrors();
}
function init2()
{
}
function setMirrors()
{
   mirrorClip.mirror = mirror;
   mirrorClip.charMatrix = new flash.geom.Matrix();
   mirrorClip.charBitmap = new flash.display.BitmapData(mirrorMask._width,mirrorMask._height,true,16777215);
   mirrorClip.charMatrix.translate(- mirrorClip._x + 10,- mirrorClip._y - 20);
   mirrorClip.attachBitmap(mirrorClip.charBitmap,1);
   mirrorClip._alpha = 15;
   mirrorClip.setMask(mirrorMask);
   mirrorClip.onEnterFrame = function()
   {
      this.mirror._visible = false;
      this._visible = false;
      this.charBitmap.draw(this._parent,this.charMatrix);
      this.mirror._visible = true;
      this._visible = true;
   };
}
baseGround = 435;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Bathroom Cabin";
roomNo = 491;
timesNum = 330;
lemondeNum = 331;
porterOutfitNum = 332;
suffrageNum = 333;
ticketNum = 334;
keyNum = 335;
grainyNum = 336;
lockPickNum = 337;
transformerSketchNum = 338;
telegramNum = 339;
pencilNum = 340;
scissorsNum = 341;
portersNotepadNum = 342;
transformerNum = 343;
teslasSketchNum = 344;
medalNum = 1021;
loadSharedContent();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
door1_mc.onRollOver = door2_mc.onRollOver = _root.useArrow;
door1_mc.onRelease = door2_mc.onRelease = function()
{
   char.clickClipTarget(clickclip);
   door1_mc.play();
   door2_mc.play();
   if(toiletHit._y <= -550)
   {
      toiletHit._y = 372;
   }
   else
   {
      toiletHit._y = -550;
   }
};
