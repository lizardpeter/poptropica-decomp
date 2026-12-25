function init()
{
   initPieces();
   mixPieces();
}
function initPieces()
{
   pieces = new Array();
   var _loc3_ = 0;
   var _loc2_ = this["p" + _loc3_];
   var _loc4_;
   while(_loc2_ != null)
   {
      pieces[_loc3_] = _loc2_;
      _loc2_.id = _loc3_;
      if(_loc4_ != null)
      {
         _loc2_.dx = _loc2_._x - _loc4_._x;
      }
      _loc2_.onPress = selPiece;
      _loc2_.onRelease = _loc2_.onReleaseOutside = dropPiece;
      _loc3_ = _loc3_ + 1;
      _loc4_ = _loc2_;
      _loc2_ = this["p" + _loc3_];
   }
}
function selPiece()
{
   curLeft = leftSide(this);
   curRight = rightSide(this);
   var _loc2_ = curLeft.id;
   while(_loc2_ <= curRight.id)
   {
      pieces[_loc2_].swapDepths(depth++);
      _loc2_ = _loc2_ + 1;
   }
   this.startDrag(true);
   this.onEnterFrame = doDrag;
}
function dropPiece()
{
   delete this.onEnterFrame;
   this.stopDrag();
   updateSegs(this);
   var _loc2_ = curLeft.id - 1;
   if(_loc2_ >= 0)
   {
      if(tryConnect(pieces[_loc2_],curLeft))
      {
         curLeft = leftSide(pieces[_loc2_]);
      }
   }
   _loc2_ = curRight.id + 1;
   if(_loc2_ < pieces.length)
   {
      if(tryConnect(curRight,pieces[_loc2_]))
      {
         curRight = rightSide(pieces[_loc2_]);
      }
   }
   tweenSegs(this);
   if(curLeft.id == 0 && curRight.id == pieces.length - 1)
   {
      doWin();
   }
}
function tryConnect(left, right)
{
   var _loc4_ = right._x - left._x;
   var _loc3_ = right._y - left._y;
   if(Math.abs(_loc3_) > right._height / 2)
   {
      return false;
   }
   if(Math.abs(_loc4_ - right.dx) > 10)
   {
      return false;
   }
   left.right = right;
   right.left = left;
   return true;
}
function doDrag()
{
   if(Math.abs(this._rotation) < 1)
   {
      this._rotation = 0;
   }
   else
   {
      this._rotation -= this._rotation / 4;
   }
   updateSegs(this);
}
function updateSegs(me)
{
   var _loc2_ = me;
   var _loc1_ = me.left;
   while(_loc1_ != null)
   {
      _loc1_._x = _loc2_._x - _loc2_.dx;
      _loc1_._y = _loc2_._y;
      _loc2_ = _loc1_;
      _loc1_ = _loc1_.left;
   }
   _loc2_ = me;
   _loc1_ = me.right;
   while(_loc1_ != null)
   {
      _loc1_._x = _loc2_._x + _loc1_.dx;
      _loc1_._y = _loc2_._y;
      _loc2_ = _loc1_;
      _loc1_ = _loc1_.right;
   }
}
function mixPieces()
{
   var _loc2_;
   var _loc1_ = 0;
   while(_loc1_ < pieces.length)
   {
      _loc2_ = pieces[_loc1_];
      _loc2_._x = stageWidth * Math.random();
      _loc2_._y = stageHeight * Math.random();
      _loc2_._rotation = -60 + 120 * Math.random();
      _loc1_ = _loc1_ + 1;
   }
}
function doWin()
{
   if(_root.popupBack.btnClose._visible)
   {
      _root.popupBack.btnClose._visible = false;
      _root.pointer.gotoAndStop("loading");
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 90)
         {
            delete onEnterFrame;
            _root.camera.scene.doGameWin();
         }
      };
   }
}
function align()
{
   var _loc3_ = this.gx - this._x;
   var _loc2_ = this.gy - this._y;
   this._x += _loc3_ / 4;
   this._y += _loc2_ / 4;
   this._rotation -= this._rotation / 8;
   if(Math.abs(_loc3_) < 1 && Math.abs(_loc2_) < 1 && Math.abs(this._rotation) < 1)
   {
      this._rotation = 0;
      this._x = this.gx;
      this._y = this.gy;
      delete this.onEnterFrame;
   }
}
function tweenSegs(me)
{
   me.gx = me._x;
   me.gy = me._y;
   var _loc2_ = me;
   var _loc1_ = me.left;
   while(_loc1_ != null)
   {
      _loc1_.gx = _loc2_.gx - _loc2_.dx;
      _loc1_.gy = _loc2_.gy;
      _loc1_.onEnterFrame = align;
      _loc2_ = _loc1_;
      _loc1_ = _loc1_.left;
   }
   _loc2_ = me;
   _loc1_ = me.right;
   while(_loc1_ != null)
   {
      _loc1_.gx = _loc2_.gx + _loc1_.dx;
      _loc1_.gy = _loc2_.gy;
      _loc1_.onEnterFrame = align;
      _loc2_ = _loc1_;
      _loc1_ = _loc1_.right;
   }
}
function leftSide(mc)
{
   var _loc2_ = mc;
   var _loc1_ = mc.left;
   while(_loc1_ != null)
   {
      _loc2_ = _loc1_;
      _loc1_ = _loc1_.left;
   }
   return _loc2_;
}
function rightSide(mc)
{
   var _loc2_ = mc;
   var _loc1_ = mc.right;
   while(_loc1_ != null)
   {
      _loc2_ = _loc1_;
      _loc1_ = _loc1_.right;
   }
   return _loc2_;
}
var pieces;
var curLeft;
var curRight;
var depth = 10;
init();
