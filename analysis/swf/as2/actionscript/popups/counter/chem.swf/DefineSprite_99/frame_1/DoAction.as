function doArrow()
{
   _root.pointer.gotoAndStop("arrow");
}
function doLoading()
{
   _root.pointer.gotoAndStop("loading");
}
function initSamples()
{
   var _loc1_ = 1;
   while(_loc1_ <= 3)
   {
      scene["sample" + _loc1_].startX = scene["sample" + _loc1_]._x;
      scene["sample" + _loc1_].startY = scene["sample" + _loc1_]._y;
      scene["sample" + _loc1_].i = 0;
      scene["sample" + _loc1_].j = 0;
      scene["sample" + _loc1_].id = _loc1_;
      scene["sample" + _loc1_].endX = scene["end" + _loc1_]._x;
      scene["sample" + _loc1_].endY = scene["end" + _loc1_]._y;
      scene["check" + _loc1_]._alpha = 0;
      scene["endshine" + _loc1_]._alpha = 0;
      _loc1_ = _loc1_ + 1;
   }
   sample1.chem1 = 1;
   sample1.chem2 = 3;
   sample1.chem3 = 2;
   sample1.chem4 = 3;
   sample1.result = "fail";
   sample2.chem1 = 3;
   sample2.chem2 = 1;
   sample2.chem3 = 2;
   sample2.chem4 = 2;
   sample2.result = "pass";
   sample3.chem1 = 2;
   sample3.chem2 = 3;
   sample3.chem3 = 2;
   sample3.chem4 = 1;
   sample3.result = "fail";
}
function initBoxes()
{
   var _loc1_ = 1;
   while(_loc1_ <= 4)
   {
      scene["box" + _loc1_].i = 0;
      scene["box" + _loc1_].j = 0;
      scene["box" + _loc1_].id = _loc1_;
      scene["box" + _loc1_].clicked = false;
      scene["box" + _loc1_].check._alpha = 0;
      scene["box" + _loc1_].fail._alpha = 0;
      scene["box" + _loc1_].gotoAndStop(4);
      _loc1_ = _loc1_ + 1;
   }
}
function initBeakers()
{
   var _loc1_ = 0;
   while(_loc1_ <= 3)
   {
      scene["beaker" + _loc1_].gotoAndStop(_loc1_);
      _loc1_ = _loc1_ + 1;
   }
}
function initTestbeaker()
{
   testbeaker.i = 0;
   testbeaker.startColor.gotoAndStop("start");
   testbeaker.endColor.gotoAndStop("clear");
}
function initSampleButtons()
{
   var i = 1;
   while(i <= 3)
   {
      scene["sample" + i].onRollOver = _root.useArrow;
      scene["sample" + i].onRelease = function()
      {
         curSample = this;
         disableSampleClicks();
         initBeakerButtons();
         this.i = 0;
         this.onEnterFrame = startTest;
      };
      i++;
   }
}
function initBeakerButtons()
{
   var _loc2_ = 1;
   while(_loc2_ <= 3)
   {
      scene["beaker" + _loc2_].id = _loc2_;
      scene["beaker" + _loc2_].onRelease = addChemical;
      scene["beaker" + _loc2_].onRollOver = _root.useArrow;
      _loc2_ = _loc2_ + 1;
   }
}
function disableSampleClicks()
{
   var _loc1_ = 1;
   while(_loc1_ <= 3)
   {
      delete scene["sample" + _loc1_].onRollOver;
      delete scene["sample" + _loc1_].onRelease;
      _loc1_ = _loc1_ + 1;
   }
}
function disableBeakerClicks()
{
   var _loc1_ = 1;
   while(_loc1_ <= 3)
   {
      delete scene["beaker" + _loc1_].onRollOver;
      delete scene["beaker" + _loc1_].onRelease;
      _loc1_ = _loc1_ + 1;
   }
}
function startTest()
{
   if(this.i == 0)
   {
      if(this._alpha > 10)
      {
         this._alpha *= 0.9;
      }
      else
      {
         this._x = dropStart._x;
         this._y = dropStart._y;
         this._alpha = 100;
         this.i = 1;
      }
   }
   else if(this.i == 1)
   {
      this._x += (dropStop._x - this._x) / 4;
      this._y += (dropStop._y - this._y) / 4;
      if(Math.abs(dropStop._x - this._x) < 3 && Math.abs(dropStop._y - this._y) < 3)
      {
         this._x = dropStop._x;
         this._y = dropStop._y;
         this.i = 2;
      }
   }
   else
   {
      timer.i = 1;
      timer._width = timer.minW;
      timer.onEnterFrame = advanceTimer;
      this.sy = this._y;
      this.t = 0;
      this.onEnterFrame = function()
      {
         this.t += 0.2;
         this._y = this.sy + 3 * Math.sin(this.t);
         b = attachMovie("Bubble","b" + getNextHighestDepth(),getNextHighestDepth());
         b._x = this._x + Math.random() * 40 - 20;
         b._y = this._y + Math.random() * 40 - 20;
         b.vy = 0;
         b._xscale = b._yscale = Math.random() * 50 + 75;
         b._alpha = Math.random() * 30 + 50;
         b.onEnterFrame = function()
         {
            this.vy -= 0.5;
            this._y += this.vy;
            if(this._y < 129)
            {
               delete this.onEnterFrame;
               this.removeMovieClip();
            }
         };
      };
   }
}
function advanceTimer()
{
   if(this._width <= this.maxW)
   {
      this._width += 1;
      checkUnder();
   }
   else
   {
      timer.i = 0;
      bg.onRollOver = doLoading;
      doLoading();
      disableBeakerClicks();
      disableSampleClicks();
      this.onEnterFrame = finishReaction;
   }
}
function checkUnder()
{
   var _loc2_ = timer._width + timer._parent._x;
   var _loc1_ = scene["box" + timer.i];
   var _loc4_ = _loc1_._x;
   var _loc3_ = _loc1_._x + _loc1_._width;
   if(_loc2_ < _loc4_)
   {
      _loc1_.under = "early";
   }
   else if(_loc2_ >= _loc4_ && _loc2_ <= _loc3_)
   {
      if(_loc1_.under != "true")
      {
         _loc1_.under = "true";
         _loc1_.gotoAndStop(curSample["chem" + timer.i]);
      }
   }
   else if(_loc2_ > _loc3_ && _loc2_ < _loc3_ + 10)
   {
      _loc1_.under = "late";
      if(!_loc1_.clicked)
      {
         _loc1_.fail._alpha = 100;
      }
   }
   else
   {
      timer.i++;
      if(!_loc1_.clicked)
      {
         timer.i = 0;
         disableBeakerClicks();
         bg.onRollOver = doLoading;
         doLoading();
         timer.onEnterFrame = reactionFail;
         testbeaker.to = "screwed";
         testbeaker.onEnterFrame = colorSwap;
      }
   }
}
function addChemical()
{
   var _loc2_ = scene["box" + timer.i];
   var _loc3_ = curSample["chem" + timer.i];
   if(_loc2_.under == "true" && this.id == _loc3_)
   {
      _loc2_.check._alpha = 100;
      _loc2_.clicked = true;
      testbeaker.to = this.id;
      testbeaker.onEnterFrame = colorSwap;
   }
   else
   {
      timer.i = 0;
      disableBeakerClicks();
      bg.onRollOver = doLoading;
      doLoading();
      timer.onEnterFrame = reactionFail;
      _loc2_.fail._alpha = 100;
      testbeaker.to = "screwed";
      testbeaker.onEnterFrame = colorSwap;
   }
}
function reactionFail()
{
   if(this.i == 0)
   {
      if(this._width >= this.minW)
      {
         this._width -= 3;
      }
      if(curSample._alpha > 2)
      {
         curSample._alpha *= 0.9;
      }
      if(this._width <= this.minW && curSample._alpha < 5)
      {
         this._width = minW;
         curSample._alpha = 3;
         curSample._x = curSample.startX;
         curSample._y = curSample.startY;
         delete curSample.onEnterFrame;
         this.i = 1;
      }
   }
   else if(this.i == 1)
   {
      if(curSample._alpha < 95)
      {
         curSample._alpha *= 1.25;
      }
      else
      {
         curSample._alpha = 100;
         this.i = 2;
      }
   }
   else if(this.i == 2)
   {
      resetReaction();
      delete this.onEnterFrame;
   }
}
function finishReaction()
{
   if(this.i == 0)
   {
      testbeaker.to = curSample.result;
      testbeaker.onEnterFrame = colorSwap;
      this.i = 1;
   }
   else if(this.i == 1)
   {
      if(this._alpha > 10)
      {
         this._alpha *= 0.95;
      }
      else
      {
         this._width = this.minW;
         this._alpha = 100;
         curShine = scene["endshine" + curSample.id];
         curShine._alpha = 3;
         curShine._xscale = curShine._yscale = 3;
         this.i = 2;
      }
   }
   else if(this.i == 2)
   {
      if(curShine._alpha <= 100)
      {
         curShine._xscale = curShine._yscale *= 1.15;
         curShine._rotation += 6;
         curShine._alpha *= 1.15;
      }
      else
      {
         if(curShine._xscale > 100)
         {
            curShine._xscale = curShine._yscale = 100;
         }
         this.i = 3;
      }
   }
   else if(this.i == 3)
   {
      if(curShine._alpha >= 3)
      {
         curShine._xscale = curShine._yscale *= 0.95;
         curShine._rotation += 6;
         curShine._alpha *= 0.95;
      }
      else
      {
         curShine._alpha = 0;
         scene["check" + curSample.id]._alpha = 3;
         this.i = 4;
      }
   }
   else if(this.i == 4)
   {
      if(scene["check" + curSample.id]._alpha < 95)
      {
         scene["check" + curSample.id]._alpha *= 1.25;
      }
      else
      {
         scene["check" + curSample.id]._alpha = 100;
         this.i = 5;
      }
   }
   else if(this.i == 5)
   {
      curSample._visible = false;
      delete curSample.onEnterFrame;
      delete this.onEnterFrame;
      resetReaction();
   }
}
function resetReaction()
{
   if(scene.check1._alpha == 100 && scene.check2._alpha == 100 && scene.check3._alpha == 100)
   {
      win();
   }
   else
   {
      timer.i = 1;
      initSampleButtons();
      initBoxes();
      bg.onRollOver = doArrow;
      doArrow();
      testbeaker.to = "start";
      testbeaker.onEnterFrame = colorSwap;
   }
}
function colorSwap()
{
   if(this.i == 0)
   {
      testbeaker.endColor._alpha = 10;
      testbeaker.endColor.gotoAndStop(testbeaker.to);
      this.i = 1;
   }
   if(this.i == 1)
   {
      if(testbeaker.startColor._alpha > 10)
      {
         testbeaker.startColor._alpha -= 5;
         testbeaker.endColor._alpha += 5;
      }
      else
      {
         testbeaker.startColor.gotoAndStop(testbeaker.endColor._currentframe);
         testbeaker.startColor._alpha = 100;
         testbeaker.endColor.gotoAndStop("clear");
         testbeaker.endColor._alpha = 0;
         this.i = 0;
         delete this.onEnterFrame;
      }
   }
}
function win()
{
   _root.popupClose._visible = false;
   createEmptyMovieClip("waiter",1000);
   waiter.t = 0;
   waiter.onEnterFrame = function()
   {
      this.t++;
      if(this.t > 60)
      {
         delete this.onEnterFrame;
         _root.camera.scene.completeStation2();
         _root.popupBack.btnClose.onRelease();
      }
   };
}
var timer = timebar.timer;
timer.maxW = timebar._width;
timer.minW = timer._width;
var scene = this;
var curSample;
var curShine;
bg.onRollOver = doArrow;
doArrow();
initSamples();
initBoxes();
initBeakers();
initTestbeaker();
initSampleButtons();
