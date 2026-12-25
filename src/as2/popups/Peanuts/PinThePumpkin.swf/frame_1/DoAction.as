function spinPumpkin()
{
   var spinSpeed = 0.1;
   var radius = 70;
   var centerX = pumpkin._x;
   var centerY = pumpkin._y;
   var angle = 0;
   var timeLeft = Math.random() * 60 + 90;
   onEnterFrame = function()
   {
      angle += spinSpeed;
      pumpkin._x = centerX + 2 * radius * Math.cos(angle);
      pumpkin._y = centerY + radius * Math.sin(angle);
      timeLeft--;
      if(timeLeft < 0)
      {
         spinSpeed *= 0.9;
         if(spinSpeed < 0.001)
         {
            allowPlacement();
            delete onEnterFrame;
         }
      }
   };
}
function init()
{
   pinterface.mouth.onPress = dragPiece;
   pinterface.nose.onPress = dragPiece;
   pinterface.leftEye.onPress = dragPiece;
   pinterface.rightEye.onPress = dragPiece;
   pinterface.stem.onPress = dragPiece;
   pinterface.mouth.onRelease = dropPiece;
   pinterface.nose.onRelease = dropPiece;
   pinterface.leftEye.onRelease = dropPiece;
   pinterface.rightEye.onRelease = dropPiece;
   pinterface.stem.onRelease = dropPiece;
   tryAgain.onRollOver = _root.useArrow();
   tryAgain.onPress = function()
   {
      restart();
   };
   spinPumpkin();
   pieceArray.sort(function()
   {
      return Math.round(Math.random());
   });
}
function restart()
{
   pumpkin._y = 246;
   pumpkin._x = 320;
   pumpkin.nose._alpha = 100;
   pumpkin.mouth._alpha = 100;
   pumpkin.leftEye._alpha = 100;
   pumpkin.rightEye._alpha = 100;
   pumpkin.stem._alpha = 100;
   pinterface.mouth._x = pinterface.mouth.initPoint.x;
   pinterface.mouth._y = pinterface.mouth.initPoint.y;
   pinterface.mouth._alpha = 0;
   pinterface.nose._x = pinterface.nose.initPoint.x;
   pinterface.nose._y = pinterface.nose.initPoint.y;
   pinterface.nose._alpha = 0;
   pinterface.leftEye._x = pinterface.leftEye.initPoint.x;
   pinterface.leftEye._y = pinterface.leftEye.initPoint.y;
   pinterface.leftEye._alpha = 0;
   pinterface.rightEye._x = pinterface.rightEye.initPoint.x;
   pinterface.rightEye._y = pinterface.rightEye.initPoint.y;
   pinterface.rightEye._alpha = 0;
   pinterface.stem._x = pinterface.stem.initPoint.x;
   pinterface.stem._y = pinterface.stem.initPoint.y;
   pinterface.stem._alpha = 0;
   pieceArray.sort(function()
   {
      return Math.round(Math.random());
   });
   eyeText._alpha = 100;
   facePointObj = new Object();
   scoreObj = new Object();
   endType._y = 609;
   pieces = 5;
   tryAgain._y = 510;
   spinPumpkin();
}
function dragPiece()
{
   this._x = _root._xmouse;
   this._y = _root._ymouse;
   this.startDrag(true);
   this._alpha = 100;
}
function dropPiece()
{
   this.stopDrag();
   this.onPress = null;
   this._parent._parent.placeMe(this);
}
function placeMe(pin)
{
   validatePlacement(pin);
   pieces--;
   selectPiece();
   if(pieces == 0)
   {
      reveal();
   }
}
function validatePlacement(pin)
{
   var _loc2_ = new flash.geom.Point(pin._x + 320, pin._y + 440);
   scoreObj[pin.id] = getPercentage(distance(_loc2_, facePointObj[pin.id]));
   trace(scoreObj[pin.id]);
}
function getPercentage(distance)
{
   var _loc1_ = 100 - distance;
   if(_loc1_ < 0)
   {
      _loc1_ = 0;
   }
   return _loc1_;
}
function distance(p1, p2) /*: 6 5 4 */
{
   var _loc3_ = undefined;
   var _loc2_ = undefined;
   var _loc1_ = undefined;
   _loc2_ = p2.x - p1.x;
   _loc1_ = p2.y - p1.y;
   _loc3_ = Math.floor(Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_));
   return _loc3_;
}
function reveal() /*: 5 */
{
   caurina.transitions.Tweener.addTween(cover, {time: 0.3, _y: -485, transition: "easeIn", onComplete: function()
   {
      score();
   }});
}
function score()
{
   var _loc3_ = true;
   var _loc1_ = 0;
   for(var _loc2_ in scoreObj)
   {
      trace(scoreObj[_loc2_]);
      _loc1_ += Number(scoreObj[_loc2_]);
   }
   trace(_loc1_);
   percentage = Math.ceil(_loc1_ / 5);
   if(percentage < winRate)
   {
      _loc3_ = false;
   }
   gameOver(_loc3_);
}
function gameOver(winVar) /*: 7 6 */
{
   if(winVar)
   {
      endType.gotoAndStop(1);
      _global.setTimeout(Delegate.create(this, winQuit), 3000);
   }
   else
   {
      endType.gotoAndStop(2);
      _global.setTimeout(Delegate.create(this, loseQuit), 3000);
   }
   endType.percent.text = String(percentage) + "%";
   caurina.transitions.Tweener.addTween(endType, {time: 1.5, _y: 420, transition: "easeInOutElastic"});
}
function loseQuit()
{
   _root.trc(_root.camera.scene.losePinGame);
   _root.camera.scene.losePinGame();
}
function winQuit()
{
   _root.camera.scene.winPinGame();
}
function allowPlacement() /*: 6 */
{
   setPoints();
   pumpkin.nose._alpha = 50;
   pumpkin.mouth._alpha = 50;
   pumpkin.leftEye._alpha = 50;
   pumpkin.rightEye._alpha = 50;
   pumpkin.stem._alpha = 50;
   caurina.transitions.Tweener.addTween(eyeText, {time: 0.5, _alpha: 0});
   caurina.transitions.Tweener.addTween(cover, {time: 1.5, _alpha: 100, onComplete: function()
   {
      _root.pointer._visible = false;
      selectPiece();
   }});
   caurina.transitions.Tweener.addTween(pinterface, {time: 1, _y: 440});
}
function selectPiece()
{
   pieceArray[pieces - 1].onPress();
}
function setPoints()
{
   facePointObj.nose = new flash.geom.Point(pumpkin.nose._x + pumpkin._x, pumpkin.nose._y + pumpkin._y);
   facePointObj.leftEye = new flash.geom.Point(pumpkin.leftEye._x + pumpkin._x, pumpkin.leftEye._y + pumpkin._y);
   facePointObj.rightEye = new flash.geom.Point(pumpkin.rightEye._x + pumpkin._x, pumpkin.rightEye._y + pumpkin._y);
   facePointObj.mouth = new flash.geom.Point(pumpkin.mouth._x + pumpkin._x, pumpkin.mouth._y + pumpkin._y);
   facePointObj.stem = new flash.geom.Point(pumpkin.stem._x + pumpkin._x, pumpkin.stem._y + pumpkin._y);
}
var facePointObj = new Object();
var scoreObj = new Object();
var moves = 10;
var pieces = 5;
var percentage;
var pieceArray = new Array(pinterface.mouth, pinterface.leftEye, pinterface.nose, pinterface.rightEye, pinterface.stem);
var winRate = 80;
init();
