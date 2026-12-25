function init()
{
   hasMoved = false;
   board.init(this);
   comp = new HareAI(board);
   curTurn = myTurn = 0;
   myUnit = Board.HARE;
   initClicks();
   disableClicks();
   instructions.btnStart.onRelease = function()
   {
      instructions._visible = false;
      doTurn();
   };
}
function initClicks()
{
   function regPointer()
   {
      if(curTurn == myTurn)
      {
         _root.pointer.gotoAndStop("arrow");
      }
      else
      {
         _root.pointer.gotoAndStop("loading");
      }
   }
   board.f0.onPress = board.f1.onPress = board.f2.onPress = noFunc;
   var _loc4_ = board.getSpaces();
   var _loc3_ = undefined;
   for(var _loc2_ = _loc4_.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc3_ = _loc4_[_loc2_];
      _loc3_.onRelease = clickSpace;
      _loc3_.onRollOut = regPointer;
      _loc3_.onRollOver = _root.useArrow;
   }
}
function doAI()
{
   var _loc1_ = comp.findBest();
   board.tryMove(_loc1_[0], _loc1_[1]);
   animPiece(_loc1_[0], _loc1_[1]);
}
function doTurn()
{
   if(curTurn != myTurn)
   {
      disableClicks();
      _root.pointer.gotoAndStop("loading");
      doAI();
      curSpace = null;
   }
   else
   {
      _root.pointer.gotoAndStop("arrow");
      enableClicks();
      selSpace(board.hare.loc);
   }
}
function endTurn()
{
   var _loc2_ = board.checkWin();
   if(_loc2_ == 0)
   {
      curTurn = (curTurn + 1) % 2;
      doTurn();
   }
   else if(_loc2_ == Board.HARE)
   {
      this.wait = 0;
      this.onEnterFrame = waitWin;
   }
   else
   {
      this.wait = 0;
      this.onEnterFrame = waitLose;
   }
}
function waitWin()
{
   if(++this.wait >= 20)
   {
      delete this.onEnterFrame;
      _root.camera.scene.doGameWin();
   }
}
function waitLose()
{
   if(++this.wait >= 20)
   {
      delete this.onEnterFrame;
      _root.camera.scene.doGameLose();
   }
}
function clickSpace()
{
   if(this.team == myUnit)
   {
      selSpace(this);
   }
   else if(this.team == Board.EMPTY)
   {
      if(curSpace == null)
      {
         return;
      }
      if(board.tryMove(curSpace, this) == true)
      {
         animPiece(curSpace, this);
      }
      else
      {
      }
   }
   else
   {
   }
}
function animPiece(st, end)
{
   end.piece = st.piece;
   end.piece.loc = end;
   st.piece = null;
   curStart = st;
   curEnd = end;
   anim_t = 0;
   end.piece.onEnterFrame = doAnimate;
}
function doAnimate()
{
   var _loc5_ = curEnd._x - curStart._x;
   var _loc4_ = curEnd._y - curStart._y;
   var _loc2_ = board[this._name + "_shadow"];
   var _loc3_ = Math.sin(anim_t * 3.141592653589793);
   anim_t += 0.04;
   if(anim_t < 1)
   {
      this._x = (1 - anim_t) * curStart._x + anim_t * curEnd._x;
      this._y = (1 - anim_t) * curStart._y + anim_t * curEnd._y;
      this._xscale = this._yscale = 100 + 36 * _loc3_;
      _loc2_._x = this._x + 100 * sun_x * _loc3_;
      _loc2_._y = this._y + 100 * sun_y * _loc3_;
      _loc2_._alpha = 100 - 30 * _loc3_;
   }
   else
   {
      this._x = curEnd._x;
      this._y = curEnd._y;
      this._xscale = this._yscale = 100;
      _loc2_._x = this._x;
      _loc2_._y = this._y;
      delete this.onEnterFrame;
      endTurn();
   }
}
function selSpace(s)
{
   this.curSpace = s;
}
function enableClicks()
{
   delete board.onPress;
}
function disableClicks()
{
   board.onPress = noFunc;
}
function noFunc()
{
}
var curSpace;
var curTurn;
var myTurn;
var myUnit;
var comp;
var sun_x = 0.42577929156507266;
var sun_y = 0.9048270524660196;
var curStart;
var curEnd;
var anim_t;
init();
