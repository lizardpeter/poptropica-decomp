function init()
{
   bodyTemp.warningMarks.gotoAndStop(1);
   delete shovel.onEnterFrame;
   snowContainer.removeMovieClip();
   this.createEmptyMovieClip("snowContainer",300);
   snowContainer._x = 70;
   var _loc2_ = 0;
   while(_loc2_ < snowArray.length)
   {
      snowArray.shift();
      _loc2_ = _loc2_ + 1;
   }
   layoutSnow();
   time = 0;
   bodyTemp.mercury._yscale = 100;
   Mouse.addListener(mouseListener);
   this.onEnterFrame = onEF;
}
function layoutSnow()
{
   var _loc6_ = 0;
   var _loc8_ = 0;
   var _loc5_;
   _loc5_ = 1;
   var _loc2_;
   while(_loc5_ <= 930)
   {
      snowContainer.attachMovie("Snow","snow" + snowNum,snowContainer.getNextHighestDepth());
      _loc2_ = snowContainer["snow" + snowNum];
      snowArray.push(_loc2_);
      _loc2_.gotoAndStop(randRange(5,8));
      _loc2_._x = _loc6_ + randRange(-3,3);
      _loc2_._y = _loc8_ + randRange(-3,3);
      _loc2_._rotation = randRange(0,360);
      _loc6_ += 16;
      if(_loc5_ % 30 == 0)
      {
         _loc6_ = 0;
         _loc8_ += 16;
      }
      snowNum++;
      _loc5_ = _loc5_ + 1;
   }
   var _loc7_ = new Array();
   var _loc1_ = 0;
   var _loc4_;
   while(_loc1_ < snowArray.length)
   {
      snowArray[_loc1_].swapDepths(randRange(1,930));
      _loc4_ = {x:snowArray[_loc1_]._x,y:snowArray[_loc1_]._y};
      snowContainer.localToGlobal(_loc4_);
      if(!drivewayHit.hitTest(_loc4_.x,_loc4_.y,true))
      {
         snowArray[_loc1_].removeMovieClip();
         _loc7_.push(_loc1_);
      }
      _loc1_ = _loc1_ + 1;
   }
   var _loc3_ = 0;
   while(_loc3_ < _loc7_.length)
   {
      snowArray.splice(_loc7_[_loc3_] - _loc3_,1);
      _loc3_ = _loc3_ + 1;
   }
}
function onEF()
{
   if(shakeCounter > 5)
   {
      shake = randRange((- shovelArray.length) / 5,shovelArray.length / 5);
   }
   else
   {
      shakeCounter++;
   }
   snowWeight = 0.1 * shovelArray.length + 1;
   var _loc13_ = _xmouse - shovel._x;
   var _loc9_ = _ymouse - shovel._y;
   var _loc12_ = Math.atan2(_loc9_,_loc13_);
   var _loc14_ = (_loc12_ * 180 / 3.141592653589793 - shovel._rotation) * (followEase / snowWeight);
   shovel._rotation += _loc14_;
   handle._rotation = shovel._rotation;
   var _loc11_ = (_xmouse - shovel._x) * (followEase / snowWeight);
   var _loc10_ = (_ymouse - shovel._y + 200) * (followEase / snowWeight);
   shovel._x += _loc11_ + shake * followEase;
   shovel._y += _loc10_ + shake * followEase;
   handle._x = shovel._x;
   handle._y = shovel._y;
   var _loc5_ = 0;
   var _loc6_;
   var _loc4_;
   var _loc3_;
   while(_loc5_ < shovelArray.length)
   {
      if(shovelArray[_loc5_]._x < 0)
      {
         shovelArray[_loc5_]._x -= Math.abs(shovelArray[_loc5_]._x / 500) * Math.abs(shake / 4);
      }
      else
      {
         shovelArray[_loc5_]._x += Math.abs(shovelArray[_loc5_]._x / 500) * Math.abs(shake / 4);
      }
      if(Math.abs(shovelArray[_loc5_]._x) > 83)
      {
         _loc6_ = shovelArray[_loc5_]._currentframe;
         _loc4_ = {x:shovelArray[_loc5_]._x,y:shovelArray[_loc5_]._y};
         shovel.snowHolder.localToGlobal(_loc4_);
         if(drivewayHit.hitTest(_loc4_.x,_loc4_.y,true))
         {
            snowContainer.attachMovie("Snow","snow" + snowNum,snowContainer.getNextHighestDepth());
            _loc3_ = snowContainer["snow" + snowNum];
            snowArray.push(_loc3_);
            _loc3_.gotoAndStop(_loc6_);
            _loc3_._x = _loc4_.x - _root._x - snowContainer._x;
            _loc3_._y = _loc4_.y - _root._y;
            _loc3_._rotation = randRange(0,360);
         }
         else
         {
            snowContainer2.attachMovie("Snow","snow" + snowNum,snowContainer2.getNextHighestDepth());
            _loc3_ = snowContainer2["snow" + snowNum];
            _loc3_.gotoAndStop(_loc6_);
            _loc3_._x = _loc4_.x - _root._x - snowContainer2._x;
            _loc3_._y = _loc4_.y - _root._y;
            _loc3_._rotation = randRange(0,360);
            _loc3_.onEnterFrame = function()
            {
               this._alpha -= 5;
               if(this._alpha < 1)
               {
                  this.removeMovieClip();
                  delete this.onEnterFrame;
               }
            };
         }
         snowNum++;
         shovelArray[_loc5_].removeMovieClip();
         shovelArray.splice(_loc5_,1);
      }
      _loc5_ = _loc5_ + 1;
   }
   if(shovelDown)
   {
      if(_loc9_ > -180)
      {
         shovel.swapDepths(400);
         if(shovelArray.length > 1)
         {
            shovelDown = false;
         }
      }
      else
      {
         shovel.swapDepths(200);
      }
   }
   else
   {
      shovel.swapDepths(400);
   }
   if(shovelDown && _loc9_ < -180)
   {
      if(shovelArray.length < 150)
      {
         _loc5_ = 0;
         while(_loc5_ < snowArray.length)
         {
            if(shovel.head.hit.hitTest(snowArray[_loc5_]._x + _root._x,snowArray[_loc5_]._y + _root._y,true))
            {
               if(shovelArray.length < 150)
               {
                  _loc6_ = snowArray[_loc5_]._currentframe;
                  snowArray[_loc5_].removeMovieClip();
                  snowArray.splice(_loc5_,1);
                  shovel.snowHolder.attachMovie("Snow","snow" + snowNum,shovel.snowHolder.getNextHighestDepth());
                  _loc3_ = shovel.snowHolder["snow" + snowNum];
                  _loc3_.gotoAndStop(_loc6_);
                  shovelArray.push(_loc3_);
                  _loc3_.gotoAndStop(randRange(5,8));
                  _loc3_._x = randRange(-75,75);
                  if(shovelArray.length < 30)
                  {
                     _loc3_._y = randRange(0,5);
                  }
                  else if(shovelArray.length > 30 && shovelArray.length < 60)
                  {
                     _loc3_._y = randRange(15,20);
                  }
                  else if(shovelArray.length > 60 && shovelArray.length < 90)
                  {
                     _loc3_._y = randRange(30,35);
                  }
                  else if(shovelArray.length > 90 && shovelArray.length < 120)
                  {
                     _loc3_._y = randRange(45,50);
                  }
                  else if(shovelArray.length > 120 && shovelArray.length <= 150)
                  {
                     _loc3_._y = randRange(60,65);
                  }
                  snowNum++;
               }
            }
            _loc5_ = _loc5_ + 1;
         }
      }
   }
   time += timerNum;
   bodyTemp.mercury._yscale = (360 - time) / 3.6;
   if(time > 360)
   {
      gameOver("Lose");
      delete this.onEnterFrame;
   }
   if(time > 300)
   {
      if(bodyTemp.warningMarks._currentframe == 1)
      {
         bodyTemp.warningMarks.play();
      }
   }
   if(snowArray.length < 10 && shovelArray.length == 0)
   {
      gameOver("Win");
      delete this.onEnterFrame;
   }
}
function gameOver(gameStatus)
{
   Mouse.removeListener(mouseListener);
   bodyTemp.warningMarks.gotoAndStop(1);
   switch(gameStatus)
   {
      case "Win":
         congratsScreen._visible = true;
         break;
      case "Lose":
         loseScreen._visible = true;
      default:
         return;
   }
}
function dropSnow()
{
   delete shovel.onEnterFrame;
   var _loc8_ = shovelArray.length;
   var _loc4_ = 0;
   var _loc6_;
   var _loc3_;
   var _loc5_;
   while(_loc4_ < _loc8_)
   {
      _loc6_ = shovelArray[_loc4_]._currentframe;
      _loc3_ = {x:shovelArray[_loc4_]._x,y:shovelArray[_loc4_]._y};
      shovel.snowHolder.localToGlobal(_loc3_);
      if(drivewayHit.hitTest(_loc3_.x,_loc3_.y,true))
      {
         snowContainer.attachMovie("Snow","snow" + snowNum,snowContainer.getNextHighestDepth());
         _loc5_ = snowContainer["snow" + snowNum];
         snowArray.push(_loc5_);
         _loc5_.gotoAndStop(_loc6_);
         _loc5_._x = _loc3_.x - _root._x - snowContainer._x;
         _loc5_._y = _loc3_.y - _root._y;
         _loc5_._rotation = randRange(0,360);
      }
      else
      {
         snowContainer2.attachMovie("Snow","snow" + snowNum,snowContainer2.getNextHighestDepth());
         _loc5_ = snowContainer2["snow" + snowNum];
         _loc5_.gotoAndStop(_loc6_);
         _loc5_._x = _loc3_.x - _root._x - snowContainer2._x;
         _loc5_._y = _loc3_.y - _root._y;
         _loc5_._rotation = randRange(0,360);
         _loc5_.onEnterFrame = function()
         {
            this._alpha -= 5;
            if(this._alpha < 1)
            {
               this.removeMovieClip();
               delete this.onEnterFrame;
            }
         };
      }
      snowNum++;
      shovelArray[_loc4_].removeMovieClip();
      _loc4_ = _loc4_ + 1;
   }
   var _loc7_ = 0;
   while(_loc7_ < _loc8_)
   {
      shovelArray.shift();
      _loc7_ = _loc7_ + 1;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var snowArray = new Array();
var shovelArray = new Array();
var snowNum = 1;
var shovelDown = false;
var timerNum = 0.1488833746898263;
var time = 0;
var followEase = 0.13;
var snowWeight = 0;
var shakeCounter = 0;
var shake = 0;
var snowNum = 1;
this.createEmptyMovieClip("snowContainer",300);
snowContainer._x = 70;
this.createEmptyMovieClip("snowContainer2",100);
this.attachMovie("shovel","shovel",400);
shovel._x = 300;
shovel._y = 1000;
shovel._rotation = -90;
this.attachMovie("handle","handle",350);
handle._x = 300;
handle._y = 1000;
handle._rotation = -90;
this.attachMovie("bodyTemp","bodyTemp",500);
bodyTemp._y = 80;
this.attachMovie("initScreen","initScreen",3000);
initScreen._x = 120;
initScreen._y = 70;
this.attachMovie("loseScreen","loseScreen",4000);
loseScreen._x = 122;
loseScreen._y = 74;
loseScreen._visible = false;
this.attachMovie("congratsScreen","congratsScreen",5000);
congratsScreen._x = 300;
congratsScreen._y = 216;
congratsScreen._visible = false;
var mouseListener = new Object();
mouseListener.onMouseDown = function()
{
   shovel.swapDepths(200);
   shovelDown = true;
};
mouseListener.onMouseUp = function()
{
   shovelDown = false;
   if(shovelArray.length > 0)
   {
      shovel.onEnterFrame = function()
      {
         var _loc1_ = 0;
         while(_loc1_ < shovelArray.length)
         {
            shovelArray[_loc1_]._x -= 20;
            _loc1_ = _loc1_ + 1;
         }
      };
      com.greensock.TweenLite.to(shovel,0.25,{_yscale:20,onComplete:dropSnow});
      com.greensock.TweenLite.to(shovel,0.25,{_yscale:100,delay:0.25,overwrite:0});
      com.greensock.TweenLite.to(handle,0.25,{_yscale:20});
      com.greensock.TweenLite.to(handle,0.25,{_yscale:100,delay:0.25,overwrite:0});
   }
};
initScreen.beginBtn.onRelease = function()
{
   _root.pointer.gotoAndStop("arrow");
   initScreen._visible = false;
   init();
};
initScreen.beginBtn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
initScreen.beginBtn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
loseScreen.tryAgainBtn.onRelease = function()
{
   _root.pointer.gotoAndStop("arrow");
   loseScreen._visible = false;
   init();
};
loseScreen.tryAgainBtn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
loseScreen.tryAgainBtn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
loseScreen.closeBtn.onRelease = function()
{
   _root.camera.scene.loseShovelSnow();
};
loseScreen.closeBtn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
loseScreen.closeBtn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
congratsScreen.closeBtn.onRelease = function()
{
   _root.camera.scene.winShovelSnow();
};
congratsScreen.closeBtn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
congratsScreen.closeBtn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
_root.popupClose.btnClose.onRollOut = _root.popupClose.btnClose.onReleaseOutside = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
