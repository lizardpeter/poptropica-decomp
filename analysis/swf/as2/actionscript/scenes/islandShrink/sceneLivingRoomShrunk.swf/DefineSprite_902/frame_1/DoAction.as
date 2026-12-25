function loadCar()
{
   if(car == undefined)
   {
      createEmptyMovieClip("car",getNextHighestDepth());
      if(fg)
      {
         car.swapDepths(fg);
      }
   }
   car.loadMovie("scenes/islandShrink/assets/car.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   swimHit.onEnterFrame = swimHitOnEF;
   tank2.id = "nohit";
   tank4.id = "nohit";
   bFish._xscale *= -1;
   bFish.fishState = "idle";
   oFish.fishState = "idle";
   yFish.fishState = "idle";
   bFish.onEnterFrame = fishOnEF;
   oFish.onEnterFrame = fishOnEF;
   yFish.onEnterFrame = fishOnEF;
   offBtn.gotoAndStop(2);
   onBtn.onRollOver = _root.useArrow;
   onBtn.onRelease = buttonClick;
   offBtn.onRollOver = _root.useArrow;
   offBtn.onRelease = buttonClick;
   fishFood.onEnterFrame = fishFoodOnEF;
   floatingFood._visible = false;
   if(char.avatar.checkItem(diaryKeyNum) || char.avatar.checkEvent("shrink_usedDiaryKey"))
   {
      diaryKey._visible = false;
   }
   else
   {
      diaryKey._visible = true;
   }
   balloon1.startX = balloon1._x;
   balloon2.startX = balloon2._x;
   balloon3.startX = balloon3._x;
   balloon1.startY = balloon1._y;
   balloon2.startY = balloon2._y;
   balloon3.startY = balloon3._y;
   balloon1.stickDist = 120;
   balloon2.stickDist = 90;
   balloon3.stickDist = 120;
   balloon1.hit = false;
   balloon2.hit = false;
   balloon3.hit = false;
   balloon1.counter = 0;
   balloon2.counter = 0;
   balloon3.counter = 0;
   balloon1.targetSpeed = 0;
   balloon2.targetSpeed = 0;
   balloon3.targetSpeed = 0;
   balloon1.targetVSpeed = 0;
   balloon2.targetVSpeed = 0;
   balloon3.targetVSpeed = 0;
   balloon1.balloonDirection = "left";
   balloon2.balloonDirection = "left";
   balloon3.balloonDirection = "left";
   balloon1.hasMoved = false;
   balloon2.hasMoved = false;
   balloon3.hasMoved = false;
   balloon1.onEnterFrame = onBalloonEnterFrame;
   balloon2.onEnterFrame = onBalloonEnterFrame;
   balloon3.onEnterFrame = onBalloonEnterFrame;
   tempRef = char.onEnterFrame;
   cat.onEnterFrame = catEF;
   if(char.avatar.checkItem(batteryNum))
   {
      tvRemote.battery._visible = false;
   }
   else if(char.avatar.checkEvent("shrink_putBatteryInRemote"))
   {
      if(char.avatar.checkEvent("shrink_putBatteryInCar"))
      {
         tvRemote.battery._visible = false;
      }
      else
      {
         tvRemote.battery._visible = true;
         setupBatteryInRemote();
      }
   }
   else
   {
      tvRemote.battery._visible = false;
   }
   tvRemote.onEnterFrame = tvRemoteEF;
   tvRemote.powerBtn.onRollOver = _root.useArrow;
   tvRemote.powerBtn.onRelease = function()
   {
      char.clickClipTarget(tvRemote);
   };
   if(char.avatar.checkEvent("shrink_turnedOnTV"))
   {
      tvIsOn = true;
      tvGlow._visible = true;
      electrifyAntennae();
   }
   else
   {
      tvGlow._visible = false;
   }
   balloon1.bString._visible = false;
   balloon2.bString._visible = false;
   balloon3.bString._visible = false;
}
function init2()
{
}
function tvRemoteEF()
{
   if(Math.abs(char._x - tvRemote._x - tvRemote.powerBtn._x) < 40 && Math.abs(char._y - tvRemote._y - tvRemote.powerBtn._y) < 20)
   {
      if(char.vSpeed >= 0)
      {
         if(tvRemote.powerBtn._y < 8)
         {
            tvRemote.powerBtn._y++;
            if(tvRemote.battery._visible)
            {
               if(!tvIsOn)
               {
                  turnOnTV();
               }
            }
         }
      }
   }
   else if(tvRemote.powerBtn._y > -1)
   {
      tvRemote.powerBtn._y--;
   }
}
function turnOnTV()
{
   var tvCounter = 0;
   tvGlow.onEnterFrame = function()
   {
      tvCounter++;
      if(tvCounter > 20)
      {
         panChar = tvGlow;
         tvCounter = 0;
         tvGlow.onEnterFrame = function()
         {
            tvCounter++;
            if(tvCounter > 20)
            {
               tvIsOn = true;
               tvGlow._visible = true;
               electrifyAntennae();
               char.avatar.completeEvent("shrink_turnedOnTV");
               tvCounter = 0;
               tvGlow.onEnterFrame = function()
               {
                  tvCounter++;
                  if(tvCounter > 30)
                  {
                     panChar = char;
                     delete this.onEnterFrame;
                  }
               };
            }
         };
      }
   };
}
function setupBatteryInRemote()
{
   tvRemote.battery.onRollOver = _root.useArrow;
   tvRemote.battery.onRelease = function()
   {
      tvRemote.battery._visible = false;
      char.avatar.getItem(batteryNum);
      _root.pickedItem = batteryNum;
      _root.popup("getcard.swf");
   };
}
function useBatteryWithRemote()
{
   if(Math.abs(char._x - tvRemote._x) < 300 && Math.abs(char._y - tvRemote._y) < 100)
   {
      if(!char.avatar.checkItem(diaryKeyNum))
      {
         char.avatar.completeEvent("shrink_putBatteryInRemote");
         tvRemote.battery._visible = true;
         char.avatar.deleteItem(batteryNum);
         setupBatteryInRemote();
      }
      else
      {
         _root.manualSay(char,"I\'m done with\nthe TV remote.");
      }
   }
   else
   {
      _root.manualSay(char,"There\'s no reason to\nuse the battery here.");
   }
}
function catEF()
{
   if(Math.abs(char._x - car._x) > 100)
   {
      if(Math.abs(this._x - char._x) < 100)
      {
         if(this._currentframe != 1)
         {
            if(this.hit.hitTest(char.avatar.hit))
            {
               if(!catHit)
               {
                  catHit = true;
                  char.airControl = false;
                  char.mouseFollow = false;
                  _root.showSound("boom",char._x,char._y,4);
                  char.hurting = true;
                  char.ground = baseGround;
                  char.jumping = true;
                  char.charState = "jump";
                  char.avatar.gotoAndPlay("hurt");
                  char.spin = -12;
                  char.speed = 20;
                  char.vSpeed = -30;
               }
            }
         }
         this.play();
      }
   }
   if(catHit)
   {
      if(char.charState != "jump")
      {
         catHit = false;
      }
   }
}
function onBalloonEnterFrame()
{
   this.dx = this._x - char._x;
   this.dy = this._y - char._y;
   this.dist = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
   this.ang = Math.atan2(this.dy,this.dx);
   if(this == balloon1)
   {
      if(tvIsOn)
      {
         if(char.charState == "climb" || char.charState == "climbDown")
         {
            antennae._visible = true;
            if(staticCounter < 30)
            {
               staticCounter++;
            }
            else
            {
               electrify();
               staticOn = true;
            }
         }
         else
         {
            antennae._visible = false;
         }
      }
      else if(char.charState == "climb" || char.charState == "climbDown")
      {
         antennae._visible = true;
      }
      else
      {
         antennae._visible = false;
      }
   }
   if(!this.hit)
   {
      if(!stuckOnBalloon)
      {
         if(!charFalling)
         {
            if(char.charState == "jump")
            {
               if(this.dist < this.stickDist)
               {
                  this.hasMoved = true;
                  if(this == balloon1)
                  {
                     this.targetSpeed = char.speed * 2;
                     this.targetVSpeed = char.vSpeed * 4;
                  }
                  else
                  {
                     this.targetSpeed = char.speed * 2;
                     this.targetVSpeed = char.vSpeed * 2;
                  }
                  this.v = (- this.targetSpeed) / 10;
                  if(char.speed < 0)
                  {
                     this.balloonDirection = "left";
                  }
                  else
                  {
                     this.balloonDirection = "right";
                  }
                  if(staticOn)
                  {
                     staticCounter = 0;
                     currBalloon = this;
                     delete char.onEnterFrame;
                     char.speed = 0;
                     char.vSpeed = 0;
                     stuckOnBalloon = true;
                     stuckAngle = this.ang;
                     stuckDist = this.dist;
                     char._rotation = this.ang * 180 / 3.141592653589793 + 90;
                     char.avatar.gotoAndPlay("stand");
                  }
                  this.hit = true;
               }
            }
         }
      }
   }
   var _loc3_;
   var _loc4_;
   if(this.hasMoved)
   {
      this.a = (- this._rotation) / 90;
      this.v += this.a;
      this.v *= 0.95;
      this._rotation += this.v;
      if(staticOn)
      {
         char._rotation += this.v;
      }
      this.bString._rotation -= this.v * 1.5;
      this.vx1 = this.targetSpeed;
      this.vy1 = this.targetVSpeed;
      _loc3_ = (this.startX - this._x) * followEase + this.vx1;
      _loc4_ = (this.startY - this._y) * followEase + this.vy1;
      if(this.targetSpeed > 0)
      {
         this.targetSpeed -= 0.1;
      }
      else
      {
         this.targetSpeed += 0.1;
      }
      if(this.targetVSpeed > 0)
      {
         this.targetVSpeed -= 0.1;
      }
      else
      {
         this.targetVSpeed += 0.1;
      }
      if(Math.abs(this.targetSpeed) < 0.2)
      {
         this.targetSpeed = 0;
      }
      if(Math.abs(this.targetVSpeed) < 0.2)
      {
         this.targetVSpeed = 0;
      }
      if(currBalloon == this)
      {
         if(this.balloonDirection == "left" && _loc3_ > 0 || this.balloonDirection == "right" && _loc3_ < 0)
         {
            if(stuckOnBalloon)
            {
               char.onEnterFrame = tempRef;
               staticOn = false;
               char.unElectrify();
               stuckOnBalloon = false;
               charFalling = true;
               if(this.balloonDirection == "left")
               {
                  this.targetSpeed += 15;
               }
               else
               {
                  this.targetSpeed -= 15;
               }
            }
         }
         if(charFalling)
         {
            _root.trc(char.charState);
            if(char.charState != "jump")
            {
               charFalling = false;
            }
         }
      }
      if(staticOn)
      {
         if(stuckOnBalloon)
         {
            if(currBalloon == this)
            {
               char._x = this._x - Math.cos(stuckAngle) * stuckDist;
               char._y = this._y - Math.sin(stuckAngle) * stuckDist;
               stuckAngle += this.v * 3.141592653589793 / 180;
            }
         }
      }
      this._x += _loc3_;
      this._y += _loc4_;
      if(Math.abs(this._x - this.startX) < 1)
      {
         _loc3_ = 0;
      }
      if(Math.abs(this._y - this.startY) < 1)
      {
         _loc4_ = 0;
      }
      if(this.hit)
      {
         if(this.counter > 15)
         {
            this.hit = false;
            this.counter = 0;
         }
         this.counter++;
      }
   }
}
function swimHitOnEF()
{
   if(filterOn == false)
   {
      if(char.charState == "tread" || char.charState == "swim")
      {
         char.swimming = false;
         diving = true;
         this.id = "noHit";
         char.currentHit = tankBottom;
         tank2.id = "hit";
         tank3.id = "hit";
         tank4.id = "hit";
         inTank = true;
         this.onEnterFrame = inTankOnEF;
      }
   }
}
function inTankOnEF()
{
   if(char.charState == "jump")
   {
      tank5._x = 918;
      tank6._x = 1358;
   }
   else
   {
      tank5._x = 898;
      tank6._x = 1378;
   }
   if(char._y < 1170)
   {
      this.id = "hit";
      diving = false;
      this.onEnterFrame = function()
      {
         if(char._y < 1140)
         {
            tank2.id = "nohit";
            tank4.id = "nohit";
            inTank = false;
            this.onEnterFrame = swimHitOnEF;
         }
      };
   }
}
function fishOnEF()
{
   this._rotation = 0;
   if(inTank)
   {
      if(this.fishState != "angry")
      {
         this.fishState = "angry";
         this.gotoAndPlay("angry");
         this.speed = randRange(15,20);
         this.startSpeed = this.speed;
      }
      if(Math.abs(char._y - this._y) < 50)
      {
         if(this._x > char._x)
         {
            this._xscale = -100;
         }
         else
         {
            this._xscale = 100;
         }
         this.vx = (char._x - this._x) * (followEase * 3);
         this._x += this.vx;
      }
      else
      {
         if(this._xscale > 0)
         {
            if(this._x < tankRight)
            {
               this._x += this.speed - this.startSpeed;
            }
            else
            {
               this._xscale = -100;
            }
         }
         else if(this._x > tankLeft)
         {
            this._x -= this.speed - this.startSpeed;
         }
         else
         {
            this._xscale = 100;
         }
         if(this.startSpeed > 0)
         {
            this.startSpeed -= 0.4;
         }
         else
         {
            this.startSpeed = 0;
         }
      }
   }
   else
   {
      if(this.fishState != "idle")
      {
         this.fishState = "idle";
         this.gotoAndPlay("idle");
      }
      if(this._xscale > 0)
      {
         if(this._x < tankRight)
         {
            this._x += this.speed - this.startSpeed;
         }
         else
         {
            this._xscale = -100;
         }
      }
      else if(this._x > tankLeft)
      {
         this._x -= this.speed - this.startSpeed;
      }
      else
      {
         this._xscale = 100;
      }
      if(this.startSpeed < this.speed)
      {
         this.startSpeed += 0.2;
      }
      else
      {
         this.startSpeed = this.speed;
      }
   }
}
function fishFeedingOnEF()
{
   var _loc3_;
   var _loc2_;
   var _loc6_;
   var _loc4_;
   var _loc5_;
   if(this.fishState == "feeding")
   {
      if(this._x < this.foodTargetX)
      {
         this._xscale = 100;
      }
      else
      {
         this._xscale = -100;
      }
      _loc3_ = (this.foodTargetX - this._x) * followEase;
      _loc2_ = (this.foodTargetY - this._y) * followEase;
      if(Math.abs(_loc2_) + Math.abs(_loc3_) > 1)
      {
         this._x += _loc3_;
         this._y += _loc2_;
         if(this._xscale == 100)
         {
            _loc6_ = this.foodTargetX - this._x;
            _loc4_ = this.foodTargetY - this._y;
            _loc5_ = Math.atan2(_loc4_,_loc6_);
            this._rotation = _loc5_ * 180 / 3.141592653589793;
         }
         else
         {
            _loc6_ = this.foodTargetX - this._x;
            _loc4_ = this.foodTargetY - this._y;
            _loc5_ = Math.atan2(- _loc4_,- _loc6_);
            this._rotation = _loc5_ * 180 / 3.141592653589793;
         }
      }
   }
   else
   {
      if(this._x < this.startX)
      {
         this._xscale = 100;
      }
      else
      {
         this._xscale = -100;
      }
      _loc3_ = (this.startX - this._x) * followEase;
      _loc2_ = (this.startY - this._y) * followEase;
      if(Math.abs(_loc2_) + Math.abs(_loc3_) > 1)
      {
         this._x += _loc3_;
         this._y += _loc2_;
         if(this._rotation > 0)
         {
            this._rotation -= 1;
         }
         if(this._rotation < 0)
         {
            this._rotation = 0;
         }
      }
      else
      {
         this.onEnterFrame = fishOnEF;
      }
   }
}
function fishFoodOnEF()
{
   var _loc2_ = this._x - char._x;
   if(Math.abs(_loc2_) < 65 && char.ground == fishGround._y)
   {
      if(Math.abs(_loc2_) < fishFoodMinDist)
      {
         if(_loc2_ < 0)
         {
            _loc2_ = - fishFoodMinDist;
            char.pushLeft = true;
         }
         else
         {
            _loc2_ = fishFoodMinDist;
            char.pushRight = true;
         }
         char._x = fishFood._x - _loc2_;
      }
      if(fishFood._x < 1341)
      {
         fishFood._x = 1341;
         if(fishFood._x < char._x)
         {
            if(fishFood._currentframe == 1)
            {
               fishFood.gotoAndPlay(2);
            }
         }
      }
      if(fishFood._x > 1578)
      {
         fishFood._x = 1578;
      }
      if(fishFood.tipping == false)
      {
         if(fishFood._x >= 1341 && fishFood._x <= 1578)
         {
            fishFood._x += 225 / _loc2_;
         }
      }
   }
}
function makeFishFood()
{
   fishBits.runFishFood();
   if(bFish.fishState != "feeding")
   {
      if(diaryKey._visible == true)
      {
         diaryKey.funcName = "itemHit";
         diaryKey.item = diaryKeyNum;
         diaryKey.id = "hit";
         diaryKey.onRollOver = _root.useArrow;
         diaryKey.onRelease = function()
         {
            char.clickClipTarget(this);
         };
      }
      floatingFood._visible = true;
      bFish.fishState = "feeding";
      oFish.fishState = "feeding";
      yFish.fishState = "feeding";
      bFish.gotoAndPlay("feeding");
      oFish.gotoAndPlay("feeding");
      yFish.gotoAndPlay("feeding");
      bFish.id = "nohit";
      oFish.id = "nohit";
      yFish.id = "nohit";
      if(bFish._x < floatingFood._x)
      {
         bFish.foodTargetX = randRange(floatingFood._x - 60,floatingFood._x - 20);
         bFish.foodTargetY = randRange(floatingFood._y,floatingFood._y + 40);
      }
      else
      {
         bFish.foodTargetX = randRange(floatingFood._x + 20,floatingFood._x + 60);
         bFish.foodTargetY = randRange(floatingFood._y,floatingFood._y + 40);
      }
      if(oFish._x < floatingFood._x)
      {
         oFish.foodTargetX = randRange(floatingFood._x - 60,floatingFood._x - 20);
         oFish.foodTargetY = randRange(floatingFood._y,floatingFood._y + 40);
      }
      else
      {
         oFish.foodTargetX = randRange(floatingFood._x + 20,floatingFood._x + 60);
         oFish.foodTargetY = randRange(floatingFood._y,floatingFood._y + 40);
      }
      if(yFish._x < floatingFood._x)
      {
         yFish.foodTargetX = randRange(floatingFood._x - 60,floatingFood._x - 20);
         yFish.foodTargetY = randRange(floatingFood._y,floatingFood._y + 40);
      }
      else
      {
         yFish.foodTargetX = randRange(floatingFood._x + 20,floatingFood._x + 60);
         yFish.foodTargetY = randRange(floatingFood._y,floatingFood._y + 40);
      }
      bFish.startX = bFish._x;
      bFish.startY = bFish._y;
      oFish.startX = oFish._x;
      oFish.startY = oFish._y;
      yFish.startX = yFish._x;
      yFish.startY = yFish._y;
      bFish.onEnterFrame = fishFeedingOnEF;
      oFish.onEnterFrame = fishFeedingOnEF;
      yFish.onEnterFrame = fishFeedingOnEF;
      floatingFood.onEnterFrame = function()
      {
         if(fishFoodCounter > 200)
         {
            if(diaryKey._visible == true)
            {
               diaryKey.id = "nohit";
               delete diaryKey.onRollOver;
               delete diaryKey.onRelease;
            }
            bFish.fishState = "idle";
            oFish.fishState = "idle";
            yFish.fishState = "idle";
            bFish.gotoAndPlay("idle");
            oFish.gotoAndPlay("idle");
            yFish.gotoAndPlay("idle");
            bFish.id = "hit";
            oFish.id = "hit";
            yFish.id = "hit";
            floatingFood._visible = false;
            fishFoodCounter = 0;
            delete this.onEnterFrame;
         }
      };
   }
}
function buttonClick()
{
   switch(this)
   {
      case onBtn:
         onBtn.gotoAndStop(1);
         offBtn.gotoAndStop(2);
         filterOn = true;
         break;
      case offBtn:
         onBtn.gotoAndStop(2);
         offBtn.gotoAndStop(1);
         filterOn = false;
      default:
         return;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
function electrify()
{
   function fspark()
   {
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   }
   char.avatar.createEmptyMovieClip("sparks",char.avatar.getNextHighestDepth());
   char.avatar.sparks.count = 0;
   char.avatar.sparks._y = -40;
   char.avatar.sparks.onEnterFrame = function()
   {
      this.count++;
      spark = this.createEmptyMovieClip("spark" + this.count,this.count);
      spark.nextX = Math.random() * 120 - 60;
      spark.nextY = Math.random() * 280 - 140;
      spark.lineStyle(1,16777215);
      spark.moveTo(spark.nextX,spark.nextY);
      i = 1;
      while(i <= 3)
      {
         spark.nextX += Math.random() * 24 - 12;
         spark.nextY += Math.random() * 24 - 12;
         spark.lineTo(spark.nextX,spark.nextY);
         i++;
      }
      spark.onEnterFrame = fspark;
   };
}
function unElectrify()
{
   char.avatar.sparks.removeMovieClip();
}
function electrifyAntennae()
{
   function fspark()
   {
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   }
   antennaeSparks.createEmptyMovieClip("sparks",antennaeSparks.getNextHighestDepth());
   antennaeSparks.sparks.count = 0;
   antennaeSparks.sparks._y = -40;
   antennaeSparks.sparks.onEnterFrame = function()
   {
      this.count++;
      if(this.count % 4 == 0)
      {
         spark = this.createEmptyMovieClip("spark" + this.count,this.count);
         spark.nextX = Math.random() * 120 - 60;
         spark.nextY = Math.random() * 280 - 140;
         spark.lineStyle(1,16777215);
         spark.moveTo(spark.nextX,spark.nextY);
         i = 1;
         while(i <= 3)
         {
            spark.nextX += Math.random() * 24 - 12;
            spark.nextY += Math.random() * 24 - 12;
            spark.lineTo(spark.nextX,spark.nextY);
            i++;
         }
         spark.onEnterFrame = fspark;
      }
   };
}
baseGround = 1790;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Living Room Shrunk";
roomNo = 471;
morseKeyNum = 320;
thumbDriveNum = 321;
diaryPageNum = 322;
blankPaperNum = 323;
screwdriverNum = 324;
remoteNum = 325;
diaryKeyNum = 326;
pencilNum = 327;
shoeBoxNum = 328;
batteryNum = 329;
medalNum = 1020;
loadCar();
var inTank = false;
var tankLeft = 970;
var tankRight = 1300;
var fishState = "idle";
var filterOn = true;
var fishFoodMinDist = 65;
var followEase = 0.05;
var fishFoodCounter = 0;
var tempRef;
var counter = 0;
var stuckOnBalloon = false;
var tvIsOn = false;
var staticOn = false;
var staticCounter = 0;
var stuckAngle = 0;
var stuckDist = 0;
var currBalloon;
var charFalling = false;
var catHit = false;
diving = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
