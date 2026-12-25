function startGame()
{
   var _loc2_ = 1;
   while(_loc2_ < 5)
   {
      if(!this["lock" + _loc2_].isOpen)
      {
         this["lock" + _loc2_].onRollOver = lockRollOver;
         this["lock" + _loc2_].onRollOut = lockRollOut;
         this["lock" + _loc2_].onPress = lockOnPress;
         this["lock" + _loc2_].num = _loc2_;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function reset()
{
   msg._visible = false;
   overlay._visible = false;
   crossSections._visible = false;
   pin1._visible = pin2._visible = pin3._visible = pin4._visible = pin5._visible = false;
   startGame();
}
function lockRollOver()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
}
function lockRollOut()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
}
function lockOnPress()
{
   startOpenLock(this.num);
   this._parent.onEnterFrame = onEF;
}
function pickRollOver()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
}
function startOpenLock(num)
{
   caurina.transitions.Tweener.addTween(bag,{_x:139,_y:435,time:0.4,transition:"easeInOutSine",onComplete:finishTween});
   crossSections.gotoAndStop(num);
   pin1._y = pin2._y = pin3._y = pin4._y = pin5._y = pinStartY;
   switch(num)
   {
      case 1:
         pin1._x = 260.35;
         pin2._x = 300.95;
         pin3._x = 344.05;
         pin4._x = 387.2;
         pin5._x = 431.6;
         break;
      case 2:
         pin5._x = 260.35;
         pin2._x = 300.95;
         pin1._x = 344.05;
         pin4._x = 387.2;
         pin3._x = 431.6;
         break;
      case 3:
         pin3._x = 260.35;
         pin4._x = 300.95;
         pin2._x = 344.05;
         pin1._x = 387.2;
         pin5._x = 431.6;
         break;
      case 4:
         pin4._x = 260.35;
         pin2._x = 300.95;
         pin5._x = 344.05;
         pin3._x = 387.2;
         pin1._x = 431.6;
   }
   var _loc2_ = 1;
   while(_loc2_ < 5)
   {
      if(!this["lock" + _loc2_].isOpen)
      {
         delete this["lock" + _loc2_].onRollOver;
         delete this["lock" + _loc2_].onRollOut;
         delete this["lock" + _loc2_].onPress;
      }
      _loc2_ = _loc2_ + 1;
   }
   tank._visible = true;
   overlay._visible = true;
   crossSections._visible = true;
   var _temp_4 = pin1;
   var _temp_3 = pin2;
   var _temp_2 = pin3;
   var _temp_1 = pin4;
   var _loc0_;
   pin5._visible = _loc0_ = true;
   _temp_1._visible = _loc0_;
   _temp_2._visible = _loc0_;
   _temp_3._visible = _loc0_;
   _temp_4._visible = _loc0_;
   bag.onEnterFrame = bagEF;
   caurina.transitions.Tweener.addTween(bag,{_x:139,_y:264,time:0.4,transition:"easeInOutSine",onComplete:finishTween});
   var _temp_8 = pick1;
   var _temp_7 = pick2;
   var _temp_6 = pick3;
   var _temp_5 = pick4;
   pick5.onEnterFrame = _loc0_ = stayWithBag;
   _temp_5.onEnterFrame = _loc0_;
   _temp_6.onEnterFrame = _loc0_;
   _temp_7.onEnterFrame = _loc0_;
   _temp_8.onEnterFrame = _loc0_;
   var _temp_12 = pick1;
   var _temp_11 = pick2;
   var _temp_10 = pick3;
   var _temp_9 = pick4;
   pick5.onPress = _loc0_ = pickPress;
   _temp_9.onPress = _loc0_;
   _temp_10.onPress = _loc0_;
   _temp_11.onPress = _loc0_;
   _temp_12.onPress = _loc0_;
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
               if(pin1._y < 211 && pin1._y > 203)
               {
                  pin1._y = 207;
               }
               if(pin1._y < 76 + pin1.pin._height)
               {
                  pin1._y = 76 + pin1.pin._height;
               }
            }
         }
         break;
      case pick2:
         if(pin2.hit.hitTest(_xmouse + _root._x,_ymouse + _root._y))
         {
            if(this._y < 240)
            {
               pin2._y = this._y - 8;
               if(pin2._y < 230 && pin2._y > 222)
               {
                  pin2._y = 226;
               }
               if(pin2._y < 76 + pin2.pin._height)
               {
                  pin2._y = 76 + pin2.pin._height;
               }
            }
         }
         break;
      case pick3:
         if(pin3.hit.hitTest(_xmouse + _root._x,_ymouse + _root._y))
         {
            if(this._y < 240)
            {
               pin3._y = this._y - 8;
               if(pin3._y < 192 && pin3._y > 184)
               {
                  pin3._y = 188;
               }
               if(pin3._y < 76 + pin3.pin._height)
               {
                  pin3._y = 76 + pin3.pin._height;
               }
            }
         }
         break;
      case pick4:
         if(pin4.hit.hitTest(_xmouse + _root._x,_ymouse + _root._y))
         {
            if(this._y < 240)
            {
               pin4._y = this._y - 8;
               if(pin4._y < 219 && pin4._y > 211)
               {
                  pin4._y = 215;
               }
               if(pin4._y < 76 + pin4.pin._height)
               {
                  pin4._y = 76 + pin4.pin._height;
               }
            }
         }
         break;
      case pick5:
         if(pin5.hit.hitTest(_xmouse + _root._x,_ymouse + _root._y))
         {
            if(this._y < 240)
            {
               pin5._y = this._y - 8;
               if(pin5._y < 201 && pin5._y > 193)
               {
                  pin5._y = 197;
               }
               if(pin5._y < 76 + pin5.pin._height)
               {
                  pin5._y = 76 + pin5.pin._height;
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
   var _loc4_;
   if(pin1._y < 210 && pin1._y > 204 && (pin2._y < 229 && pin2._y > 223) && (pin3._y < 191 && pin3._y > 185) && (pin4._y < 218 && pin4._y > 212) && (pin5._y < 200 && pin5._y > 194))
   {
      this._parent["lock" + crossSections._currentFrame].isOpen = true;
      locksOpen++;
      this._parent["lock" + crossSections._currentFrame].gotoAndStop(2);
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
      delete bag.onEnterFrame;
      caurina.transitions.Tweener.addTween(bag,{_x:139,_y:525,time:0.4,transition:"easeInOutSine",onComplete:finishTween});
      if(locksOpen == 4)
      {
         _root.camera.scene.winLockPicking();
      }
      else
      {
         _loc4_ = 4 - locksOpen;
         if(_loc4_ == 1)
         {
            msg.txt.text = "Only " + _loc4_ + " Lock Left!";
         }
         else
         {
            msg.txt.text = "Only " + _loc4_ + " Locks Left!";
         }
         msg._alpha = 100;
         msg._visible = true;
         caurina.transitions.Tweener.addTween(msg,{_alpha:0,time:0.4,delay:2,transition:"easeInOutSine",onComplete:reset});
      }
   }
}
function finishTween()
{
   goingUp = false;
   goingDown = false;
}
function onEF()
{
   if(tank.air._height < 20)
   {
      loseGame();
      delete this.onEnterFrame;
   }
   else
   {
      airCounter--;
      tank.air._height = 330 * (airCounter / airRemaining);
   }
}
function loseGame()
{
   var _loc2_ = 1;
   while(_loc2_ < 6)
   {
      if(this["pick" + _loc2_].isOn)
      {
         this["pick" + _loc2_].onPress();
      }
      _loc2_ = _loc2_ + 1;
   }
   caurina.transitions.Tweener.removeAllTweens();
   delete bag.onEnterFrame;
   bag._y = 525;
   caurina.transitions.Tweener.addTween(loseScreen,{_x:320,_y:240,time:1,transition:"easeOutBack"});
}
function tryAgain()
{
   airCounter = airRemaining;
   pick1.isOn = pick2.isOn = pick3.isOn = pick4.isOn = pick5.isOn = false;
   lock1.isOpen = lock2.isOpen = lock3.isOpen = lock4.isOpen = false;
   lock1.gotoAndStop(1);
   lock2.gotoAndStop(1);
   lock3.gotoAndStop(1);
   lock4.gotoAndStop(1);
   locksOpen = 0;
   tank.air._height = 330;
   msg._visible = false;
   tank._visible = false;
   overlay._visible = false;
   crossSections._visible = false;
   pin1._visible = pin2._visible = pin3._visible = pin4._visible = pin5._visible = false;
   caurina.transitions.Tweener.addTween(loseScreen,{_x:320,_y:-208,time:1,transition:"easeOutBack",onComplete:bringInStartScreen});
}
function bringInStartScreen()
{
   caurina.transitions.Tweener.addTween(startScreen,{_x:115,_y:103,time:1,transition:"easeOutBack"});
}
stop();
var bagStartY = bag._y;
var goingDown = false;
var goingUp = false;
var pinStartY = 232;
var locksOpen = 0;
var airRemaining = 5580;
var airCounter = airRemaining;
pick1.startY = pick1._y;
pick2.startY = pick2._y;
pick3.startY = pick3._y;
pick4.startY = pick4._y;
pick5.startY = pick5._y;
pick1.isOn = pick2.isOn = pick3.isOn = pick4.isOn = pick5.isOn = false;
lock1.isOpen = lock2.isOpen = lock3.isOpen = lock4.isOpen = false;
pick1.onRollOver = pick2.onRollOver = pick3.onRollOver = pick4.onRollOver = pick5.onRollOver = pickRollOver;
char1.action("treadStart");
msg._visible = false;
tank._visible = false;
overlay._visible = false;
crossSections._visible = false;
pin1._visible = pin2._visible = pin3._visible = pin4._visible = pin5._visible = false;
background.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
startScreen.start_btn.onPress = function()
{
   caurina.transitions.Tweener.addTween(startScreen,{_x:115,_y:-345,time:1,transition:"easeOutBack"});
   startGame();
};
startScreen.start_btn.onRollOver = function()
{
   this.nextFrame();
   _root.useArrow();
};
startScreen.start_btn.onRollOut = function()
{
   this.prevFrame();
};
loseScreen.tryAgain_btn.onPress = function()
{
   tryAgain();
};
loseScreen.tryAgain_btn.onRollOver = function()
{
   this.nextFrame();
};
loseScreen.tryAgain_btn.onRollOut = function()
{
   this.prevFrame();
};
loseScreen.quit_btn.onPress = function()
{
   _root.popupClose.btnClose.onRelease();
};
loseScreen.quit_btn.onRollOver = function()
{
   this.nextFrame();
};
loseScreen.quit_btn.onRollOut = function()
{
   this.prevFrame();
};
var tempref = _root.popupClose.btnClose.onRelease;
_root.popupClose.btnClose.onRelease = function()
{
   if(_root.camera.scene.openedLocks)
   {
      _root.popupClose.btnClose.onRelease = tempref;
      _root.popupClose.btnClose.onRelease();
   }
   else
   {
      _root.camera.scene.quitLockPicking();
   }
};
