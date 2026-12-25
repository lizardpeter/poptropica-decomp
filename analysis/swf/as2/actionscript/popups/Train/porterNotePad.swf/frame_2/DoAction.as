function init()
{
   eraseTarget._visible = false;
   if(!_root.avatar.checkEvent("train_investigatedJuice"))
   {
      if(_root.FunBrain_so.data.usingTrainPencil)
      {
         _root.FunBrain_so.data.usingTrainPencil = false;
         initGame();
      }
      else
      {
         pencil._visible = false;
         hiddenPage._visible = false;
         backClip.onRollOver = _root.useArrow;
         backClip.onRollOut = function()
         {
            _root.pointer.gotoAndStop("arrow");
         };
         backClip.onRollOut();
         backClip.onRelease = function()
         {
            _root.manualSay(_root.char,"Perhaps an imprint was left from\nthe order sheet. If I could just\nfind a way to reveal it...");
            _root.closePopup();
         };
      }
   }
}
function initGame()
{
   frontBitmap = new flash.display.BitmapData(Math.ceil(backClip._width),Math.ceil(backClip._height),true,0);
   frontBitmap.draw(backClip);
   frontClip = this.createEmptyMovieClip("frontClip",1);
   frontClip._x = backClip._x;
   frontClip._y = backClip._y;
   frontClip.attachBitmap(frontBitmap,1,null,true);
   frontClip.swapDepths(pencil);
   redBitmap = new flash.display.BitmapData(frontBitmap.width,frontBitmap.height,false,0);
   redBitmap.copyChannel(frontBitmap,redBitmap.rectangle,origin,ALPHA_CHANNEL,RED_CHANNEL);
   canvas = this.createEmptyMovieClip("canvas",10);
   canvas._visible = false;
   canvas._x = backClip._x;
   canvas._y = backClip._y;
   initChecks();
   this.onMouseDown = startDraw;
   this.onMouseUp = endDraw;
   pencil.onEnterFrame = doPencil;
}
function initChecks()
{
   checkPt = new flash.geom.Point(eraseTarget._x - frontClip._x,eraseTarget._y - frontClip._y);
   checkRect = new flash.geom.Rectangle(checkPt.x,checkPt.y,eraseTarget._width,eraseTarget._height);
}
function startDraw()
{
   canvas.clear();
   canvas.lineStyle(LINE_WIDTH,255);
   lastx = canvas._xmouse;
   lasty = canvas._ymouse;
   canvas.moveTo(lastx,lasty);
   this.onEnterFrame = doDraw;
}
function doDraw()
{
   x = canvas._xmouse;
   y = canvas._ymouse;
   canvas.curveTo(lastx,lasty,(x + lastx) / 2,(y + lasty) / 2);
   redBitmap.draw(canvas);
   frontBitmap.copyChannel(redBitmap,redBitmap.rectangle,origin,RED_CHANNEL,ALPHA_CHANNEL);
   checkWin();
   lastx = x;
   lasty = y;
}
function endDraw()
{
   canvas.curveTo(lastx,lasty,(x + lastx) / 2,(y + lasty) / 2);
   redBitmap.draw(canvas);
   frontBitmap.copyChannel(redBitmap,redBitmap.rectangle,origin,RED_CHANNEL,ALPHA_CHANNEL);
   delete this.onEnterFrame;
}
function checkWin()
{
   var _loc1_ = redBitmap.threshold(redBitmap,checkRect,checkPt,"==",0,0,16711680);
   if(_loc1_ / (checkRect.width * checkRect.height) > 0.85)
   {
      win();
   }
}
function win()
{
   delete this.onEnterFrame;
   delete this.onMouseDown;
   delete this.onMouseUp;
   _root.pointer.gotoAndStop("loading");
   this.wait = 0;
   this.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 60)
      {
         delete this.onEnterFrame;
         _root.avatar.completeEvent("train_investigatedJuice");
         _root.camera.scene.addClue(7);
         _root.manualSay(_root.char,"I need to ask Tesla a few questions,\nbut he won\'t talk to me. Maybe\nthere\'s a clue in his luggage.");
         if(_root.desc == "LuggageCar")
         {
            _root.camera.scene.setClickTrunk();
         }
         _root.closePopup();
      }
   };
}
function doPencil()
{
   this._x = this._parent._xmouse;
   this._y = this._parent._ymouse;
   var _loc2_ = (320 - this._x) / 320;
   this._rotation = 30 * _loc2_;
}
var LINE_WIDTH = 10;
var RED_CHANNEL = 1;
var ALPHA_CHANNEL = 8;
var frontClip;
var frontBitmap;
var redBitmap;
var canvas;
var lastx;
var lasty;
var origin = new flash.geom.Point(0,0);
var checkPt;
var checkRect;
init();
