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
   _root.nextFrame();
}
function init()
{
   _root.convertToBitmap(topVector, false);
   _root.convertToBitmap(box2.hairbrush, false);
   _root.convertToBitmap(haircap, false);
   _root.convertToBitmap(pumptop, false);
   _root.convertToBitmap(hairdryer_mc.dryer, true);
   _root.convertToBitmap(fog_mc.fogr, false);
   _root.convertToBitmap(fog_mc.fogl, false);
   _root.convertToBitmap(fog_mc.diarytextl, false);
   _root.convertToBitmap(fog_mc.diarytextr, false);
   _root.makeBitmap(shadowsVector, this, shadows, rightLimit, downLimit, true, 16777215);
   for(i = 0; i < 4; i++)
   {
      lever = this["lever" + i];
      lever.platform = this["lp" + i];
      lever.wall = this["wh" + i];
      lever.mirror = this["lever" + i + "Mirror"];
      lever.topY = topYArray[i];
      lever.botY = botYArray[i];
      lever.interact = interactArray[i];
      lever.onEnterFrame = moveLever;
   }
   for(i = 0; i < 2; i++)
   {
      knob = this["bb" + i];
      knob.platform = this["bp" + i];
      knob.revolutions = 0;
      knob.onEnterFrame = movePlatform;
   }
   speedCnt = 10;
   waterflowing = false;
   doColdOn = false;
   doHotOn = false;
   fanOff = false;
   code.DynamicRegistration.initialize(windVis);
   windVis.setRegistration(-63, 137);
   code.DynamicRegistration.initialize(hp0);
   hp0.setRegistration(77, 102);
   code.DynamicRegistration.initialize(hp1);
   hp1.setRegistration(-35, 102);
   code.DynamicRegistration.initialize(hp2);
   hp2.setRegistration(-134, 111);
   code.DynamicRegistration.initialize(hp3);
   hp3.setRegistration(-137, 131);
   code.DynamicRegistration.initialize(hp4);
   hp4.setRegistration(86, 102);
   code.DynamicRegistration.initialize(tracer);
   tracer.setRegistration(-133, -156);
   windHit.sx = windHit._x + 38;
   hairdryer_mc.onEnterFrame = moveDryer;
   smoke_mc.onEnterFrame = moveSmoke;
   if(char.avatar.FunBrain_so.data.shrink_bathroomLightsOff == 1)
   {
      fg._visible = true;
      shadows._visible = true;
      lever0._y = lp0._y = 1075;
      lever0.activated = true;
      wh0._y = 1097;
   }
   if(char.avatar.FunBrain_so.data.shrink_bathroomFanOff == 1)
   {
      lever1._y = lp1._y = 1075;
      lever1.activated = true;
      wh1._y = 1097;
      fanOff = true;
   }
   if(char.avatar.FunBrain_so.data.shrink_coldWaterOn == 1 || char.avatar.FunBrain_so.data.shrink_hotWaterOn == 1)
   {
      waterflowing = true;
      water_mc.gotoAndPlay("flow");
      if(char.avatar.FunBrain_so.data.shrink_coldWaterOn == 1)
      {
         bb0.revolutions = 10;
         doColdOn = true;
      }
      if(char.avatar.FunBrain_so.data.shrink_hotWaterOn == 1)
      {
         bb1.revolutions = 10;
         doHotOn = true;
      }
   }
   if(char.avatar.FunBrain_so.data.shrink_bathroomDryerColdOn == 1)
   {
      hairdryer_mc.bluebtn.gotoAndStop(10);
      hairdryer_mc.bluebtn.bstate = 1;
   }
   if(char.avatar.FunBrain_so.data.shrink_bathroomDryerHotOn == 1)
   {
      hairdryer_mc.redbtn.gotoAndStop(10);
      hairdryer_mc.redbtn.bstate = 1;
   }
   if(char.avatar.FunBrain_so.data.shrink_hdRotation)
   {
      hairdryer_mc._rotation = char.avatar.FunBrain_so.data.shrink_hdRotation;
      windVis._rotation2 = char.avatar.FunBrain_so.data.shrink_windVisRotation;
      hp0._rotation2 = char.avatar.FunBrain_so.data.shrink_hp0Rotation;
      hp1._rotation2 = char.avatar.FunBrain_so.data.shrink_hp1Rotation;
      hp2._rotation2 = char.avatar.FunBrain_so.data.shrink_hp2Rotation;
      hp3._rotation2 = char.avatar.FunBrain_so.data.shrink_hp3Rotation;
      hp4._rotation2 = char.avatar.FunBrain_so.data.shrink_hp4Rotation;
      tracer._rotation2 = char.avatar.FunBrain_so.data.shrink_tracerRotation;
   }
   if(char.avatar.FunBrain_so.data.shrink_hbrushX)
   {
      box2._x = char.avatar.FunBrain_so.data.shrink_hbrushX;
      box2._y = char.avatar.FunBrain_so.data.shrink_hbrushY;
   }
   else
   {
      char.avatar.FunBrain_so.data.shrink_hbrushX = box2._x = 2700;
      char.avatar.FunBrain_so.data.shrink_hbrushY = box2._y = 1247;
   }
}
function init2()
{
}
function setMirrors() /*: 3 */
{
   mirrorPic = new flash.display.BitmapData(mirrorClip._width, mirrorClip._height, true, 16777215);
   mirrorClip.attachBitmap(mirrorPic, 1, true, true);
   mirrorPic.draw(sinkVector);
   mirrorClip._alpha = 15;
   mirrorClip._x -= char._width + 25;
   mirrorClip._y += 25;
   lever2Pic = new flash.display.BitmapData(lever2Mirror._width, lever2Mirror._height, true, 16777215);
   lever2Mirror.attachBitmap(lever2Pic, 1, true, true);
   lever2Pic.draw(lever2);
   lever2Mirror._alpha = 15;
   lever3Pic = new flash.display.BitmapData(lever3Mirror._width, lever3Mirror._height, true, 16777215);
   lever3Mirror.attachBitmap(lever3Pic, 1, true, true);
   lever3Pic.draw(lever3);
   lever3Mirror._alpha = 15;
   toothPic = new flash.display.BitmapData(toothbrushMirror._width, toothbrushMirror._height, true, 16777215);
   toothbrushMirror.attachBitmap(toothPic, 1, true, true);
   toothPic.draw(toothbrushes);
   toothbrushMirror._alpha = 15;
   charMirror_mc.onEnterFrame = function()
   {
      var _loc2_ = new flash.display.BitmapData(charMirror_mc.charMirror._width, charMirror_mc.charMirror._height, true, 16777215);
      charMatrix = new flash.geom.Matrix();
      charMatrix.translate(char._width, char._height);
      charMirror_mc.charMirror.attachBitmap(_loc2_, 1, true, true);
      _loc2_.draw(char, charMatrix);
      this._alpha = 15;
      this._y = char._y - char._height - 40;
      if(char._xscale < 0)
      {
         this.charMirror._xscale = -100;
         this._x = char._x + char._width + 40;
      }
      else
      {
         this.charMirror._xscale = 100;
         this._x = char._x - 40;
      }
   };
}
function moveLever()
{
   if(char.currentHit == this.platform && char.vSpeed == 0)
   {
      if(this.interact == "spray" || this.interact == "drop")
      {
         this.moving = false;
      }
      else
      {
         this.moving = true;
         this.dir = 0;
      }
      this.activated = false;
      this._y = this.platform._y += (this.botY - this._y) / 8;
      this.wall._y = this.platform._y + 22;
      this.mirror._y = this._y - 40;
      if(this.interact == "drop")
      {
         drop._y = this.platform._y + 16;
      }
      if(this.interact == "spray" && this.activated == false)
      {
         this.activated = true;
         doSpray();
      }
      if(this.interact == "drop" && this.done != 1)
      {
         this.done = 1;
         drip.gotoAndPlay(2);
      }
      if(this.interact == "light" && this.activated == false && this._y >= this.botY - 1)
      {
         fg._visible = true;
         shadows._visible = true;
         char.avatar.FunBrain_so.data.shrink_bathroomLightsOff = 1;
         this.activated = true;
         this.moving = false;
      }
      if(this.interact == "fan" && char.avatar.FunBrain_so.data.shrink_bathroomFanOff != 1 && this._y >= this.botY - 1)
      {
         char.avatar.FunBrain_so.data.shrink_bathroomFanOff = 1;
         this.activated = true;
         this.moving = false;
         fanOff = true;
         _root.manualSay(char, "Sounds like the ventilation\nfan just turned off.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
         };
      }
   }
   else if(char.avatar.head.hitTest(this.wall) && char.vSpeed <= 0)
   {
      this.dir = 1;
      this.moving = true;
   }
   else if(this.interact == "spray" || this.interact == "drop" || this.moving == true)
   {
      if(this.dir == 0)
      {
         this._y = this.platform._y += (this.botY - this._y) / 8;
         this.wall._y = this.platform._y + 22;
         if(this._y >= this.botY - 1)
         {
            if(this.interact == "light" && this.activated == false)
            {
               fg._visible = true;
               shadows._visible = true;
               char.avatar.FunBrain_so.data.shrink_bathroomLightsOff = 1;
            }
            if(this.interact == "fan" && char.avatar.FunBrain_so.data.shrink_bathroomFanOff != 1)
            {
               char.avatar.FunBrain_so.data.shrink_bathroomFanOff = 1;
               fanOff = true;
               _root.manualSay(char, "Sounds like the ventilation\nfan just turned off.");
               char.sayFunction = function()
               {
                  delete this.sayFunction;
               };
            }
            this.activated = true;
            this.moving = false;
         }
      }
      else
      {
         this._y = this.platform._y += (this.topY - this._y) / 4;
         this.wall._y = this.platform._y + 22;
         if(this.interact == "drop")
         {
            drop._y = this.platform._y + 16;
            this.done = 0;
         }
         if(this._y <= this.topY + 1)
         {
            if(this.interact == "light" && this.activated == true)
            {
               fg._visible = false;
               shadows._visible = false;
               char.avatar.FunBrain_so.data.shrink_bathroomLightsOff = 0;
            }
            if(this.interact == "fan" && this.activated == true)
            {
               char.avatar.FunBrain_so.data.shrink_bathroomFanOff = 0;
               fanOff = false;
               _root.manualSay(char, "Sounds like the fan is back on.");
               char.sayFunction = function()
               {
                  delete this.sayFunction;
               };
            }
            this.activated = false;
            this.moving = false;
         }
      }
      if(this.interact == "spray")
      {
         delete spray_mc.onEnterFrame;
      }
   }
   char.avatar.FunBrain_so.data.shrink_hbrushX = box2._x;
   char.avatar.FunBrain_so.data.shrink_hbrushY = box2._y;
}
function doSpray()
{
   spray_mc.onEnterFrame = function()
   {
      sd = this.getNextHighestDepth();
      sPuff = this.attachMovie("sPuff", "sPuff" + sd, sd);
      sPuff._xscale = sPuff._yscale = Math.random() * 50;
      sPuff._y = Math.random() * 20;
      sPuff._x = 0 - Math.random() * 10;
      sPuff._alpha = 40 + Math.random() * 60;
      sPuff.onEnterFrame = function()
      {
         this._xscale = this._yscale = this._yscale + Math.random() * 20 + 20;
         this._alpha -= 5;
         this._y = this._y - Math.floor(Math.random() * 5 - 1) - Math.random() * 5;
         this._x -= 10;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
   };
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
   if(bb0.revolutions > 0 || bb1.revolutions > 0)
   {
      if(waterflowing == false)
      {
         water_mc.gotoAndPlay(2);
         waterflowing = true;
      }
      if(bb0.revolutions > 0 && doColdOn != true)
      {
         char.avatar.FunBrain_so.data.shrink_coldWaterOn = 1;
         doColdOn = true;
      }
      if(bb1.revolutions > 0 && doHotOn != true)
      {
         char.avatar.FunBrain_so.data.shrink_hotWaterOn = 1;
         doHotOn = true;
      }
   }
   else if(waterflowing == true && bb0.revolutions == 0 && bb1.revolutions == 0)
   {
      water_mc.gotoAndPlay("done");
      waterflowing = false;
   }
   if(bb0.revolutions == 0 && doColdOn == true)
   {
      char.avatar.FunBrain_so.data.shrink_coldWaterOn = 0;
      doColdOn = false;
   }
   else if(bb1.revolutions == 0)
   {
      char.avatar.FunBrain_so.data.shrink_hotWaterOn = 0;
      doHotOn = false;
   }
}
function moveDryer()
{
   if(char._x < 1670 && char._y < 1475)
   {
      if(char.currentHit == hp0 && hairdryer_mc._rotation > 0)
      {
         hairdryer_mc._rotation -= 0.1 * hspeed;
         windVis._rotation2 = windVis._rotation - 0.1 * hspeed;
         hp0._rotation2 = hp0._rotation - 0.1 * hspeed;
         hp1._rotation2 = hp1._rotation - 0.1 * hspeed;
         hp2._rotation2 = hp2._rotation - 0.1 * hspeed;
         hp3._rotation2 = hp3._rotation - 0.1 * hspeed;
         hp4._rotation2 = hp4._rotation - 0.1 * hspeed;
         tracer._rotation2 = tracer._rotation - 0.1 * hspeed;
         hspeed += 1;
         if(hspeed > 10)
         {
            hspeed = 10;
         }
      }
      else if((char.currentHit == hp1 || char.currentHit == hp2 || char.currentHit == hp3) && hairdryer_mc._rotation < 38)
      {
         hairdryer_mc._rotation += 0.1 * hspeed;
         windVis._rotation2 = windVis._rotation + 0.1 * hspeed;
         hp0._rotation2 = hp0._rotation + 0.1 * hspeed;
         hp1._rotation2 = hp1._rotation + 0.1 * hspeed;
         hp2._rotation2 = hp2._rotation + 0.1 * hspeed;
         hp3._rotation2 = hp3._rotation + 0.1 * hspeed;
         hp4._rotation2 = hp4._rotation + 0.1 * hspeed;
         tracer._rotation2 = tracer._rotation + 0.1 * hspeed;
         hspeed += 1;
         if(hspeed > 10)
         {
            hspeed = 10;
         }
      }
      else
      {
         hspeed = 1;
      }
      curRotDif = -45 - windVis._rotation;
      curRDif = curRotDif / 100 * 2;
      if(curRDif > 1)
      {
         curRDif = 0.8;
      }
      windHit._height = windVis._height * (1 + (1 - curRDif));
      windHit._x = windHit.sx - curRotDif;
      windVis.maxspread = 82 + Math.ceil(hairdryer_mc._rotation) * 4;
      if(hairdryer_mc.redbtn.bstate == 1 || hairdryer_mc.bluebtn.bstate == 1)
      {
         windVis.haspower = true;
         windHit._y = 902;
      }
      else
      {
         windVis.haspower = false;
         windHit._y = -500;
      }
      txt = hairdryer_mc._rotation;
      if(char._x <= 570)
      {
         _root.takeClick._visible = true;
         delete hairdryer_mc.onEnterFrame;
         char.onEnterFrame = moveChar;
      }
      char.avatar.FunBrain_so.data.shrink_hdRotation = hairdryer_mc._rotation;
      char.avatar.FunBrain_so.data.shrink_windVisRotation = windVis._rotation;
      char.avatar.FunBrain_so.data.shrink_hp0Rotation = hp0._rotation;
      char.avatar.FunBrain_so.data.shrink_hp1Rotation = hp1._rotation;
      char.avatar.FunBrain_so.data.shrink_hp2Rotation = hp2._rotation;
      char.avatar.FunBrain_so.data.shrink_hp3Rotation = hp3._rotation;
      char.avatar.FunBrain_so.data.shrink_hp4Rotation = hp4._rotation;
      char.avatar.FunBrain_so.data.shrink_tracerRotation = tracer._rotation;
   }
   cord_mc.createEmptyMovieClip("cord", 70);
   cord_mc.cord.lineStyle(12, 5393730);
   cord_mc.cord.moveTo(0, 0);
   cx = tracer._x - 1588.4;
   cy = tracer._y - 1114.6;
   cord_mc.cord.curveTo(-66.5, 650 - cy * 2, cx, cy);
}
function moveChar()
{
   if(char._x <= 300)
   {
      delete char.onEnterFrame;
      char.loadScene("BathroomShrunk02", 2425, -60, "Shrink");
   }
   else
   {
      if(char._x <= 550)
      {
         this._y++;
      }
      else
      {
         this._y -= 8;
      }
      this._x -= 10;
      this._rotation -= 12;
   }
}
function moveSmoke()
{
   if(bb1.revolutions > 1)
   {
      if(fanOff == true)
      {
         alphaNo = 60;
         if(fog_mc.fogr._alpha < 100 && pufftime > 30)
         {
            fog_mc.fogr._alpha += 2;
            fog_mc.diarytextr._alpha += 2;
         }
         fadeSpeed = 10;
         floatUpSpeed = 7;
         if(fog_mc.fogl._alpha < 100 && pufftime > 30)
         {
            fog_mc.fogl._alpha += 2;
            fog_mc.diarytextl._alpha += 2;
         }
      }
      else
      {
         alphaNo = 30;
         if(fog_mc.fogr._alpha > 0)
         {
            fog_mc.fogr._alpha -= 2;
            fog_mc.diarytextr._alpha -= 2;
         }
         if(fog_mc.fogl._alpha < 70 && pufftime > 30)
         {
            fog_mc.fogl._alpha += 2;
            fog_mc.diarytextl._alpha += 2;
         }
         fadeSpeed = 15;
         floatUpSpeed = 10;
      }
      pufftime++;
      if(numPuffs < 10)
      {
         numPuffs++;
         d = this.getNextHighestDepth();
         aPuff = this.attachMovie("aPuff", "aPuff" + d, d);
         aPuff._xscale = aPuff._yscale = 80 + Math.random() * 80;
         aPuff._x = Math.random() * 200;
         aPuff._alpha = alphaNo + Math.random() * 20;
         aPuff.onEnterFrame = function()
         {
            this._xscale = this._yscale += Math.random() * 2;
            this._alpha -= fadeSpeed;
            this._y -= floatUpSpeed;
            this._x = this._x - Math.floor(Math.random() * 2 - 1) - Math.random() * 2;
            if(this._alpha <= 0)
            {
               numPuffs--;
               this.removeMovieClip();
            }
         };
      }
   }
   else
   {
      pufftime = 0;
      if(fog_mc.fogl._alpha > 0)
      {
         fog_mc.fogl._alpha -= 2;
         fog_mc.diarytextl._alpha -= 2;
      }
      if(fog_mc.fogr._alpha > 0)
      {
         fog_mc.fogr._alpha -= 2;
         fog_mc.diarytextr._alpha -= 2;
      }
   }
}
function getRandom(min, max)
{
   randno = Math.ceil(Math.random() * (max - min)) + min;
   return randno;
}
function doSpider()
{
   spider.funcName = "enemyHit";
   spider._y = getRandom(1400, 1500);
   spider.sypos = getRandom(1400, 1500);
   spider.speed = getRandom(5, 10);
   spider.onEnterFrame = follow;
}
function follow()
{
   if(this._x != this.sxpos || this._y != this.sypos)
   {
      deltaX = this._x - this.sxpos;
      deltaY = this._y - this.sypos;
      dist = Math.sqrt(deltaX * deltaX + deltaY * deltaY);
      moveX = this.speed * (deltaX / dist);
      moveY = this.speed * (deltaY / dist);
      if(this.speed >= dist)
      {
         this._x = this.sxpos;
         this._y = this.sypos;
      }
      else
      {
         this._x -= moveX;
         this._y -= moveY;
      }
      _loc2_ = Math.atan2(deltaY, deltaX);
      _loc3_ = radiansToDegrees(_loc2_);
      this._rotation = _loc3_;
   }
   else
   {
      spider.funcName = null;
      delete this.onEnterFrame;
   }
}
function makeBubbles(num)
{
   bubbleUpSpeed = 10;
   bubbleCnt = 0;
   numBubbles = 0;
   if(waterflowing == true)
   {
      floatbubbles_mc.onEnterFrame = function()
      {
         if(bubbleCnt == 8 && numBubbles < num)
         {
            bubbleCnt = 0;
            numBubbles++;
            bd = this.getNextHighestDepth();
            bPuff = this.attachMovie("bPuff", "bPuff" + bd, bd);
            bPuff._xscale = bPuff._yscale = 80 + Math.random() * 80;
            bPuff._x = getRandom(-60, 60);
            bPuff._alpha = 80 + Math.random() * 20;
            bPuff.gotoAndStop(random(10) + 1);
            bPuff.onEnterFrame = function()
            {
               this._y -= bubbleUpSpeed;
               this._x = this._x - Math.floor(Math.random() * 2 - 1) - Math.random() * 2;
               if(this._y <= -900)
               {
                  this.removeMovieClip();
               }
            };
         }
         else if(bubbleCnt < 20)
         {
            bubbleCnt++;
         }
         else
         {
            delete this.onEnterFrame;
         }
      };
   }
}
function radiansToDegrees(radians)
{
   return radians / 3.141592653589793 * 180;
}
baseGround = 1700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bathroom Shrunk 01";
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
fog_mc.fogl._alpha = 0;
fog_mc.fogr._alpha = 0;
fog_mc.diarytextl._alpha = 0;
fog_mc.diarytextr._alpha = 0;
fg._visible = false;
shadows._visible = false;
topYArray = [1035, 1035, 973.5, 888.5];
botYArray = [1075, 1075, 993.5, 898.5];
interactArray = ["light", "fan", "drop", "spray"];
_root.loadSceneChars(0);
hairdryer_mc.redbtn.onRollOver = _root.useArrow;
hairdryer_mc.redbtn.onRelease = function()
{
   char.clickClipTarget(hp2);
};
hairdryer_mc.redbtn.onPress = function()
{
   if(this.bstate == 0)
   {
      this.gotoAndPlay("down");
      char.avatar.FunBrain_so.data.shrink_bathroomDryerHotOn = 1;
   }
   else
   {
      this.gotoAndPlay("up");
      char.avatar.FunBrain_so.data.shrink_bathroomDryerHotOn = 0;
   }
};
hairdryer_mc.bluebtn.onRollOver = _root.useArrow;
hairdryer_mc.bluebtn.onRelease = function()
{
   char.clickClipTarget(hp3);
};
hairdryer_mc.bluebtn.onPress = function()
{
   if(this.bstate == 0)
   {
      this.gotoAndPlay("down");
      char.avatar.FunBrain_so.data.shrink_bathroomDryerColdOn = 1;
   }
   else
   {
      this.gotoAndPlay("up");
      char.avatar.FunBrain_so.data.shrink_bathroomDryerColdOn = 0;
   }
};
numPuffs = 0;
pufftime = 0;
toothpasteOk = true;
th0.onEnterFrame = function()
{
   if((char.currentHit == th0 || char.currentHit == th1) && toothpasteOk == true)
   {
      toothpasteOk = false;
      toothpaste_mc.play();
      emitSpit();
   }
   else if(char.currentHit != th0 && char.currentHit != th1)
   {
      toothpasteOk = true;
   }
};
td = 0;
emitSpit = function()
{
   for(i = 0; i < getRandom(5, 10); i++)
   {
      _loc2_ = toothpaste_mc.attachMovie("drop", "drop" + td, td++);
      angle = getRandom(-80, -30) * 0.017453292519943295;
      _loc2_.vector = [Math.cos(angle) * getRandom(5, 20), Math.sin(angle) * getRandom(10, 30)];
      _loc2_._xscale = _loc2_._yscale = _loc2_._alpha = getRandom(50, 130);
      _loc2_.onEnterFrame = function()
      {
         this._x += this.vector[0] * this._xscale * 0.01;
         this._y += (this.vector[1] += 3) * this._xscale * 0.01;
         this._rotation = Math.atan2(this.vector[1], this.vector[0]) * 180 / 3.141592653589793;
         if(this._y > 430)
         {
            this.removeMovieClip();
         }
      };
   }
};
sphit0.onRollOver = sphit1.onRollOver = _root.useArrow;
spider.startX = spider._x;
sphit0.onPress = function()
{
   spider._x = spider.startX + 200;
   spider.sxpos = spider._x - 200;
   doSpider();
};
sphit1.onPress = function()
{
   spider._x = spider.startX;
   spider.sxpos = spider._x + 200;
   doSpider();
};
