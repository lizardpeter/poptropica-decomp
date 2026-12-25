function init()
{
   ptList = [];
   main = this.createEmptyMovieClip("clicker",100);
   main._x = head._x;
   main._y = head._y;
   main.onPress = doDraw;
   main.onRelease = main.onReleaseOutside = endDraw;
   drawPane = main.createEmptyMovieClip("myDraw",1);
   drawPane._x = drawPane._y = 0;
   drawBitmap = new flash.display.BitmapData(head._width,head._height,true,16777215);
   main.attachBitmap(drawBitmap,100,null,true);
   btnClear.onRelease = clearAll;
   initPumpkin();
   initScenePumpkin();
   initCut();
   _root.pointer._visible = false;
   pen.onEnterFrame = follow;
}
function initPumpkin()
{
   fillClip = this.createEmptyMovieClip("myFill",50);
   fillClip._visible = false;
   fillBitmap = new flash.display.BitmapData(drawBitmap.width,drawBitmap.height,true,16777215);
   var _loc2_ = pumpkin.createEmptyMovieClip("fillFilter",1);
   _loc2_.attachBitmap(fillBitmap,1,null,true);
   _loc2_.filters = faceFilters.filters;
   _loc2_.setMask(pumpkin.back);
   frontBitmap = new flash.display.BitmapData(drawBitmap.width,drawBitmap.height,true,16777215);
   frontBitmap.draw(pumpkin.front);
}
function initScenePumpkin()
{
   var _loc3_ = _root.camera.scene.pumpkin;
   var _loc2_ = _loc3_.createEmptyMovieClip("myFilter",1);
   _loc2_.filters = faceFilters.filters;
   _loc2_.attachBitmap(fillBitmap,1,null,true);
   _loc2_.setMask(_loc3_.back);
}
function follow()
{
   this._x = _root._xmouse;
   this._y = _root._ymouse;
   this._rotation = 60 * (240 - this._y) / 240;
   if(this._y < 40)
   {
      _root.pointer._visible = true;
   }
   else
   {
      _root.pointer._visible = false;
   }
}
function initCut()
{
   cutBitmap = new flash.display.BitmapData(drawBitmap.width,drawBitmap.height,true,16777215);
   cutPiece = pumpkin.createEmptyMovieClip("myCut",300);
   cutPiece.attachBitmap(cutBitmap,1,null,true);
   cutPiece._x = 0;
   cutPiece._y = 0;
   cutPiece.filters = cutFilters.filters;
   cutPiece._visible = false;
   cutPiece.animation = pumpkin.createEmptyMovieClip("anim",pumpkin.getNextHighestDepth());
}
function clearAll()
{
   fillBitmap.fillRect(fillBitmap.rectangle,16777215);
   drawBitmap.fillRect(drawBitmap.rectangle,16777215);
}
function doDraw()
{
   if(head.hitTest(this._x + this._xmouse + _root._x,this._y + this._ymouse + _root._y,true) == false)
   {
      return undefined;
   }
   outside = false;
   drawing = true;
   lastx = this._xmouse;
   lasty = this._ymouse;
   dist = 0;
   ptList.length = 0;
   ptList.push([lastx,lasty]);
   drawPane.lineStyle(2,0);
   drawPane.moveTo(lastx,lasty);
   this.onEnterFrame = updateDraw;
}
function endDraw()
{
   if(drawing == false)
   {
      return undefined;
   }
   drawing = false;
   delete main.onEnterFrame;
   drawBitmap.draw(drawPane);
   drawPane.clear();
   drawPointsBitmap(fillClip,ptList,true);
   cutBitmap.fillRect(cutBitmap.rectangle,16777215);
   cutBitmap.draw(fillClip);
   cutBitmap.threshold(fillBitmap,fillBitmap.rectangle,origin,">",16777215);
   animateCut();
}
function finishCut()
{
   cutPiece._visible = true;
   cutPiece.onEnterFrame = doDrop;
   cutPiece.animation.clear();
   drawPoints(fillClip,ptList,true);
   fillBitmap.draw(fillClip);
   fillClip.clear();
}
function animateCut()
{
   cutPiece._x = 0;
   cutPiece._y = 0;
   cutPiece.vy = 0;
   cutInd = 0;
   cutPt = ptList[0];
   cutPiece.animation.lineStyle(2,0);
   cutPiece.animation.moveTo(cutPt[0],cutPt[1]);
   cutPiece.onEnterFrame = doSlice;
}
function doSlice()
{
   var _loc3_;
   var _loc4_ = cutInd + 2;
   var _loc2_ = cutInd + 1;
   while(_loc2_ <= _loc4_)
   {
      if(_loc2_ == ptList.length)
      {
         finishCut();
         return undefined;
      }
      _loc3_ = ptList[_loc2_];
      this.animation.curveTo(cutPt[0],cutPt[1],(_loc3_[0] + cutPt[0]) / 2,(_loc3_[1] + cutPt[1]) / 2);
      cutPt = _loc3_;
      cutInd = _loc2_;
      _loc2_ = _loc2_ + 1;
   }
}
function doDrop()
{
   this._y += this.vy;
   this.vy += 1;
   if(this._y >= 400)
   {
      this._visible = false;
      delete this.onEnterFrame;
   }
}
function updateDraw()
{
   if(head.hitTest(this._x + this._xmouse + _root._x,this._y + this._ymouse + _root._y,true) == false)
   {
      outside = true;
      return undefined;
   }
   var _loc4_;
   var _loc3_;
   var _loc6_;
   var _loc5_;
   if(outside == true)
   {
      outside = false;
      lastx = this._xmouse;
      lasty = this._ymouse;
   }
   else
   {
      _loc4_ = this._xmouse;
      _loc3_ = this._ymouse;
      _loc6_ = _loc4_ - lastx;
      _loc5_ = _loc3_ - lasty;
      if(Math.abs(_loc6_) < 2 && Math.abs(_loc5_) < 2)
      {
         return undefined;
      }
      dist += Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_);
      if(dist > 4)
      {
         dist = 0;
         alph = alph != 100 ? 100 : 0;
         drawPane.lineStyle(2,0,alph);
      }
      ptList.push([_loc4_,_loc3_]);
      drawPane.curveTo(lastx,lasty,(_loc4_ + lastx) / 2,(_loc3_ + lasty) / 2);
      lastx = _loc4_;
      lasty = _loc3_;
   }
}
function intersect(a, b, p1, p2)
{
   var _loc8_ = b[X] - a[X];
   var _loc7_ = b[Y] - a[Y];
   var _loc1_ = (_loc8_ * (p1[Y] - a[Y]) - _loc7_ * (p1[X] - a[X])) / (_loc7_ * (p2[X] - p1[X]) - _loc8_ * (p2[Y] - p1[Y]));
   if(_loc1_ <= 0 || _loc1_ > 1)
   {
      return false;
   }
   var _loc6_ = p2[X] * _loc1_ + (1 - _loc1_) * p1[X];
   if((a[X] - _loc6_) * (b[X] - _loc6_) > 0)
   {
      return false;
   }
   b[X] = _loc6_;
   b[Y] = p2[Y] * _loc1_ + (1 - _loc1_) * p2[Y];
   return true;
}
function drawPointsBitmap(mc, list, fill)
{
   var _loc1_ = list[0];
   var _loc3_;
   var _loc5_ = list.length;
   if(fill == true)
   {
      mc.beginBitmapFill(frontBitmap);
   }
   mc.moveTo(_loc1_[0],_loc1_[1]);
   var _loc2_ = 1;
   while(_loc2_ < _loc5_)
   {
      _loc3_ = list[_loc2_];
      mc.curveTo(_loc1_[0],_loc1_[1],(_loc3_[0] + _loc1_[0]) / 2,(_loc3_[1] + _loc1_[1]) / 2);
      _loc1_ = _loc3_;
      _loc2_ = _loc2_ + 1;
   }
   if(fill == true)
   {
      mc.endFill();
   }
}
function drawPoints(mc, list, fill)
{
   var _loc1_ = list[0];
   var _loc3_;
   var _loc5_ = list.length;
   if(fill == true)
   {
      mc.beginFill(0,100);
   }
   mc.moveTo(_loc1_[0],_loc1_[1]);
   var _loc2_ = 1;
   while(_loc2_ < _loc5_)
   {
      _loc3_ = list[_loc2_];
      mc.curveTo(_loc1_[0],_loc1_[1],(_loc3_[0] + _loc1_[0]) / 2,(_loc3_[1] + _loc1_[1]) / 2);
      _loc1_ = _loc3_;
      _loc2_ = _loc2_ + 1;
   }
   if(fill == true)
   {
      mc.endFill();
   }
}
var X = 0;
var Y = 1;
var lastx;
var lasty;
var main;
var drawBitmap;
var drawPane;
var fillBitmap;
var fillClip;
var ptList;
var drawing;
var outside;
var cutBitmap;
var frontBitmap;
var cutPiece;
var cutPt;
var cutInd;
var dist;
var alph = 100;
var origin = new flash.geom.Point(0,0);
init();
