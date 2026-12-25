function init()
{
   _gameWon = false;
   _root.useArrow();
}
function initInstructions()
{
   trace("initInstructions");
   info_mc.onPress = function()
   {
      trace("info_mc.onpress");
      doStart();
   };
}
function doStart()
{
   trace("doStart");
   play();
}
function initGameMine()
{
   trace("[bridgTangramGame] initGame, this:," + this + "," + this.currentFrame);
   _piecesArr = [];
   trace("mcPieces:" + mcPieces);
   for(var prop in mcPieces)
   {
      if(mcPieces[prop] instanceof MovieClip)
      {
         var piece = mcPieces[prop];
         trace("piece:" + piece);
         _piecesArr.push(piece);
         piece.correctLoc = new flash.geom.Point(piece._x,piece._y);
         piece._visible = false;
         piece.onPress = onPieceMouseDown;
         piece.onRelease = piece.onReleaseOutside = onPieceMouseUp;
         piece.onRollOver = hilitePiece;
         piece.onRollOut = unHilitePiece;
      }
   }
   _nextDepth = 1000;
   onEnterFrame = step;
   var b = mcBackDrop.getBounds(this);
   _snapX.push((b.left + b.right) / 2);
   i = 0;
   while(i < 6)
   {
      _snapY.push(b.top + i * b.height / 6 + 1);
      i++;
   }
   mcCoverBtn.onRelease = onBackdropMouseUp;
   mcPieces.play();
}
function initGameWon()
{
   win_mc.close_btn.onRelease = _root.popupClose.btnClose.onRelease;
   _root.camera.scene.bridgeFixed();
}
function hilitePiece()
{
   var glow = new flash.filters.GlowFilter(16737536,0.5,20,20,3,3,true);
   this.filters = [glow];
}
function unHilitePiece()
{
   this.filters = [];
}
function onPieceMouseDown()
{
   _draggingPiece = this;
   _mouseOffset = new flash.geom.Point(_root._xmouse - this._x,_root._ymouse - this._y);
   _draggingPiece.swapDepths(_nextDepth++);
}
function piecesReady()
{
   trace("piecesReady");
   var i = 0;
   while(i < _piecesArr.length)
   {
      var piece = _piecesArr[i];
      piece._visible = true;
      i++;
   }
   trace("_piecesArr:" + _piecesArr + "," + _piecesArr[0]);
}
function onBackdropMouseUp()
{
   dropDraggingPiece();
}
function onPieceMouseUp()
{
   dropDraggingPiece();
}
function dropDraggingPiece()
{
   if(!_gameWon)
   {
      var numCorrect = 0;
      var i = 0;
      while(i < _piecesArr.length)
      {
         var piece = _piecesArr[i];
         var dist = flash.geom.Point.distance(new flash.geom.Point(piece._x,piece._y),piece.correctLoc);
         piece.isCorrect = dist < _snapDistance;
         if(dist < _snapDistance)
         {
            numCorrect++;
         }
         i++;
      }
      var numPiecesNeededToWin = _piecesArr.length;
      if(numCorrect == numPiecesNeededToWin)
      {
         play();
         _gameWon = true;
      }
   }
   if(_draggingPiece.isCorrect)
   {
      _draggingPiece.glowIndex = 0;
      _draggingPiece.glowDir = 2;
      _draggingPiece.onEnterFrame = updateGlow;
   }
   _draggingPiece = null;
}
function updateGlow()
{
   var glow = new flash.filters.GlowFilter(16777011,this.glowIndex / 20,10,10,3,3,false);
   this.filters = [glow];
   this.glowIndex += this.glowDir;
   if(this.glowIndex == 10)
   {
      this.glowDir *= -1;
   }
   if(this.glowIndex == 0)
   {
      delete this.onEnterFrame;
      this.filters = [];
   }
}
function step()
{
   if(_draggingPiece)
   {
      var newX = _root._xmouse - _mouseOffset.x;
      var newY = _root._ymouse - _mouseOffset.y;
      var dist = flash.geom.Point.distance(_draggingPiece.correctLoc,new flash.geom.Point(newX,newY));
      if(dist < _snapDistance)
      {
         newX = _draggingPiece.correctLoc.x;
         newY = _draggingPiece.correctLoc.y;
      }
      _draggingPiece._x = newX;
      _draggingPiece._y = newY;
   }
}
var mcPieces;
var mcCoverBtn;
var mcBackDrop;
var _piecesArr;
var _draggingPiece;
var _mouseOffset;
var _snapX = [];
var _snapY = [];
var _snapDistance = 10;
var _nextDepth;
var _gameWon;
init();
