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
   loadTrainData([Porter,Anthony]);
}
function init()
{
   Porter._xscale *= -1;
   orderPad._visible = orderPage._visible = false;
   if(char.avatar.checkItem(portersNotepadNum) && !char.avatar.checkEvent("train_caughtTesla"))
   {
      Porter._visible = false;
   }
   if(clueFound("PruneJuice"))
   {
      setAnthony();
   }
   else
   {
      Anthony._visible = false;
   }
   setDrink();
}
function init2()
{
}
function startOrderPage()
{
   _root.closePopup();
   _root.takeClick._visible = true;
   _root.manualSay(Porter,"Sorry, but I\'ll have to\ndiscard this order sheet.");
   Porter.sayFunction = function()
   {
      throwOrderPage();
   };
}
function throwOrderPage()
{
   Porter._xscale = Porter.charScale;
   Porter.action("throw");
   orderPage._visible = true;
   orderPage.vx = -5;
   orderPage.vy = 0;
   orderPage.onEnterFrame = moveOrderPage;
}
function moveOrderPage()
{
   this.vy += -0.5;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += (- this.vy) * 2;
   if(this._x < -100)
   {
      delete this.onEnterFrame;
      this._visible = false;
      placeOrderPad();
   }
}
function placeOrderPad()
{
   orderPad._visible = true;
   Porter.clickClipTarget(porterTarget);
   Porter.reachedTargetFunction = function()
   {
      Porter._visible = false;
      char.clickClipTarget(orderTarget);
      orderTarget.targetFunction = function()
      {
         _root.takeClick._visible = false;
         orderPad._visible = false;
         char.avatar.getItem(portersNotepadNum);
         _root.pickedItem = portersNotepadNum;
         _root.popup("getcard.swf");
         getFunction = function()
         {
            delete getFunction;
            _root.manualSay(char,"That order sheet is long\ngone, but maybe an imprint was\nleft on this notepad.");
         };
      };
   };
}
function setAnthony()
{
   Anthony.Static = false;
   Anthony.maxLeft = 1100;
   Anthony.maxRight = 2000;
}
function setDrink()
{
   drink.onRollOver = _root.useArrow;
   drink.onRelease = function()
   {
      _root.manualSay(char,"I\'m not thirsty.");
   };
}
baseGround = 470;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Dining Car";
roomNo = 494;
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
loadBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
