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
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.FunBrain_so.data.ShrinkDialValue > 0)
   {
      startVent();
   }
   else
   {
      vent._visible = false;
      setHeatVentClick();
   }
   if(char.avatar.checkEvent("shrink_tippedGarbage"))
   {
      tipGarbage();
      garbage._rotation = -85;
      startPaper();
   }
   else
   {
      setGarbage();
   }
   i = 1;
   while(i <= 4)
   {
      paper = this["paper" + i];
      paper.gotoAndStop(i);
      i++;
   }
   setBalloons();
   setTelescope();
   setPendulum();
   setTennisBall();
   if(char.avatar.checkItem(thumbDriveNum) || char.avatar.checkEvent("shrink_flushedThumbDrive"))
   {
      thumbDrive._visible = false;
   }
   setFan();
   setSeaMonkeys();
   if(char.avatar.checkEvent("shrink_readBlankPaper"))
   {
      setSchoolNote();
   }
   if(!char.avatar.checkItem(morseKeyNum))
   {
      setMorseKey();
   }
   setPins();
}
function init2()
{
   if(char._x < 1000 && char._y > 1600)
   {
      _root.takeClick._visible = true;
      _root.manualSay(char,"What happened? And why\nis everything so huge!?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         panChar = blimpPlatform;
         blimpPlatform.wait = 0;
         blimpPlatform.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 50)
            {
               delete this.onEnterFrame;
               panChar = char;
               _root.takeClick._visible = false;
            }
         };
      };
   }
}
function startMembershipBlock()
{
   createEmptyMovieClip("membershipCheck",getNextHighestDepth());
   membershipCheck._x = 1700;
   membershipCheck._y = baseGround;
   membershipCheck.onEnterFrame = function()
   {
      if(char._x > this._x + 50)
      {
         _root.takeClick._visible = true;
         char.clickClipTarget(this);
      }
   };
   membershipCheck.targetFunction = function()
   {
      _root.popup("Shrink/nonMemberBlock.swf",true);
      _root.takeClick._visible = false;
   };
}
function stopMembershipCheck()
{
   delete membershipCheck.onEnterFrame;
}
function startVent()
{
   ventIsOn = true;
   vent.t = 0;
   vent.onEnterFrame = function()
   {
      if(Math.random() < 0.5)
      {
         makeMote(this._x + Math.random() * this._width - this._width / 2,this._y,0,-2 - Math.random() * 2);
      }
      this.t += 0.1;
      this._xscale = 100 + 4 * Math.sin(this.t);
   };
}
function setHeatVentClick()
{
   heatVent.onRollOver = _root.useArrow;
   heatVent.onRelease = function()
   {
      _root.manualSay(char,"There\'s a heat vent\nhere, but it doesn\'t seem\nto be on right now.");
   };
}
function makeMote(moteX, moteY, moteVX, moteVY)
{
   mote = bg.createEmptyMovieClip("mote" + bg.getNextHighestDepth(),bg.getNextHighestDepth());
   mote.attachBitmap(moteBitmap,1);
   mote._x = moteX;
   mote._y = moteY;
   mote._alpha = Math.random() * 30 + 50;
   mote.vx = moteVX;
   mote.vy = moteVY;
   mote.onEnterFrame = moveMote;
}
function moveMote()
{
   this.vy += -0.5;
   this._y += this.vy;
   this._alpha -= 0.5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function setGarbage()
{
   i = 1;
   while(i <= 4)
   {
      paper = this["paper" + i];
      paper._visible = false;
      paper.startX = paper._x;
      paper.startY = paper._y;
      paper._x = garbage._x - 100;
      i++;
   }
   garbage.vr = 0;
   garbageWall.startX = garbageWall._x;
   garbage.onEnterFrame = function()
   {
      if(this._rotation < -40)
      {
         this.vr += -0.5;
         tipGarbage();
         char.mouseFollow = false;
      }
      else if(char.currentWallHit == garbageWall && char.pushLeft)
      {
         this.vr = -1;
         garbageWall._x -= 1;
      }
      else
      {
         garbageWall._x = garbageWall.startX;
         this.vr += 0.5;
         if(this._rotation >= 0)
         {
            this._rotation = 0;
            this.vr = 0;
         }
      }
      this._rotation += this.vr;
      if(this._rotation <= -85)
      {
         char.avatar.completeEvent("shrink_tippedGarbage");
         this._rotation = -85;
         this.wait = 0;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 30)
            {
               delete this.onEnterFrame;
               startPaper();
            }
         };
         i = 1;
         while(i <= 4)
         {
            paper = this._parent["paper" + i];
            paper._visible = true;
            paper.onEnterFrame = slidePaper;
            i++;
         }
      }
   };
}
function tipGarbage()
{
   garbageWall.id = null;
   garbagePlatform._x = 3220;
   garbagePlatform._y = 1710;
   garbagePlatform._rotation = 7;
}
function slidePaper()
{
   this._x += (this.startX - this._x) / 8;
}
function startPaper()
{
   if(!ventIsOn)
   {
      return undefined;
   }
   i = 1;
   while(i <= 4)
   {
      paper = this["paper" + i];
      paper.vy = 0;
      paper.ay = 0;
      paper.baseY = paper._y;
      paper.maxY = paper._y - i * 170 - 50;
      paper.t = i;
      paper.onEnterFrame = movePaper;
      paper.platform = attachMovie("PlatformHit","paperPlatform" + i,getNextHighestDepth());
      paper.platform._width = paper._width;
      paper.platform._alpha = 0;
      i++;
   }
}
function movePaper()
{
   if(this._y > this.maxY + 20)
   {
      this.ay = -0.5;
   }
   else if(this._y < this.maxY - 20)
   {
      this.ay = 0.5;
   }
   if(char.currentHit == this.platform)
   {
      this.vy += 0.4;
   }
   this.vy += this.ay;
   this.vy *= 0.95;
   this._y += this.vy;
   if(this._y > this.baseY)
   {
      this._y = this.baseY;
      this.vy = 0;
   }
   this.t += 0.1;
   this._rotation += (4 * Math.sin(this.t) - this._rotation) / 2;
   this.platform._x = this._x;
   this.platform._y = this._y;
   this.platform._rotation = this._rotation;
}
function setBalloons()
{
   i = 1;
   while(i <= 2)
   {
      balloon = this["balloonVector" + i];
      balloon.hit = this["stringHit" + i];
      balloon.baseY = balloon._y;
      balloon.t = i;
      balloon.offsetY = balloon.hit._y - balloon._y;
      balloon.onEnterFrame = moveBalloon;
      i++;
   }
}
function moveBalloon()
{
   this.t += 0.05;
   this._y = this.baseY + 20 * Math.sin(this.t);
   this.hit._y = this._y + this.offsetY;
   if(char.currentSpecialHit == this.hit)
   {
      char._y += Math.cos(this.t);
   }
}
function finishMessage1()
{
   _root.closePopup();
   char.avatar.completeEvent("shrink_receivedMorseMessage1");
   _root.manualSay(char,"She wants me to flush the\nthumb drive. The thief\nmust be coming for it!");
   if(!char.avatar.checkItem(thumbDriveNum))
   {
      _root.takeClick._visible = true;
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(char,"But where is\nthe thumb drive?");
         _root.takeClick._visible = false;
      };
   }
}
function finishMessage2()
{
   _root.closePopup();
   char.avatar.completeEvent("shrink_receivedMorseMessage2");
   _root.takeClick._visible = true;
   _root.manualSay(char,"The thief is Mr. Silva!\nI\'ve got to get to the\nschool and save C.J.!");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
      _root.manualSay(char,"That remote-controlled car might be\nable to get me there, if I can just\nfind a way to get it outside.");
   };
}
function setTelescope()
{
   telescope.viewHit.onRollOver = telescope.dial1.onRollOver = telescope.dial2.onRollOver = _root.useArrow;
   telescope.dial1.platform = telescopePlatform3;
   telescope.dial2.platform = telescopePlatform4;
   telescope.viewHit.platform = telescopePlatform0;
   telescope.viewHit.onRelease = telescope.dial1.onRelease = telescope.dial2.onRelease = function()
   {
      if(Math.abs(this.platform._x - char._x) < 120 && this.platform._y > char._y)
      {
         char.vSpeed = -15;
      }
      else
      {
         char.up();
      }
      char.clickClipTarget(this.platform);
   };
   telescopePlatform0.targetFunction = function()
   {
      if(char.currentHit != telescopePlatform0)
      {
         return undefined;
      }
      telescopeX = telescope.fldValue1.text;
      telescopeY = telescope.fldValue2.text;
      if(char.avatar.checkEvent("shrink_receivedMorseMessage2"))
      {
         _root.manualSay(char,"C.J. said that Mr. Silva is\nthe thief! I\'ve got to get to\nthe school and save her!");
      }
      else if(char.avatar.checkEvent("shrink_receivedMorseMessage1") && !char.avatar.checkEvent("shrink_flushedThumbDrive"))
      {
         _root.manualSay(char,"C.J. wants me to\nflush the thumb drive.\nI\'d better hurry!");
      }
      else if(char.avatar.checkEvent("shrink_readBlankPaper"))
      {
         if(telescopeX == 87 && telescopeY == 16)
         {
            if(char.avatar.checkItem(morseKeyNum))
            {
               _root.popup("Shrink/MorseCode.swf",true,true);
            }
            else
            {
               _root.takeClick._visible = true;
               char.action("duck");
               createEmptyMovieClip("duckCheck",getNextHighestDepth());
               duckCheck.wait = 0;
               duckCheck.onEnterFrame = function()
               {
                  this.wait++;
                  char.avatar.head.eyes.pupils.gotoAndStop("down");
                  if(this.wait > 60)
                  {
                     delete this.onEnterFrame;
                     _root.takeClick._visible = false;
                     _root.manualSay(char,"I see someone sending Morse code\nsignals. If only I had a way to\ndecipher the message...");
                  }
               };
            }
         }
         else
         {
            _root.popup("Shrink/telescope.swf",true,true);
         }
      }
      else
      {
         _root.popup("Shrink/telescope.swf",true,true);
      }
   };
   telescope.platforms = new Array();
   addTelescopePlatform(telescopePlatform0);
   addTelescopePlatform(telescopePlatform1);
   addTelescopePlatform(telescopePlatform2);
   addTelescopePlatform(telescopePlatform3,telescope.dial1,telescope.fldValue1);
   addTelescopePlatform(telescopePlatform4,telescope.dial2,telescope.fldValue2);
   telescope._rotation = 10;
   positionTelescope();
}
function addTelescopePlatform(clip, dialClip, dialField)
{
   clip.dx = clip._x - telescope._x;
   clip.dy = clip._y - telescope._y;
   clip.d = Math.sqrt(clip.dx * clip.dx + clip.dy * clip.dy);
   clip.offsetRadians = Math.atan2(clip.dy,clip.dx);
   clip.offsetRotation = clip._rotation - telescope._rotation;
   telescope.platforms.push(clip);
   if(dialClip)
   {
      clip.dial = dialClip;
      clip.dialField = dialField;
      clip.dialField.text = 50;
      clip.degrees = 0;
      clip.rotationLimit = 720;
      clip.onEnterFrame = checkDial;
   }
}
function checkDial()
{
   if(char.currentHit == this)
   {
      this.onPlatform = true;
      char._x += (this._x - char._x) / 2;
      char._x -= char.speed;
      if(!useTargetControl && char.charState != "jump")
      {
         this.degrees += (- char.speed) / 2;
         this.dial._rotation += (- char.speed) / 2;
      }
      if(this.degrees < - this.rotationLimit)
      {
         this.degrees = - this.rotationLimit;
      }
      else if(this.degrees > this.rotationLimit)
      {
         this.degrees = this.rotationLimit;
      }
      else
      {
         telescope._rotation += (- char.speed) / 120;
         positionTelescope();
      }
      this.dialField.text = Math.floor(this.degrees / (this.rotationLimit / 50) + 50);
   }
}
function positionTelescope()
{
   i = 0;
   var _loc1_;
   var _loc2_;
   while(i < telescope.platforms.length)
   {
      _loc1_ = telescope.platforms[i];
      _loc2_ = 3.141592653589793 * telescope._rotation / 180;
      _loc1_._x = telescope._x + _loc1_.d * Math.cos(_loc2_ + _loc1_.offsetRadians);
      _loc1_._y = telescope._y + _loc1_.d * Math.sin(_loc2_ + _loc1_.offsetRadians);
      _loc1_._rotation = telescope._rotation + _loc1_.offsetRotation;
      i++;
   }
}
function setPendulum()
{
   i = 1;
   while(i <= 5)
   {
      pend = this["pendulum" + i];
      if(i > 1)
      {
         pend.leftBall = this["pendulum" + (i - 1)];
      }
      if(i < 5)
      {
         pend.rightBall = this["pendulum" + (i + 1)];
      }
      pend.vr = 0;
      pend.num = i;
      pend.onEnterFrame = movePendulum;
      i++;
   }
}
function movePendulum()
{
   this.vr += (- this._rotation) / 20;
   this.vr *= 0.98;
   this._rotation += this.vr;
   var _loc2_;
   if(this.rightBall && this.rightBall._rotation > this._rotation && this.vr < this.rightBall.vr)
   {
      _loc2_ = this.vr;
      this.vr = this.rightBall.vr;
      this.rightBall.vr = _loc2_;
   }
   if(this.leftBall && this.leftBall._rotation < this._rotation && this.vr > this.leftBall.vr)
   {
      _loc2_ = this.vr;
      this.vr = this.leftBall.vr;
      this.leftBall.vr = _loc2_;
   }
   if(this.hit.hitTest(char.avatar.hit))
   {
      this.vr += (- char.speed) / 2;
   }
}
function setTennisBall()
{
   tennisBall.vx = 0;
   tennisBall.vy = 0;
   tennisBall.shelfGround = tennisBall._y;
   tennisBall.baseGround = baseGround - 44;
   tennisBall.ground = tennisBall.shelfGround;
   tennisBall.leftLimit = 370;
   tennisBall.rightLimit = rightLimit + 100;
   tennisBall.onEnterFrame = moveTennisBall;
}
function moveTennisBall()
{
   this.dx = this._x - char._x;
   this.dy = this._y - (char._y - 50);
   this.d = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
   if(this.d < this._width / 2)
   {
      this.vx = char.speed;
      this._x += (char._x + (2 * (char._x < this._x) - 1) * (this._width / 2) - this._x) / 4;
   }
   this._x += this.vx;
   this._rotation += this.vx;
   if(this._x < ballPlatform._x - ballPlatform._width / 2 || this._x > ballPlatform._x + ballPlatform._width / 2)
   {
      this.ground = this.baseGround;
   }
   if(this.ground == this.baseGround)
   {
      this.vy += gravity;
      this._y += this.vy;
   }
   if(this._y > this.ground)
   {
      this._y = this.ground;
      this.vy *= -0.8;
      this.vx *= 0.98;
   }
   if(this._x < this.leftLimit)
   {
      this._x = this.leftLimit;
      this.vx *= -0.8;
      if(this._y == this.ground)
      {
         this.vy = -15;
      }
   }
   else if(this._x > this.rightLimit)
   {
      this._x = this.rightLimit;
      this.vx *= -0.8;
   }
}
function setThumbDrive()
{
   thumbDrive.id = "hit";
   thumbDrive.item = thumbDriveNum;
   thumbDrive.funcName = "itemHit";
   thumbDrive.onRollOver = _root.useArrow;
   thumbDrive.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   _root.takeClick._visible = true;
   savedPanMax = _root.panMax;
   _root.panMax = 30;
   thumbDrive.wait = 0;
   thumbDrive.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait == 90)
      {
         panChar = thumbDrive;
      }
      else if(this.wait > 200)
      {
         delete this.onEnterFrame;
         panChar = char;
         _root.panMax = savedPanMax;
         _root.takeClick._visible = false;
      }
   };
}
function setFan()
{
   fanIsDown = false;
   fanIsOn = false;
   fan.pivot.swapDepths(100);
   fan.by = fan._y;
   fan.downLimit = 1610;
   fanPlatform.offsetY = fanPlatform._y - fan._y;
   fanWall.offsetY = fanWall._y - fan._y;
   fanWall.funcName = "wallHit";
   fan.t = 0;
   fan.vr = 0;
   fan.onEnterFrame = moveFan;
   i = 1;
   while(i <= 4)
   {
      blade = fan.attachMovie("FanBlade","blade" + i,100 + i);
      blade.blur = new flash.filters.BlurFilter(0,0);
      blade.num = i;
      blade.inFront = true;
      blade.t = (i - 1) * 3.141592653589793 / 2;
      blade.onEnterFrame = moveBlade;
      i++;
   }
   i = 5;
   while(i <= 8)
   {
      blade = fan.attachMovie("FanBlade2","blade2" + i,100 + i);
      blade.isTopView = true;
      blade.blur = new flash.filters.BlurFilter(0,0);
      blade.num = i;
      blade.inFront = true;
      blade.t = (i - 5) * 3.141592653589793 / 2;
      blade.onEnterFrame = moveBlade;
      i++;
   }
   fan.fanButton.onRollOver = _root.useArrow;
   fan.fanButton.onRelease = function()
   {
      if(char.currentHit == fanTarget)
      {
         fanTarget.targetFunction();
      }
      else
      {
         char.up();
         char.clickClipTarget(fanTarget);
      }
   };
   fanTarget.targetFunction = function()
   {
      char._xscale = - char.charScale;
      if(fanIsDown)
      {
         fanIsOn = !fanIsOn;
         char.action("throw");
         if(fanIsOn)
         {
            fanWall.funcName = "enemyHit";
            dirt._visible = false;
            if(thumbDrive._visible)
            {
               setThumbDrive();
            }
         }
         else
         {
            fanWall.funcName = "wallHit";
         }
      }
      else
      {
         _root.manualSay(char,"I can\'t reach\nit from here.");
      }
   };
   if(char.avatar.checkEvent("shrink_pushedFanDown"))
   {
      fan._y = fan.downLimit;
   }
}
function moveFan()
{
   if(fanIsOn)
   {
      if(this.vr < 0.6)
      {
         this.vr += 0.005;
      }
      if(Math.random() < 0.3)
      {
         makeDirtParticle();
      }
   }
   else if(this.vr > 0)
   {
      this.vr -= 0.01;
   }
   else
   {
      this.vr = 0;
   }
   if(!fanIsDown && char.currentHit == fanPlatform)
   {
      this._y += 2;
   }
   if(this._y >= this.downLimit && !fanIsDown)
   {
      this._y = this.downLimit;
      fanIsDown = true;
      char.avatar.completeEvent("shrink_pushedFanDown");
   }
   fanPlatform._y = this._y + fanPlatform.offsetY;
   fanWall._y = this._y + fanWall.offsetY;
}
function moveBlade()
{
   this.t += fan.vr;
   if(this.isTopView)
   {
      this._y = 215 * Math.cos(this.t);
      this._yscale = Math.abs(100 * Math.sin(this.t));
      this._alpha = 1 * Math.abs(this._yscale);
   }
   else
   {
      this._y = 52 * Math.cos(this.t);
      this._yscale = -100 * Math.cos(this.t);
      this._alpha = 2 * Math.abs(this._yscale);
   }
   if(this.t > 6.283185307179586)
   {
      this.t -= 6.283185307179586;
   }
   if(this.inFront && this.t > 3.141592653589793)
   {
      this.inFront = false;
      this.swapDepths(100 - this.num);
   }
   else if(!this.inFront && this.t < 3.141592653589793)
   {
      this.inFront = true;
      this.swapDepths(100 + this.num);
   }
   this.blur.blurY = 60 * fan.vr * Math.sin(this.t) + 30 * fan.vr;
   this.filters = [this.blur];
}
function makeDirtParticle()
{
   dp = dirtContainer.attachMovie("DirtParticle","dp" + dirtContainer.getNextHighestDepth(),dirtContainer.getNextHighestDepth());
   dp._x = Math.random() * dirtContainer.area._width / 2;
   dp._y = dp.by = Math.random() * dirtContainer.area._height;
   dp.maxScale = Math.random() * 100 + 50;
   dp._rotation = Math.random() * 360;
   dp._xscale = dp._yscale = 0;
   dp.t = 0;
   dp.vx = 0;
   dp.onEnterFrame = moveDirtParticle;
}
function moveDirtParticle()
{
   this.t += this.vx / 20;
   if(this.vx < 20)
   {
      this.vx += 2;
   }
   this._x += this.vx;
   this._y = this.by + 5 * Math.sin(this.t);
   this._rotation += this.vx;
   this._xscale = this._yscale += (this.maxScale - this._xscale) / 4;
   if(this._x > 1500)
   {
      this.removeMovieClip();
   }
}
function setSeaMonkeys()
{
   i = 1;
   while(i <= 3)
   {
      sm = this["seaMonkey" + i];
      sm.vx = 0;
      sm.vy = 0;
      sm.t = i;
      sm.leftLimit = seaBox._x - seaBox._width / 2;
      sm.rightLimit = seaBox._x + seaBox._width / 2;
      sm.upLimit = seaBox._y - seaBox._height / 2;
      sm.downLimit = seaBox._y + seaBox._height / 2;
      sm.offsetX = 0;
      sm.offsetY = 0;
      sm.onEnterFrame = moveSeaMonkey;
      i++;
   }
}
function moveSeaMonkey()
{
   if(Math.random() * 5 < 1)
   {
      this.offsetX = Math.random() * 0.6 - 0.3;
      this.offsetY = Math.random() * 0.6 - 0.3;
   }
   this.dx = char._x - this._x;
   this.dy = char._y - 100 - this._y;
   if(Math.abs(this.dx) < 150 && Math.abs(this.dy) < 150)
   {
      this.vx += this.dx / 100 + this.offsetX;
      this.vy += this.dy / 100 + this.offsetY;
   }
   else
   {
      this.vx += this.offsetX;
      this.vy += this.offsetY;
   }
   this.t += this.vx / 4;
   this.vy += 2 * Math.sin(this.t);
   this.vx *= 0.9;
   this.vy *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation = 20 * Math.sin(this.t);
   this.head._rotation = (- this._rotation) * this._xscale / 100;
   if(this.vx < 0)
   {
      this._xscale = 100;
   }
   else
   {
      this._xscale = -100;
   }
   if(this._x < this.leftLimit)
   {
      this._x = this.leftLimit;
      this.vx = 0;
   }
   else if(this._x > this.rightLimit)
   {
      this._x = this.rightLimit;
      this.vx = 0;
   }
   if(this._y < this.upLimit)
   {
      this._y = this.upLimit;
      this.vy = 0;
   }
   else if(this._y > this.downLimit)
   {
      this._y = this.downLimit;
      this.vy = 0;
   }
}
function setSchoolNote()
{
   schoolNote.onRollOver = _root.useArrow;
   schoolNote.onRelease = function()
   {
      _root.manualSay(char,"PS 101... I think that\'s\nthe name of the school.");
   };
}
function setMorseKey()
{
   morseKey.onRollOver = _root.useArrow;
   morseKey.onRelease = function()
   {
      char.clickClipTarget(morseKeyTarget);
   };
   morseKeyTarget.targetFunction = function()
   {
      morseKey._visible = false;
      char.avatar.getItem(morseKeyNum);
      _root.pickedItem = morseKeyNum;
      _root.popup("getcard.swf");
   };
}
function setPins()
{
   i = 1;
   while(i <= 8)
   {
      pin = this["pin" + i];
      pin.platform = this["pinPlatform" + i];
      pin.onRollOver = _root.useArrow;
      pin.onRelease = function()
      {
         char.up();
         char.clickClipTarget(this.platform);
      };
      i++;
   }
}
var moteBitmap = new flash.display.BitmapData(2,2,false,4294967295);
baseGround = 1865;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "CJs Bedroom Left";
roomNo = 473;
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
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
