function init()
{
   bitmapWood();
   initPen();
   paperMinY = paper._y - paper._height;
   paperMaxY = paper._y;
   paper._y = paperMinY;
   paper.vy = 0;
   initKanji();
   initGlyphs();
   this.onEnterFrame = showPaper;
}
function initKanji()
{
   kanji._visible = false;
   kanji.stop();
   words.stop();
   strokeMask = kanji.attachMovie("StrokeMask","sMask",1);
   strokeMask.setUser(this);
}
function initGlyphs()
{
   canvas = paper.drawCanvas;
   canvas.glow._visible = false;
   canvas.setUser(this);
   compareObj = new GlyphCompare(kanji);
}
function nextKanji()
{
   if(kanji._currentframe == kanji._totalframes)
   {
      _root.camera.scene.winCalligraphyGame();
   }
   else
   {
      kanji.nextFrame();
      words.nextFrame();
      canvas.doClear();
      this.onEnterFrame = showPaper;
   }
}
function maskDone()
{
   canvas.enableDraw();
}
function paperReady()
{
   kanji.initStrokes();
   kanji._visible = true;
   compareObj.doReset();
   strokeMask.showStroke(kanji.getStroke(0));
}
function strokeDone(stroke)
{
   canvas.disableDraw();
   var _loc1_;
   if(compareObj.compareStroke(stroke) == true)
   {
      strokeMask.hideStroke();
      _loc1_ = compareObj.nextStroke();
      if(_loc1_ != null)
      {
         strokeMask.showStroke(_loc1_);
      }
      else
      {
         kanjiComplete();
      }
   }
   else
   {
      canvas.undoStroke();
      canvas.enableDraw();
   }
}
function kanjiComplete()
{
   var t = 0;
   var mc = canvas.glow;
   mc._alpha = 0;
   mc._visible = true;
   this.onEnterFrame = function()
   {
      t += 0.1;
      mc._alpha = 16 * Math.sin(t);
      if(t >= 3.141592653589793)
      {
         mc._visible = false;
         this.onEnterFrame = hidePaper;
      }
   };
}
function showPaper()
{
   var _loc2_ = paperMaxY - paper._y;
   paper.vy = 0.8 * (paper.vy + _loc2_ / 20);
   paper._y += paper.vy;
   if(paper._y >= paperMaxY)
   {
      paper._y = paperMaxY;
      paper.vy *= -0.5;
      if(Math.abs(paper.vy) < 1)
      {
         delete this.onEnterFrame;
         paper.vy = 0;
         paperReady();
      }
   }
}
function hidePaper()
{
   var _loc2_ = paperMinY - paper._y;
   paper.vy = 0.8 * (paper.vy + _loc2_ / 40);
   paper._y += paper.vy;
   kanji._alpha = 100 * Math.abs(_loc2_ / (paperMaxY - paperMinY));
   if(paper._y <= paperMinY)
   {
      delete this.onEnterFrame;
      paper._y = paperMinY;
      paper.vy = 0;
      kanji._visible = false;
      kanji._alpha = 100;
      nextKanji();
   }
}
function bitmapWood()
{
   var _loc2_ = new flash.display.BitmapData(woodVector._width,woodVector._height,false,0);
   _loc2_.draw(woodVector);
   woodClip = this.createEmptyMovieClip("woodClip",1);
   woodClip.attachBitmap(_loc2_,1,null,true);
   woodClip._x = woodVector._x;
   woodClip._y = woodVector._y;
   woodClip.swapDepths(woodVector);
   woodVector.removeMovieClip();
}
function initPen()
{
   _root.pointer._visible = false;
   pen.onEnterFrame = doPen;
}
function doPen()
{
   this._x = this._parent._xmouse;
   this._y = this._parent._ymouse;
}
var HIDE_TIME = 50;
var paperMinY;
var paperMaxY;
var woodClip;
var canvas;
var compareObj;
var strokeMask;
init();
