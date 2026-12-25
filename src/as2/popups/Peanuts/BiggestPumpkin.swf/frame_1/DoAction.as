function init()
{
   resetPumpkins();
   showMessage("start");
   disablePumpkins();
   gameTimer.addEventListener("TimesUp", mx.utils.Delegate.create(this, TimesUpEvent));
   _global.setTimeout(mx.utils.Delegate.create(this, startTimerTimer), 3000);
   bgHit.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
}
function startTimerTimer()
{
   gameTimer.startTimer();
}
function TimesUpEvent()
{
   lucy.gotoAndStop("angry");
   showMessage("timeOut");
   _global.setTimeout(mx.utils.Delegate.create(this, closeGame), 4000);
}
function closeGame()
{
   _root.popupClose.btnClose.onRelease();
}
function resetPumpkins()
{
   pumpkinWeightArray.sort(function()
   {
      return Math.round(Math.random());
   });
   for(var _loc2_ = 0; _loc2_ < 8; _loc2_++)
   {
      this["pumpkin" + (_loc2_ + 1)].resetPumpkin(pumpkinWeightArray[_loc2_]);
   }
   lucy.gotoAndStop("wait");
   scale.reset();
   if(!firstRound)
   {
      for(_loc2_ = 1; _loc2_ < 9; _loc2_++)
      {
         this["pumpkin" + _loc2_]._y -= 10 + random(60);
         makePuff(this["pumpkin" + _loc2_], true);
      }
   }
}
function placePumpkin(pumpkin)
{
   if(pumpkin.__get__onScale() == "lucy")
   {
      pumpkin._x = 545;
      pumpkin._y = 200;
      validatePumpkin(pumpkin);
      disablePumpkins();
   }
   else
   {
      scale.addPumpkin(pumpkin);
   }
}
function disablePumpkins() /*: 6 */
{
   caurina.transitions.Tweener.addTween(dirText, {time: 1, _y: -60});
   _root.pointer.gotoAndStop("loading");
   bgHit.enabled = false;
   for(var _loc3_ = 1; _loc3_ < 9; _loc3_++)
   {
      this["pumpkin" + _loc3_].enabled = false;
   }
}
function enablePumpkins() /*: 6 */
{
   if(!winVar)
   {
      caurina.transitions.Tweener.addTween(dirText, {time: 1, _y: 0});
      _root.pointer.gotoAndStop("arrow");
      bgHit.enabled = true;
      for(_loc3_ = 1; _loc3_ < 9; _loc3_++)
      {
         this["pumpkin" + _loc3_].enabled = true;
      }
   }
}
function removePumpkin(pumpkin)
{
   scale.removePumpkin(pumpkin);
}
function makePuff(clip, vis)
{
   clip._visible = vis;
   for(i = 1; i <= 10; i++)
   {
      puff = attachMovie("Puff", "puff" + getNextHighestDepth(), getNextHighestDepth());
      puff._rotation = Math.random() * 360;
      puff._xscale = puff._yscale = Math.random() * 40 + 80;
      puff.velX = Math.random() * 40 - 20;
      puff.velY = Math.random() * 40 - 20;
      puff._x = clip._x;
      puff._y = clip._y;
      puff.onEnterFrame = function()
      {
         this.velX *= damp;
         this.velY *= damp;
         this._x += this.velX;
         this._y += this.velY;
         this._xscale = this._yscale -= 10;
         if(this._xscale <= 0)
         {
            this.removeMovieClip();
         }
      };
   }
}
function validatePumpkin(pumpkin)
{
   if(pumpkin.__get__weight() == 8)
   {
      winVar = true;
      gameTimer.stopTimer();
   }
   lucy.gotoAndStop("consider");
   _global.setTimeout(mx.utils.Delegate.create(this, considerComplete), 1500);
}
function considerComplete()
{
   if(winVar)
   {
      lucy.gotoAndStop("winShake");
      showMessage("win");
   }
   else
   {
      lucy.gotoAndStop("loseShake");
      showMessage("lose");
   }
}
function shakeComplete(state)
{
   if(state == "win")
   {
      win();
   }
   else
   {
      lose();
   }
}
function win()
{
   _global.setTimeout(mx.utils.Delegate.create(this, winQuit), 2000);
}
function winQuit()
{
   _root.camera.scene.winPumpkinGame();
}
function lose()
{
   if(firstRound)
   {
      firstRound = false;
   }
   removePumpkins();
}
function removePumpkins()
{
   for(var _loc3_ = 1; _loc3_ < 9; _loc3_++)
   {
      makePuff(this["pumpkin" + _loc3_], false);
   }
   _global.setTimeout(mx.utils.Delegate.create(this, resetPumpkins), 1000);
}
function showMessage(type) /*: 9 8 */
{
   speech._alpha = 100;
   speech.text.gotoAndStop(type);
   caurina.transitions.Tweener.addTween(speech, {delay: 0.5, time: 1, _x: 55, _y: 22, _xscale: 100, _yscale: 100, onComplete: function()
   {
      hideMessage();
   }});
}
function hideMessage() /*: 8 */
{
   caurina.transitions.Tweener.addTween(speech, {delay: 1.3, time: 0.5, _x: 500, _y: 83, _xscale: 0, _yscale: 0, onComplete: function()
   {
      speech._alpha = 0;
      enablePumpkins();
   }});
}
var correctNum;
var pumpkinCountArray = new Array(1, 2, 3, 4, 5, 6, 7, 8);
var pumpkinWeightArray = new Array(1, 2, 3, 4, 5, 6, 7, 8);
var winVar = false;
var firstRound = true;
var damp = 0.7;
var gameTimer = new GameTimer(this, timerClip, timerClip.fldTime, 1000, 30000, 0, true);
init();
