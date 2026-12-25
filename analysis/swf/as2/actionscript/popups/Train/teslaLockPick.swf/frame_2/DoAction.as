function pickRollOver()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
}
function startOpenLock(num)
{
   pin1._y = pin2._y = pin3._y = pinStartY;
   bag.onEnterFrame = bagEF;
   pick1.onEnterFrame = pick2.onEnterFrame = pick3.onEnterFrame = pick4.onEnterFrame = pick5.onEnterFrame = stayWithBag;
   pick1.onPress = pick2.onPress = pick3.onPress = pick4.onPress = pick5.onPress = pickPress;
   caurina.transitions.Tweener.addTween(bag,{_x:139,_y:264,time:0.4,transition:"easeInOutSine",onComplete:finishTween});
}
function pickPress()
{
   if(!this.isOn)
   {
      this.isOn = true;
      this.onEnterFrame = drag;
   }
   else
   {
      this.isOn = false;
      this.onEnterFrame = stayWithBag;
   }
   var _loc2_ = 1;
   while(_loc2_ < 6)
   {
      if(this._parent["pick" + _loc2_] != this)
      {
         if(this._parent["pick" + _loc2_].getDepth() > this.getDepth())
         {
            this._parent["pick" + _loc2_].swapDepths(this);
         }
      }
      _loc2_ = _loc2_ + 1;
   }
}
function stayWithBag()
{
   this._x = 525;
   this._y = this.startY - (bagStartY - bag._y);
}
function drag()
{
   this._x = _xmouse;
   this._y = _ymouse;
   switch(this)
   {
      case pick1:
         if(pin1.hit.hitTest(_xmouse + _root._x,_ymouse + _root._y))
         {
            if(this._y < 240)
            {
               pin1._y = this._y - 8;
               if(pin1._y < 212 && pin1._y > 204)
               {
                  pin1._y = 208;
               }
               if(pin1._y < 76 + pin1.pin._height)
               {
                  pin1._y = 76 + pin1.pin._height;
               }
            }
         }
         break;
      case pick2:
      case pick3:
         if(pin2.hit.hitTest(_xmouse + _root._x,_ymouse + _root._y))
         {
            if(this._y < 240)
            {
               pin2._y = this._y - 8;
               if(pin2._y < 194 && pin2._y > 186)
               {
                  pin2._y = 190;
               }
               if(pin2._y < 76 + pin2.pin._height)
               {
                  pin2._y = 76 + pin2.pin._height;
               }
            }
         }
         break;
      case pick4:
      case pick5:
         if(pin3.hit.hitTest(_xmouse + _root._x,_ymouse + _root._y))
         {
            if(this._y < 240)
            {
               pin3._y = this._y - 8;
               if(pin3._y < 203 && pin3._y > 195)
               {
                  pin3._y = 199;
               }
               if(pin3._y < 76 + pin3.pin._height)
               {
                  pin3._y = 76 + pin3.pin._height;
               }
            }
         }
      default:
         return;
   }
}
function bagEF()
{
   var _loc3_;
   if(pin1._y < 210 && pin1._y > 204 && (pin2._y < 191 && pin2._y > 185) && (pin3._y < 200 && pin3._y > 194))
   {
      _loc3_ = 1;
      while(_loc3_ < 6)
      {
         if(this._parent["pick" + _loc3_].isOn)
         {
            this._parent["pick" + _loc3_].onPress();
         }
         _loc3_ = _loc3_ + 1;
      }
      caurina.transitions.Tweener.removeAllTweens();
      bag._y = 525;
      cuffs.gotoAndStop(2);
      gameWon = true;
      var wait = 0;
      this.onEnterFrame = function()
      {
         wait++;
         if(wait > 30)
         {
            delete this.onEnterFrame;
            delete _root.closePopupFunction;
            _root.camera.scene.finishLockPick(gameWon);
         }
      };
   }
}
function finishTween()
{
   goingUp = false;
   goingDown = false;
}
stop();
var bagStartY = bag._y;
var goingDown = false;
var goingUp = false;
var pinStartY = 232;
var gameWon = false;
pick1.startY = pick1._y;
pick2.startY = pick2._y;
pick3.startY = pick3._y;
pick4.startY = pick4._y;
pick5.startY = pick5._y;
pick1.isOn = pick2.isOn = pick3.isOn = pick4.isOn = pick5.isOn = false;
cuffsAreOpen = false;
pick1.onRollOver = pick2.onRollOver = pick3.onRollOver = pick4.onRollOver = pick5.onRollOver = pickRollOver;
background.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
startScreen.start_btn.onPress = function()
{
   caurina.transitions.Tweener.addTween(startScreen,{_x:115,_y:-345,time:1,transition:"easeOutBack"});
   startOpenLock();
};
startScreen.start_btn.onRollOver = function()
{
   this.nextFrame();
};
startScreen.start_btn.onRollOut = function()
{
   this.prevFrame();
};
_root.closePopupFunction = function()
{
   delete _root.closePopupFunction;
   _root.camera.scene.finishLockPick(gameWon);
};
