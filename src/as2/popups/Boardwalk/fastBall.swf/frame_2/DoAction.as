function startSpeedMeter()
{
   speedMeter._visible = true;
   var pAngle = 1.5;
   var pSpeed = 0.07;
   var pRange = 123;
   speedMeter.onEnterFrame = function()
   {
      this.bar._y = 0 + Math.sin(pAngle) * pRange;
      pAngle += pSpeed;
      speed = (pRange - this.bar._y) / (pRange * 2);
   };
}
function fire()
{
   ballAnimation._x = randRange(400, 450);
   ballAnimation.play();
   setGloveOff();
   counter._visible = false;
   ball.speed = speed;
   throwsLeft--;
   if(throwsLeft == 2)
   {
      b3._visible = false;
   }
   else if(throwsLeft == 1)
   {
      b2._visible = false;
   }
   if(throwsLeft == 0)
   {
      b1._visible = false;
   }
   runReadout();
}
function runReadout()
{
   var target = Math.ceil(ball.speed * 70 + 30);
   var num = 0;
   if(throwsLeft == 0)
   {
      endGame(target);
   }
   else
   {
      var wait = 0;
      readout.onEnterFrame = function()
      {
         wait++;
         if(wait > 10)
         {
            readout.speed.text = target;
         }
         num += (target - num) * 0.04;
         if(Math.floor(target - num) == 0)
         {
            setGloveOn();
            delete this.onEnterFrame;
         }
      };
   }
}
function endGame(t)
{
   setGloveOff();
   speedMeter._visible = false;
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 20)
      {
         setFinalGuess(t);
         delete this.onEnterFrame;
      }
   };
}
function setFinalGuess(t)
{
   var finalNum = randRange(1, 3);
   var _loc3_ = 0;
   var _loc2_ = 0;
   if(t > 95)
   {
      _loc3_ = randRange(30, 90);
      _loc2_ = randRange(30, 90);
   }
   else if(t < 35)
   {
      _loc3_ = randRange(40, 100);
      _loc2_ = randRange(40, 100);
   }
   else
   {
      _loc3_ = randRange(t + 1, 100);
      _loc2_ = randRange(30, t - 1);
   }
   if(finalNum == 1)
   {
      finalScreen.r1.speed.text = t;
      finalScreen.r2.speed.text = _loc3_;
      finalScreen.r3.speed.text = _loc2_;
   }
   else if(finalNum == 2)
   {
      finalScreen.r1.speed.text = _loc3_;
      finalScreen.r2.speed.text = t;
      finalScreen.r3.speed.text = _loc2_;
   }
   else if(finalNum == 3)
   {
      finalScreen.r1.speed.text = _loc2_;
      finalScreen.r2.speed.text = _loc3_;
      finalScreen.r3.speed.text = t;
   }
   finalScreen._visible = true;
   finalScreen.r1.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   finalScreen.r2.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   finalScreen.r3.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   finalScreen.r1.onPress = function()
   {
      if(finalNum == 1)
      {
         closeGame("win");
      }
      else
      {
         closeGame("lose");
      }
      setReadouts(finalNum);
   };
   finalScreen.r2.onPress = function()
   {
      if(finalNum == 2)
      {
         closeGame("win");
      }
      else
      {
         closeGame("lose");
      }
      setReadouts(finalNum);
   };
   finalScreen.r3.onPress = function()
   {
      if(finalNum == 3)
      {
         closeGame("win");
      }
      else
      {
         closeGame("lose");
      }
      setReadouts(finalNum);
   };
}
function setReadouts(n)
{
   if(n == 1)
   {
      finalScreen.r2.gotoAndStop(2);
      finalScreen.r3.gotoAndStop(2);
   }
   else if(n == 2)
   {
      finalScreen.r1.gotoAndStop(2);
      finalScreen.r3.gotoAndStop(2);
   }
   else if(n == 3)
   {
      finalScreen.r2.gotoAndStop(2);
      finalScreen.r1.gotoAndStop(2);
   }
   delete finalScreen.r1.onRollOver;
   delete finalScreen.r1.onPress;
   delete finalScreen.r2.onRollOver;
   delete finalScreen.r2.onPress;
   delete finalScreen.r3.onRollOver;
   delete finalScreen.r3.onPress;
}
function closeGame(winlose)
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         if(winlose == "win")
         {
            _root.camera.scene.winGame();
         }
         else
         {
            _root.camera.scene.loseGame();
         }
         delete this.onEnterFrame;
      }
   };
}
function setGloveOn()
{
   if(throwsLeft > 1)
   {
      readout.speed.text = "000";
   }
   else
   {
      readout.speed.text = "000";
   }
   glove.onRelease = fire;
   glove.onReleaseOutside = fire;
   glove.onPress = function()
   {
      startPress();
   };
   glove.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
}
function setGloveOff()
{
   delete glove.onRelease;
   delete glove.onPress;
   delete glove.onReleaseOutside;
   delete glove.onRollOver;
   delete glove.onEnterFrame;
   pressing = false;
}
function startPress()
{
   glove.onEnterFrame = function()
   {
      pressing = true;
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var ease = 0.2;
var tX = 346;
var tY = 278;
var startX = 550;
var startY = 553;
var tScale = 40;
var finalScale = 48;
var speed;
var throwsLeft = 3;
var pressing = false;
speedMeter._visible = false;
finalScreen._visible = false;
instructions.startBtn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
instructions.startBtn.onPress = function()
{
   startSpeedMeter();
   setGloveOn();
   this._parent._visible = false;
   delete this.onRollOver;
   delete this.onPress;
};
bg.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
