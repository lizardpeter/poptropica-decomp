function init()
{
   riverCtrl.init();
}
function init2()
{
   var _loc3_ = this.attachMovie("Dialog", "dialog", this.getNextHighestDepth());
   _loc3_._x = -_root.camera._x;
   _loc3_._y = -_root.camera._y;
   _loc3_.back.onRollOver = doArrow;
   _loc3_.back.onRelease = empty;
   _loc3_.btnStart.onRollOver = _root.useArrow;
   _loc3_.btnStart.onRelease = dialogDone;
   _root.trc(_loc3_._x);
}
function empty()
{
}
function doArrow()
{
   _root.pointer.gotoAndStop("arrow");
}
function dialogDone()
{
   this._parent.removeMovieClip();
   riverCtrl.doStart();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 15854560, 14865262, "open", "wkcharlie", "bags", 1, "wkcharlie", "wkcharlie", "wkcharlie", 1, 1, "wkcharlie", 1);
   char1.avatar.nextFrame();
   riverCtrl = this.attachMovie("RiverCtrl", "riverCtrl", this.getNextHighestDepth());
   riverCtrl.preInit(this);
   _root.nextFrame();
}
gravity = 1.5;
leftLimit = 0;
rightLimit = bg._width * (RiverCtrl.MaxScrolls + 1);
upLimit = 0;
downLimit = 496;
baseGround = 700;
sizeGuide._visible = false;
roomName = "River Chase";
roomNo = 0;
_root.navBar._visible = false;
_root.loadSceneChars(1);
var riverCtrl;
