function startGame()
{
   setupEgg();
   timer.onEnterFrame = timerEF;
}
function gameOver()
{
   egg._rotation = 0;
   _root.camera.scene.winTask(2);
   _root.trc("GAMEs over");
   egg.char.action("score");
   delete timer.onEnterFrame;
   delete egg.hit.onRelease;
   killEgg();
}
function setupEgg()
{
   egg.hit.onRollOver = function()
   {
      _root.pointer._visible = false;
      crosshairs._visible = true;
   };
   egg.hit.onRelease = function()
   {
      clicks++;
      if(clicks % numClicksToPlay == 0)
      {
         egg.cracks.nextFrame();
         numClicksToPlay = randRange(2, 5);
         clicks = 0;
      }
      egg._rotation = randRange2(-2, 2);
   };
   crosshairs.onEnterFrame = function()
   {
      crosshairs._x = _xmouse;
      crosshairs._y = _ymouse;
   };
}
function killEgg()
{
   delete egg.hit.onRollOver;
   delete crosshairs.onEnterFrame;
   crosshairs._visible = false;
   _root.pointer._visible = true;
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
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
function randRange2(min, max)
{
   var _loc1_ = Math.random() * (max - min + 1) + min;
   return _loc1_;
}
stop();
_root.convertToBitmap(bg, false);
egg._alpha = 100;
nest._alpha = 100;
var timerNum = 0.03225806451612903;
var time = 0;
var totalTime = 40;
var clicks = 0;
var numClicksToPlay = 2;
instructions.startBtn.onPress = function()
{
   this.gotoAndStop(2);
};
instructions.startBtn.onRelease = function() /*: 8 */
{
   this.gotoAndStop(1);
   caurina.transitions.Tweener.addTween(this._parent, {_y: -210, time: 0.5, delay: 0.3, transition: "easeInOutSine"});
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
   crosshairs._visible = false;
};
