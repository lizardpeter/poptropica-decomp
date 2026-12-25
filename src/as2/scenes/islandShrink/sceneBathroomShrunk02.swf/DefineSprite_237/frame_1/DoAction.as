function loadCar()
{
   if(car == undefined)
   {
      createEmptyMovieClip("car", getNextHighestDepth());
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
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char1._visible = false;
   char2._visible = false;
   largeShadow._visible = false;
   _root.convertToBitmap(duck.duckie, true);
   _root.convertToBitmap(box2.soap, true);
   _root.convertToBitmap(toilet_mc, false);
   _root.convertToBitmap(toiletshadow, false);
   _root.convertToBitmap(tubforeground, false);
   _root.makeBitmap(shadowsVector, this, shadows, rightLimit, downLimit, true, 16777215);
   _root.makeBitmap(bgVector, this, shaker, rightLimit, downLimit, true, 16777215);
   shaker.createEmptyMovieClip("mc1_0", 10);
   shaker.createEmptyMovieClip("mc2_0", 11);
   newBMD = new BitmapData(shaker.mc0_0._width, shaker.mc0_0._height, true, 16777215);
   newBMD.draw(shaker.mc0_0);
   shaker.mc1_0.attachBitmap(newBMD, 1);
   shaker.mc2_0.attachBitmap(newBMD, 1);
   shaker.mc1_0._xscale = -100;
   shaker.mc1_0._x = shaker.mc0_0._width * 2;
   shaker.mc2_0._x = shaker.mc0_0._width * 2;
   shaker._visible = false;
   fg._visible = false;
   shadows._visible = true;
   toiletshadow._visible = true;
   swimHit.vy = -0.5;
   bubbles_mc._alpha = 0;
   bubbles_mc._yscale = 0;
   mycnt = 0;
   for(b = 0; b < 5; b++)
   {
      bubbles_mc["b" + b].vx = getRandom(-6, -3);
      bubbles_mc["b" + b].xbase = bubbles_mc["b" + b]._x;
   }
   for(i = 0; i < 3; i++)
   {
      this["dh" + i].startY = this["dh" + i]._y;
   }
   duck.startY = duck._y;
   code.DynamicRegistration.initialize(hp0);
   hp0.setRegistration(78, 14);
   knob = this.bb1;
   knob.platform = this.bp1;
   knob.revolutions = 0;
   handle_mc.onEnterFrame = moveHandle;
   toilethit.onEnterFrame = moveToilet;
   knob.onEnterFrame = movePlatform;
   speedCnt = 10;
   waterflowing = false;
   swim_mc.startY = swim_mc._y;
   if(char.avatar.FunBrain_so.data.shrink_tubWaterOn == 1)
   {
      waterflowing = true;
      water_mc.gotoAndPlay("flow");
      bb1.revolutions = 10;
      swim_mc._y = 900;
      swimHit._y = 900;
   }
   if(char.avatar.FunBrain_so.data.shrink_bathroomLightsOff == 1)
   {
      fg._visible = true;
      shadows._visible = false;
      toiletshadow._visible = false;
   }
   if(char.avatar.FunBrain_so.data.shrink_barSoapX)
   {
      box2._x = char.avatar.FunBrain_so.data.shrink_barSoapX;
      box2._y = char.avatar.FunBrain_so.data.shrink_barSoapY;
   }
   else
   {
      char.avatar.FunBrain_so.data.shrink_barSoapX = box2._x = 2410;
      char.avatar.FunBrain_so.data.shrink_barSoapY = box2._y = 465;
   }
}
function init2()
{
}
function useThumbDrive()
{
   if(char.currentHit == toiletHit)
   {
      if(!char.avatar.checkEvent("shrink_uploadedThumbDrive"))
      {
         _root.manualSay(char, "I should back up this data\nbefore destroying it!");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.takeClick._visible = false;
         };
      }
      else
      {
         _root.takeClick._visible = true;
         char2.interaction = "none";
         _root.pickedItem = thumbDriveNum;
         char.avatar.deleteItem(thumbDriveNum);
         char.avatar.completeEvent("shrink_toiletThumbDrive");
         _root.giveTarget = char2;
         _root.popup("givecard.swf");
         _root.popupBack._visible = false;
         char2.giveFunction = function()
         {
            _root.popupClose.btnClose.onRelease();
            _root.manualSay(char, "I need to flush this, fast!");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
            };
         };
      }
   }
   else
   {
      _root.manualSay(char, "This is not a good place\nto use the thumb drive.");
   }
}
function flushedDrive()
{
   _root.takeClick._visible = true;
   panChar = panSilva;
   _root.manualSay(char1, "Drat! Where did she hide\nthat cursed thumb drive?");
   showShadow();
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      panChar = char;
      _root.manualSay(char, "Phew! That was close. Now I\nshould get back to the\ntelescope and see if C.J. has\nany more messages for me.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         largeShadow._visible = false;
      };
   };
}
function returnPan()
{
   _root.takeClick._visible = true;
   panChar = panWater;
   pauseIt = setInterval(function()
   {
      clearInterval(pauseIt);
      _root.takeClick._visible = false;
      panChar = char;
   }, 2000);
}
function movePlatform()
{
   if(char.vSpeed > 0)
   {
      speedCnt = 0;
   }
   if(char.currentHit == this.platform && char.vSpeed == 0 && speedCnt == 10)
   {
      char._x -= char.speed;
      if(char.speed > 0)
      {
         if(this._currentframe == 10)
         {
            this.gotoAndStop(1);
         }
         if(this.revolutions < 10)
         {
            this.nextFrame();
            if(this._currentframe == 10)
            {
               this.revolutions++;
               this.gotoAndStop(1);
            }
         }
      }
      else if(char.speed < 0)
      {
         if(this._currentframe == 1)
         {
            this.gotoAndStop(10);
         }
         if(this.revolutions > 0)
         {
            this.prevFrame();
            if(this._currentframe == 1)
            {
               this.revolutions--;
               this.gotoAndStop(10);
            }
         }
      }
   }
   else if(char.currentHit == this.platform && char.vSpeed == 0 && speedCnt < 10)
   {
      speedCnt++;
   }
   if(bb1.revolutions > 0)
   {
      if(waterflowing == false)
      {
         water_mc.gotoAndPlay(2);
         waterflowing = true;
         char.avatar.FunBrain_so.data.shrink_tubWaterOn = 1;
         returnPan();
      }
      if(waterflowing == true && swim_mc._y > 900)
      {
         swim_mc._y -= 1.2;
      }
   }
   else if(waterflowing == true && bb1.revolutions == 0)
   {
      returnPan();
      water_mc.gotoAndPlay("done");
      waterflowing = false;
      char.avatar.FunBrain_so.data.shrink_tubWaterOn = 0;
   }
   else if(waterflowing == false && swim_mc._y < swim_mc.startY)
   {
      swim_mc._y += 0.2;
   }
   if(swim_mc._y < swim_mc.startY - 80)
   {
      if(waterflowing == true)
      {
         makeBubbles();
      }
      if(swim_mc._y <= 901)
      {
         swimHit._y += swimHit.vy;
         swimHit.vy += 0.004 * (swim_mc._y - swimHit._y);
         if(Math.abs(swimHit.vy) > 0.5)
         {
            swimHit.vy *= 0.6;
         }
      }
      else
      {
         swimHit._y = swim_mc._y;
      }
      if(bubbles_mc._yscale < 100)
      {
         bubbles_mc._alpha++;
         bubbles_mc._yscale++;
      }
   }
   else
   {
      swimHit._y = swim_mc.startY;
      if(bubbles_mc._yscale > 0)
      {
         bubbles_mc._alpha--;
         bubbles_mc._yscale--;
      }
   }
   if(swim_mc.hitTest(duck) && swim_mc._y < duck.startY)
   {
      duck._y = swimHit._y;
   }
   for(i = 0; i < 3; i++)
   {
      this._parent["dh" + i]._y = duck._y - (duck.startY - this._parent["dh" + i].startY);
   }
   bubbles_mc._y = swim_mc._y - 40;
   for(b = 0; b < 5; b++)
   {
      bubbles_mc["b" + b]._x += bubbles_mc["b" + b].vx;
      bubbles_mc["b" + b].vx += 0.004 * (bubbles_mc["b" + b].xbase - bubbles_mc["b" + b]._x);
      if(Math.abs(bubbles_mc["b" + b].vx) > 1)
      {
         bubbles_mc["b" + b].vx *= 0.8;
      }
   }
   char.avatar.FunBrain_so.data.shrink_barSoapX = box2._x;
   char.avatar.FunBrain_so.data.shrink_barSoapY = box2._y;
}
function makeBubbles()
{
   if(bubbleCnt == 20)
   {
      bubbleCnt = 0;
      d = floatbubbles_mc.getNextHighestDepth();
      aPuff = floatbubbles_mc.attachMovie("aPuff", "aPuff" + d, d);
      aPuff._xscale = aPuff._yscale = 80 + Math.random() * 80;
      aPuff._x = getRandom(-500, 500);
      aPuff._alpha = 80 + Math.random() * 20;
      aPuff.gotoAndStop(random(5) + 1);
      aPuff.onEnterFrame = function()
      {
         this._y -= floatUpSpeed;
         this._x = this._x - Math.floor(Math.random() * 2 - 1) - Math.random() * 2;
         if(this._y <= -1000)
         {
            this.removeMovieClip();
         }
      };
   }
   else
   {
      bubbleCnt++;
   }
}
function moveHandle()
{
   if(char.currentHit == hp0 && handle_mc._rotation > -33)
   {
      handle_mc._rotation -= 0.5 * hspeed;
      hp0._rotation2 = hp0._rotation - 0.5 * hspeed;
      hspeed += 2;
      if(hspeed > 15)
      {
         hspeed = 15;
      }
   }
   else if(char.currentHit != hp0 && handle_mc._rotation < 0)
   {
      flushedDone = false;
      handle_mc._rotation += 0.8 * hspeed;
      hp0._rotation2 = hp0._rotation + 0.8 * hspeed;
      hspeed += 2;
      if(hspeed > 20)
      {
         hspeed = 20;
      }
   }
   else if(char.currentHit == hp0 && handle_mc._rotation <= -33 && flushedDone != true)
   {
      _root.takeClick._visible = true;
      flushedDone = true;
      if(char.avatar.checkEvent("shrink_toiletThumbDrive"))
      {
         if(!char.avatar.checkEvent("shrink_flushedThumbDrive") && handle_mc._rotation < -30)
         {
            char.avatar.completeEvent("shrink_flushedThumbDrive");
            shakeScreen(1);
         }
         else
         {
            shakeScreen(0);
         }
      }
      else
      {
         shakeScreen(0);
      }
   }
   else if(char.currentHit == hp0 && handle_mc._rotation <= -33)
   {
   }
   else
   {
      flushedDone = false;
      hspeed = 1;
   }
}
function moveToilet()
{
   if(char.currentHit == this && tcnt > 50)
   {
      toilet_roll.play();
      paperpiece.play();
      toilethit._y = baseGround + 500;
   }
   else if(char.currentHit == this)
   {
      tcnt++;
   }
   else if(char._y < 562)
   {
      toilethit._y = 562;
      tcnt = 0;
   }
}
function moveDuck()
{
   if(swim_mc.hitTest(this) && swim_mc._y < duck.startY)
   {
      duck._y = swimHit._y;
      if(char.currentHit == dp0 && duck._rotation > -40 && duck.moving == false)
      {
         inc = -1;
         duck.moving = true;
         dspeed += 1;
         if(hspeed > 10)
         {
            hspeed = 10;
         }
      }
      else if((char.currentHit == dp2 || char.currentHit == dp3) && duck._rotation < 40 && duck.moving == false)
      {
         inc = 1;
         dspeed += 1;
         duck.moving = true;
         if(dspeed > 10)
         {
            dspeed = 10;
         }
      }
      else if(duck.moving == true && duck._rotation <= -40)
      {
         duck.moving = false;
         inc = 1;
         dspeed += 0.1;
      }
      else if(duck.moving == true && duck._rotation >= 40)
      {
         duck.moving = false;
         inc = -1;
         dspeed += 0.1;
      }
      else if(duck.moving == true)
      {
         dspeed += 1;
         if(hspeed > 10)
         {
            hspeed = 10;
         }
      }
      else if(duck._rotation > 5 && duck.moving == false)
      {
         inc = -1;
         dspeed += 0.1;
         if(dspeed > 2)
         {
            dspeed = 2;
         }
      }
      else if(duck._rotation < -5 && duck.moving == false)
      {
         inc = 1;
         dspeed += 0.1;
         if(dspeed > 2)
         {
            dspeed = 2;
         }
      }
      else
      {
         inc = 0;
         dspeed = 1;
      }
      duck._rotation += inc * dspeed;
      dp0._rotation2 = dp0._rotation + inc * dspeed;
      dp1._rotation2 = dp1._rotation + inc * dspeed;
      dp2._rotation2 = dp2._rotation + inc * dspeed;
      dp3._rotation2 = dp3._rotation + inc * dspeed;
   }
   else
   {
      duck.moving = false;
      if(duck._rotation > 5)
      {
         inc = -1;
         dspeed += 0.1;
         if(dspeed > 2)
         {
            dspeed = 2;
         }
      }
      else if(duck._rotation < -5)
      {
         inc = 1;
         dspeed += 0.1;
         if(dspeed > 2)
         {
            dspeed = 2;
         }
      }
      else
      {
         inc = 0;
         dspeed = 1;
      }
      duck._rotation += inc * dspeed;
      dp0._rotation2 = dp0._rotation + inc * dspeed;
      dp1._rotation2 = dp1._rotation + inc * dspeed;
      dp2._rotation2 = dp2._rotation + inc * dspeed;
      dp3._rotation2 = dp3._rotation + inc * dspeed;
   }
   if((duck._rotation > 5 || duck._rotation < -5) && duck.moving == false || duck.moving == true)
   {
      for(i = 0; i < 4; i++)
      {
         this._parent["dp" + i]._y2 = duck._y + 1000;
      }
   }
   else
   {
      for(i = 0; i < 4; i++)
      {
         this._parent["dp" + i]._y2 = duck._y;
      }
   }
}
function getRandom(min, max)
{
   randno = Math.ceil(Math.random() * (max - min)) + min;
   return randno;
}
function shakeScreen(num) /*: 3 0 */
{
   shaker._visible = true;
   shaker.t = 0;
   shaker.cnt = 0;
   shaker.num = num;
   shaker.onEnterFrame = function()
   {
      if(this.cnt > 50)
      {
         delete this.onEnterFrame;
         if(this.num == 0)
         {
            _root.manualSay(char, "That flush was long overdue.");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.takeClick._visible = false;
            };
         }
         else
         {
            flushedDrive();
         }
         shaker._visible = false;
      }
      else
      {
         this.cnt++;
         this.t += 1.5;
         _y = 2 * Math.sin(this.t);
      }
   };
}
function showShadow()
{
   largeShadow._visible = true;
   largeShadow.onEnterFrame = function()
   {
      this.vx = this._x / 8;
      if(this.vx > 3)
      {
         this.vx = 3;
      }
      this._x -= this.vx;
      if(this._x <= 3090)
      {
         delete this.onEnterFrame;
      }
   };
}
baseGround = 1155;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bathroom Shrunk 02";
roomNo = 472;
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
fg.mc1_0._x += 1;
_root.loadSceneChars(2);
newspaper.onRollOver = _root.useArrow;
newspaper.onRelease = function()
{
   char.clickClipTarget(this);
   char.avatar.completeEvent("shrink_readBathroomPaper");
   _root.manualSay(char, "Interesting article.");
   char.sayFunction = function()
   {
      delete this.sayFunction;
   };
};
floatUpSpeed = 10;
bubbleCnt = 0;
