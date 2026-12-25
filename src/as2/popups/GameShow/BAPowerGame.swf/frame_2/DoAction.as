function startGame()
{
}
function checkStatus() /*: 7 */
{
   if(ring1._rotation == 0 || ring1._rotation == 180 || ring1._rotation == -180)
   {
      if(ring2._rotation == 0 || ring2._rotation == 180 || ring2._rotation == -180)
      {
         if(ring3._rotation == 0 || ring3._rotation == 180 || ring3._rotation == -180)
         {
            _root.popupClose.btnClose._visible = false;
            caurina.transitions.Tweener.addTween(greenPower, {_alpha: 100, time: 0.5, delay: 0, transition: "easeInOutSine", onComplete: gameOver});
            delete ring1.onRelease;
            delete ring2.onRelease;
            delete ring3.onRelease;
         }
      }
   }
}
function gameOver()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 45)
      {
         _root.camera.scene.winPowerGame();
         delete this.onEnterFrame;
      }
   };
}
function ringOver()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
}
function closeMe()
{
   _root.popupClose.btnClose.onRelease();
}
stop();
ring2._rotation = 90;
greenPower._alpha = 0;
ring1.onRelease = function() /*: 8 */
{
   if(!caurina.transitions.Tweener.isTweening(ring1))
   {
      if(!caurina.transitions.Tweener.isTweening(ring2))
      {
         if(!caurina.transitions.Tweener.isTweening(ring3))
         {
            _loc2_ = ring1._rotation + 90;
            _loc1_ = ring2._rotation - 90;
            caurina.transitions.Tweener.addTween(ring1, {_rotation: _loc2_, time: 0.5, delay: 0, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(ring2, {_rotation: _loc1_, time: 0.5, delay: 0, transition: "easeInOutSine", onComplete: checkStatus});
         }
      }
   }
};
ring2.onRelease = function() /*: 9 */
{
   if(!caurina.transitions.Tweener.isTweening(ring1))
   {
      if(!caurina.transitions.Tweener.isTweening(ring2))
      {
         if(!caurina.transitions.Tweener.isTweening(ring3))
         {
            _loc3_ = ring2._rotation + 90;
            _loc2_ = ring1._rotation - 90;
            _loc1_ = ring3._rotation - 90;
            caurina.transitions.Tweener.addTween(ring2, {_rotation: _loc3_, time: 0.5, delay: 0, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(ring1, {_rotation: _loc2_, time: 0.5, delay: 0, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(ring3, {_rotation: _loc1_, time: 0.5, delay: 0, transition: "easeInOutSine", onComplete: checkStatus});
         }
      }
   }
};
ring3.onRelease = function() /*: 8 */
{
   if(!caurina.transitions.Tweener.isTweening(ring1))
   {
      if(!caurina.transitions.Tweener.isTweening(ring2))
      {
         if(!caurina.transitions.Tweener.isTweening(ring3))
         {
            _loc2_ = ring3._rotation + 90;
            _loc1_ = ring2._rotation - 90;
            caurina.transitions.Tweener.addTween(ring3, {_rotation: _loc2_, time: 0.5, delay: 0, transition: "easeInOutSine"});
            caurina.transitions.Tweener.addTween(ring2, {_rotation: _loc1_, time: 0.5, delay: 0, transition: "easeInOutSine", onComplete: checkStatus});
         }
      }
   }
};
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
ring1.onRollOver = ringOver;
ring2.onRollOver = ringOver;
ring3.onRollOver = ringOver;
var savedBtnRelease = _root.popupClose.btnClose.onRelease;
_root.popupClose.btnClose.onRelease = function()
{
   _root.camera.scene.quitPowerGame();
   _root.popupClose.btnClose.onRelease = savedBtnRelease;
   closeMe();
};
