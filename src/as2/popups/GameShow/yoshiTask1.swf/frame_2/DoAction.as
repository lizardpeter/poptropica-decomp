function startGame()
{
   setupBlocks();
   timer.onEnterFrame = timerEF;
   _root.trc("Start Yoshi 1");
}
function gameOver()
{
   _root.trc("Game Over");
   trace("GAME OVER");
   delete timer.onEnterFrame;
   _root.camera.scene.winTask(1);
}
function timerEF()
{
   time += timerNum;
   var _loc2_ = Math.floor(totalTime - time);
   if(_loc2_ > 59)
   {
      timer.mins.text = "1:";
      if(_loc2_ > 59 && _loc2_ < 70)
      {
         timer.secs.text = "0" + String(_loc2_ - 60);
      }
      else
      {
         timer.secs.text = _loc2_ - 60;
      }
   }
   else
   {
      timer.mins.text = "0:";
      if(_loc2_ >= 0 && _loc2_ < 10)
      {
         timer.secs.text = "0" + String(_loc2_);
      }
      else
      {
         timer.secs.text = _loc2_;
      }
   }
   if(_loc2_ == 0)
   {
      _root.camera.scene.loseTask();
   }
   if(stackedBlocks == 5)
   {
      if(b1.stackOrder == 5 && b1.currentPos == 2)
      {
         if(b2.stackOrder == 4)
         {
            if(b3.stackOrder == 3 && b3.currentPos == 4)
            {
               if(b4.stackOrder == 2 && b4.currentPos == 2)
               {
                  if(b5.stackOrder == 1 && b5.currentPos == 1)
                  {
                     gameOver();
                  }
               }
            }
         }
      }
   }
}
function setupBlocks()
{
   for(var _loc3_ = 1; _loc3_ < 7; _loc3_++)
   {
      _loc2_ = this["b" + _loc3_];
      _loc2_.arrowL._alpha = 0;
      _loc2_.arrowR._alpha = 0;
      _loc2_.hit.onRollOver = onBlockRollOver;
      _loc2_.hit.onRollOut = onBlockRollOut;
      _loc2_.hit.onPress = onBlockPress;
      _loc2_.currentPos = 1;
      _loc2_.stacked = false;
      _loc2_.startX = _loc2_._x;
      _loc2_.startY = _loc2_._y;
      _loc2_.stackOrder = 0;
   }
}
function onBlockPress()
{
   var _loc3_ = this._parent;
   if(_loc3_.arrowR.hitTest(_xmouse + _root._x, _ymouse + _root._y, true))
   {
      if(_loc3_._currentframe == 1 || _loc3_._currentframe == 10 || _loc3_._currentframe == 20 || _loc3_._currentframe == 30)
      {
         _loc3_.play();
         if(_loc3_.currentPos < 4)
         {
            _loc3_.currentPos++;
         }
         else
         {
            _loc3_.currentPos = 1;
         }
      }
   }
   else if(_loc3_.arrowL.hitTest(_xmouse + _root._x, _ymouse + _root._y, true))
   {
      if(_loc3_._currentframe == 1 || _loc3_._currentframe == 10 || _loc3_._currentframe == 20 || _loc3_._currentframe == 30)
      {
         if(_loc3_.currentPos > 1)
         {
            _loc3_.currentPos--;
         }
         else
         {
            _loc3_.currentPos = 4;
            _loc3_.gotoAndStop(39);
         }
         _loc3_.onEnterFrame = rewindEF;
      }
   }
   else if(_loc3_.stacked)
   {
      if(_loc3_.stackOrder == stackedBlocks)
      {
         _loc3_.stacked = false;
         unStackBlock(_loc3_);
      }
   }
   else
   {
      _loc3_.stacked = true;
      stackBlock(_loc3_);
   }
}
function stackBlock(b) /*: 9 1 */
{
   stackedBlocks++;
   b.stackOrder = stackedBlocks;
   var _loc2_ = randRange(295, 325);
   var _loc3_ = 493 - stackedBlocks * 72;
   if(stackedBlocks == 1)
   {
      _loc2_ = 320;
   }
   caurina.transitions.Tweener.addTween(b, {_y: _loc3_, time: 0.5, delay: 0, transition: "easeOutBack"});
   caurina.transitions.Tweener.addTween(b, {_x: _loc2_, time: 0.5, delay: 0, transition: "easeInOutSine"});
   caurina.transitions.Tweener.removeTweens(b.arrowL, "_alpha");
   caurina.transitions.Tweener.removeTweens(b.arrowR, "_alpha");
   b.arrowL._alpha = 0;
   b.arrowR._alpha = 0;
}
function unStackBlock(b) /*: 7 1 */
{
   stackedBlocks--;
   b.stackOrder = 0;
   b.arrowL._alpha = 0;
   b.arrowR._alpha = 0;
   caurina.transitions.Tweener.addTween(b, {_y: b.startY, time: 0.5, delay: 0, transition: "easeInBack"});
   caurina.transitions.Tweener.addTween(b, {_x: b.startX, time: 0.5, delay: 0, transition: "easeInOutSine"});
}
function rewindEF()
{
   var _loc2_ = undefined;
   switch(this.currentPos)
   {
      case 1:
         _loc2_ = 1;
         break;
      case 2:
         _loc2_ = 10;
         break;
      case 3:
         _loc2_ = 20;
         break;
      case 4:
         _loc2_ = 30;
         break;
   }
   if(this._currentframe != _loc2_)
   {
      this.prevFrame();
   }
   else
   {
      delete this.onEnterFrame;
   }
}
function onBlockRollOver() /*: 6 */
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
   if(!this._parent.stacked)
   {
      caurina.transitions.Tweener.addTween(this._parent.arrowL, {_alpha: 100, time: 0.2, transition: "easeInOutSine"});
      caurina.transitions.Tweener.addTween(this._parent.arrowR, {_alpha: 100, time: 0.2, transition: "easeInOutSine"});
      this._parent.swapDepths(100);
   }
}
function onBlockRollOut() /*: 5 */
{
   caurina.transitions.Tweener.addTween(this._parent.arrowL, {_alpha: 0, time: 0.2, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(this._parent.arrowR, {_alpha: 0, time: 0.2, transition: "easeInOutSine"});
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
stop();
instructions.swapDepths(200);
_root.convertToBitmap(bg, false);
var timerNum = 0.03225806451612903;
var time = 0;
var totalTime = 90;
var stackedBlocks = 0;
instructions.startBtn.onPress = function()
{
   this.gotoAndStop(2);
};
instructions.startBtn.onRelease = function() /*: 8 */
{
   this.gotoAndStop(1);
   caurina.transitions.Tweener.addTween(this._parent, {_y: -510, time: 0.5, delay: 0.3, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(timer, {_x: 10, _y: 10, time: 0.5, delay: 0.3, transition: "easeInOutSine", onComplete: startGame});
};
instructions.startBtn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
bg.onRollOver = function()
{
   _root.pointer._visible = true;
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
