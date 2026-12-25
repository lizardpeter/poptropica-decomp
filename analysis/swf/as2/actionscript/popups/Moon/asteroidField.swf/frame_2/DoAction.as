function makeStars()
{
   var _loc4_ = 0;
   var _loc3_ = 0;
   var _loc1_;
   var _loc2_;
   while(_loc3_ < numStars)
   {
      starCont.attachMovie("star","star" + _loc4_,starCont.getNextHighestDepth());
      _loc1_ = starCont["star" + _loc4_];
      _loc1_._x = randRange(0,700);
      _loc1_._y = randRange(-10,490);
      _loc2_ = randRange(-100,100);
      if(_loc2_ < 10)
      {
         _loc2_ = 20;
      }
      _loc1_._xscale = _loc1_._yscale = _loc2_;
      _loc1_.xSpeed = bgSpeed * (_loc1_._xscale * 0.005);
      if(randRange(0,100) >= 80)
      {
         _loc1_.gotoAndStop(2);
      }
      _loc4_ = _loc4_ + 1;
      _loc3_ = _loc3_ + 1;
   }
   mist.onEnterFrame = mistEF;
}
function makeFarAsteroids()
{
   var _loc3_ = 0;
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < numFarAsteroids)
   {
      farAsteroidCont.attachMovie("farAsteroid","farAsteroid" + _loc3_,farAsteroidCont.getNextHighestDepth());
      _loc1_ = farAsteroidCont["farAsteroid" + _loc3_];
      _loc1_._x = randRange(700,1500);
      _loc1_._y = randRange(-40,520);
      _loc1_._xscale = _loc1_._yscale = randRange(40,100);
      _loc1_._rotation = randRange(-40,40);
      _loc1_.xSpeed = bgSpeed * (_loc1_._xscale * 0.04);
      _loc1_.rotSpeed = randRange(-3,3) * 0.05;
      _loc1_.swapDepths(100 + Math.floor(_loc1_._xscale));
      _loc1_.gotoAndStop(randRange(1,3));
      _loc3_ = _loc3_ + 1;
      _loc2_ = _loc2_ + 1;
   }
}
function makeAsteroids()
{
   var _loc3_ = 0;
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < numAsteroids)
   {
      asteroidCont.attachMovie("asteroid","asteroid" + _loc3_,asteroidCont.getNextHighestDepth());
      _loc1_ = asteroidCont["asteroid" + _loc3_];
      _loc1_._x = randRange(700,1500);
      _loc1_._y = randRange(-40,520);
      _loc1_._xscale = _loc1_._yscale = randRange(40,100);
      _loc1_._rotation = randRange(-40,40);
      _loc1_.xSpeed = bgSpeed * 3 + randRange(0,5) / 3;
      _loc1_.ySpeed = 0;
      _loc1_.rotSpeed = randRange(-3,3) * 0.15;
      _loc1_.gotoAndStop(randRange(1,3));
      asteroidArray.push(_loc1_);
      _loc3_ = _loc3_ + 1;
      _loc2_ = _loc2_ + 1;
   }
}
function mistEF()
{
   this._parent._x = shipStartX + randRange(- shipShake,shipShake);
   this._parent._y = shipStartY + randRange(- shipShake,shipShake);
   if(shipShake != 0)
   {
      shipShake += (- shipShake) * 0.1;
   }
   if(this._x > - (this._width + 640))
   {
      this._x -= bgSpeed;
   }
   else
   {
      this._x = 640;
   }
   if(planet._x > -200)
   {
      planet._x -= bgSpeed * 0.25;
      planet._xscale -= bgSpeed * 0.04;
      planet._yscale -= bgSpeed * 0.04;
   }
   var _loc7_ = 0;
   var _loc4_;
   var _loc5_;
   while(_loc7_ < numStars)
   {
      _loc4_ = starCont["star" + _loc7_];
      if(_loc4_._x > -20)
      {
         _loc4_._x -= _loc4_.xSpeed;
      }
      else
      {
         _loc4_._x = randRange(650,680);
         _loc4_._y = randRange(-10,490);
         _loc5_ = randRange(-100,100);
         if(_loc5_ < 10)
         {
            _loc5_ = 20;
         }
         _loc4_._xscale = _loc4_._yscale = _loc5_;
         _loc4_.xSpeed = bgSpeed * (_loc4_._xscale * 0.005);
         if(randRange(0,100) >= 80)
         {
            _loc4_.gotoAndStop(2);
         }
         else
         {
            _loc4_.gotoAndStop(1);
         }
      }
      _loc7_ = _loc7_ + 1;
   }
   var _loc11_;
   var _loc10_;
   var _loc8_;
   var _loc9_;
   if(!destroyed)
   {
      _loc8_ = _ymouse;
      if(_loc8_ < -20)
      {
         _loc8_ = -20;
      }
      if(_loc8_ > 500)
      {
         _loc8_ = 500;
      }
      _loc11_ = _xmouse - shuttle._x;
      _loc10_ = _loc8_ - shuttle._y;
      lastYPos = shuttle._y;
      lastXPos = shuttle._x;
      shuttle._x += _loc11_ * shuttleEase;
      shuttle._y += _loc10_ * shuttleEase;
      if(shuttle._x - lastXPos > 0)
      {
         shuttle.flame._xscale = (shuttle._x - lastXPos) * 10;
      }
      _loc9_ = lastYPos - shuttle._y;
      shuttle._rotation = (- _loc9_) * 4;
      shuttle._x -= Math.abs(shuttleBounce / 2);
      shuttle._y += shuttleBounce;
      if(shuttleBounce > 0)
      {
         shuttleBounce -= 0.5;
      }
      if(shuttleBounce < 0)
      {
         shuttleBounce += 0.5;
      }
   }
   else
   {
      shuttle._rotation += (- shuttle._rotation) * 0.02;
   }
   var _loc6_ = 0;
   var _loc2_;
   while(_loc6_ < numFarAsteroids)
   {
      _loc2_ = farAsteroidCont["farAsteroid" + _loc6_];
      if(_loc2_._x > -100)
      {
         _loc2_._x -= _loc2_.xSpeed;
         _loc2_._rotation += _loc2_.rotSpeed;
      }
      else if(!passedField)
      {
         _loc2_._x = randRange(700,1500);
         _loc2_._y = randRange(-40,520);
         _loc2_._xscale = _loc2_._yscale = randRange(40,100);
         _loc2_._rotation = randRange(-40,40);
         _loc2_.xSpeed = bgSpeed * (_loc2_._xscale * 0.04);
         _loc2_.swapDepths(100 + Math.floor(_loc2_._xscale));
         _loc2_.gotoAndStop(randRange(1,3));
      }
      _loc6_ = _loc6_ + 1;
   }
   _loc6_ = 0;
   var _loc3_;
   while(_loc6_ < numAsteroids)
   {
      _loc3_ = asteroidCont["asteroid" + _loc6_];
      if(_loc3_._x > -100)
      {
         _loc3_._x -= _loc3_.xSpeed;
         _loc3_._y += _loc3_.ySpeed;
         _loc3_._rotation += _loc3_.rotSpeed;
      }
      else if(!passedField)
      {
         _loc3_._x = randRange(700,1500);
         _loc3_._y = randRange(-40,520);
         _loc3_._xscale = _loc3_._yscale = randRange(40,100);
         _loc3_._rotation = randRange(-40,40);
         _loc3_.xSpeed = bgSpeed * 3 + randRange(0,5) / 5;
         _loc3_.ySpeed = 0;
         _loc3_.gotoAndStop(randRange(1,3));
      }
      _loc6_ = _loc6_ + 1;
   }
   checkCollisions();
   counter++;
   if(counter > 1500)
   {
      if(!passedField)
      {
         passedField = true;
         startFinalSequence();
      }
   }
}
function checkCollisions()
{
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < numAsteroids)
   {
      if(shuttle.hit.hitTest(asteroidArray[_loc2_].hit))
      {
         _loc1_ = asteroidArray[_loc2_];
         if(shuttle._y < _loc1_._y)
         {
            _loc1_.ySpeed += 3;
            if(_loc1_.ySpeed > 5)
            {
               _loc1_.ySpeed = 5;
            }
            shuttleBounce = -7;
         }
         else
         {
            _loc1_.ySpeed -= 3;
            if(_loc1_.ySpeed < -5)
            {
               _loc1_.ySpeed = -5;
            }
            shuttleBounce = 7;
         }
         shakeShuttle();
      }
      _loc2_ = _loc2_ + 1;
   }
}
function shakeShuttle()
{
   shipShake = 2;
   var wait = 0;
   var _loc2_ = 1;
   shuttle.hit.onEnterFrame = function()
   {
      wait++;
      if(wait < 4)
      {
         this._parent._rotation += randRange(-5,5);
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   if(damage._alpha < 100)
   {
      damage._alpha = 100;
   }
   damageCount += 5;
   if(damageCount > 100)
   {
      damageCount = 100;
   }
   damage.meter.gotoAndStop(damageCount);
   if(damage.meter._currentframe == damage.meter._totalframes)
   {
      destroyed = true;
      runRestart();
   }
}
function runRestart()
{
   restartMessage._visible = true;
   var _loc3_ = 0;
   this.onEnterFrame = function()
   {
      if(restartMessage._alpha < 100)
      {
         restartMessage._alpha += 2;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   restartMessage.onRollOver = _root.useArrow;
   restartMessage.onPress = function()
   {
      _root.popup("Moon/asteroidField.swf",true,false,true);
   };
}
function startFinalSequence()
{
   var wait = 0;
   this.onEnterFrame = function()
   {
      wait++;
      if(wait > 600)
      {
         _root.camera.scene.radioSquak("Don\'t pat yourself on the back yet. That first asteroid damaged your fuel tank. Grab your toolkit and patch it up.");
         wait = 0;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait > 240)
            {
               _root.camera.scene.char.loadScene("RocketRepair",1843,326,"Moon");
               delete this.onEnterFrame;
            }
         };
      }
   };
}
function makeDrop()
{
   exhaustContainer.attachMovie("rocketDrop","rocketDrop" + dNum,exhaustContainer.getNextHighestDepth());
   var _loc2_ = exhaustContainer["rocketDrop" + dNum];
   var _loc3_ = {x:shuttle.exhaust._x,y:shuttle.exhaust._y};
   shuttle.exhaust.localToGlobal(_loc3_);
   _loc2_._x = _loc3_.x - _root._x;
   _loc2_._y = _loc3_.y - _root._y;
   _loc2_.xSpeed = -5;
   _loc2_._y += randRange(-10,10);
   _loc2_.onEnterFrame = moveDrop;
   dNum++;
}
function moveDrop()
{
   this._x += this.xSpeed;
   this._xscale -= 3;
   this._yscale = this._xscale;
   if(this._xscale < 5)
   {
      this.removeMovieClip();
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
restartMessage._visible = false;
var bgSpeed = 1;
var numStars = 100;
var numFarAsteroids = 7;
var numAsteroids = 15;
var asteroidArray = [];
var shuttleEase = 0.05;
var counter = 0;
var passedField = false;
var destroyed = false;
var shuttleBounce = 0;
var damageCount = 0;
var shipStartX = 0;
var shipStartY = 0;
var shipShake = 0;
var lastYPos = 0;
var lastXPos = 0;
makeStars();
makeFarAsteroids();
makeAsteroids();
var counter = 0;
var countTarget = 20;
var dNum = 0;
shuttle.onEnterFrame = function()
{
   countTarget = Math.floor(20 - shuttle.flame._xscale / 5);
   if(counter % countTarget == 0)
   {
      makeDrop();
   }
   counter++;
};
