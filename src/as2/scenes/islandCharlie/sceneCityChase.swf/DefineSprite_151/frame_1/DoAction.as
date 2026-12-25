function init()
{
   depthMgr = new DepthMgr(this);
   bg.init(this, bgVector, sizeGuide._width, sizeGuide._height);
   objMgr = new ObjectMgr(this, npcMgr.getNpcs(), depthMgr);
   objMgr.procObjects(bg.getClip(0));
   npcMgr.setNpcDepths(depthMgr);
   char._xscale = -char.charScale;
   makeFg();
}
function init2()
{
   delete char.avatar.item.active_obj.action;
   _root.pointer.gotoAndStop("target");
   delete bg.onPress;
   bg.onRelease;
   bg.onRollOver = doTarget;
   panMgr = new PanMgr();
   bg.addEventListener("bgScrolled", mx.utils.Delegate.create(this, bgScrolled));
   npcMgr.addEventListener("gotCharlie", mx.utils.Delegate.create(this, gotCharlie));
   npcMgr.addEventListener("charlieWon", mx.utils.Delegate.create(this, charlieWon));
   npcMgr.setCharHits(bg.getObjects());
   showDialog();
}
function showDialog()
{
   var _loc3_ = this.attachMovie("Dialog", "dialog", this.getNextHighestDepth());
   _loc3_._x = -_root.camera._x + (640 - _loc3_._width) / 2;
   _loc3_._y = -_root.camera._y + (480 - _loc3_._height) / 2;
   var _loc4_ = _loc3_.createEmptyMovieClip("msk", 1);
   _loc4_.swapDepths(_loc3_.btnStart);
   _loc4_.beginFill(0, 100);
   _loc4_.lineTo(_loc3_._width, 0);
   _loc4_.lineTo(_loc3_._width, _loc3_._height);
   _loc4_.lineTo(0, _loc3_._height);
   _loc4_.endFill();
   _loc4_._alpha = 0;
   _loc4_.onRollOver = usePointer;
   _loc3_.btnStart.onRollOver = _root.useArrow;
   _loc3_.btnStart.onRelease = mx.utils.Delegate.create(this, dialogDone);
}
function usePointer()
{
   _root.pointer.gotoAndStop("arrow");
}
function dialogDone()
{
   dialog.removeMovieClip();
   bg.doStart();
   fgScroller.doStart();
   this.onEnterFrame = doUpdate;
   char.sayFunction = startChase;
   _root.takeClick._visible = true;
   _root.manualSay(char, "Come on, Charlie!");
}
function startChase()
{
   delete char.sayFunction;
   npcMgr.doStart();
}
function updatePointer()
{
   this._x = this._parent._xmouse;
   this._y = this._parent._ymouse;
}
function doTarget()
{
   _root.pointer.gotoAndStop("target");
}
function doUpdate()
{
   panMgr.doUpdate();
   objMgr.doUpdate();
   npcMgr.doUpdate();
}
function bgScrolled(e)
{
   objMgr.procObjects(e.clip);
}
function gotCharlie(e)
{
   _root.takeClick._visible = true;
   panMgr.doStop();
   panChar = npcMgr.getCharlie().getChar();
   npcMgr.removeEventListener("gotCharlie", arguments.caller);
   this.timer = 0;
   this.onEnterFrame = waitEnd;
}
function waitEnd()
{
   doUpdate();
   if(timer++ == 63)
   {
      delete this.onEnterFrame;
      _root.popup("Charlie/loseScreen.swf", false, false, true);
   }
}
function doRetry()
{
   char.loadScene("CityChase");
}
function doQuit()
{
   char.loadScene("CornerShop", 900, 730);
}
function charlieWon(e)
{
   _root.takeClick._visible = true;
   npcMgr.removeEventListener("charlieWon", arguments.caller);
   char.avatar.completeEvent("charlie_escapedCrowd");
   panMgr.doStop();
   this.panChar = npcMgr.getCharlie().getChar();
   var _loc4_ = npcMgr.getCharlie().getChar();
   _loc4_.sayFunction = mx.utils.Delegate.create(this, startFade);
   _root.manualSay(_loc4_, "Thanks! I thought they'd\ntear me up like a\nchocolate wrapper.");
}
function startFade()
{
   var _loc4_ = this.attachMovie("Fader", "fader", this.getNextHighestDepth());
   _loc4_._x = -_root.camera._x;
   _loc4_._y = -_root.camera._y;
   var _loc3_ = _loc4_.fld;
   _loc3_._visible = false;
   _loc3_._alpha = 0;
   _loc3_._x = (640 - _loc3_._width) / 2;
   _loc3_._y = (480 - _loc3_._height) / 2;
   var _loc5_ = _loc4_.back;
   _root.convertToBitmap(_loc5_, false);
   _loc5_._alpha = 0;
   _loc5_._x = -20;
   _loc5_._y = -10;
   _loc4_.onEnterFrame = doFade;
}
function doFade()
{
   if(this.back._alpha < 100)
   {
      this.back._alpha += (100 - this.back._alpha) / 4;
      if(Math.abs(this.back._alpha - 100) <= 4)
      {
         this.back._alpha = 100;
         this.fld._visible = true;
      }
   }
   else if(this.fld._alpha < 100)
   {
      this.fld._alpha += (100 - this.fld._alpha) / 4;
      if(Math.abs(this.fld._alpha - 100) <= 4)
      {
         this.fld._alpha = 100;
         this.timer = 0;
      }
   }
   else if(this.timer++ > 30)
   {
      delete this.onEnterFrame;
      this._parent.char.loadScene("CharlieMain", 4800, 2084);
   }
}
function makeFg()
{
   fgScroller = this.attachMovie("ObjectScroller", "fgScroller", depthMgr.getForeDepth());
   var _loc2_ = undefined;
   var _loc4_ = undefined;
   var _loc6_ = [];
   var _loc5_ = new flash.display.BitmapData(lamp0._width, lamp0._height, true, 0);
   _loc5_.draw(lamp0);
   for(var _loc3_ = 0; _loc3_ < 3; _loc3_++)
   {
      _loc4_ = this["lamp" + _loc3_];
      _loc2_ = this.createEmptyMovieClip("lmp" + _loc3_, depthMgr.getForeDepth());
      _loc2_.attachBitmap(_loc5_, 1, null, true);
      _loc2_._x = _loc4_._x;
      _loc2_._y = _loc4_._y;
      _loc4_.swapDepths(_loc2_);
      _loc4_.removeMovieClip();
      _loc2_.swapDepths(depthMgr.getForeDepth());
      _loc6_.push(_loc2_);
   }
   fgScroller.init(_loc6_, sizeGuide._width);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   npcMgr.initNpcs();
   _root.nextFrame();
}
var NUM_LOOPS = 8;
baseGround = 613;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = NUM_LOOPS * Math.round(sizeGuide._width);
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height);
sizeGuide._visible = false;
roomName = "Descriptive Name";
roomNo = 0;
var NPC_COUNT = 4;
var panMgr;
var objMgr;
var fgScroller;
var depthMgr;
_root.navBar._visible = false;
var npcMgr = new NpcMgr(this);
npcMgr.makeNpcs(NPC_COUNT);
