class clawGame.ClawGame extends MovieClip
{
   var MIN_Y;
   var _asset;
   var _claw;
   var _clawDescendIndex;
   var _clawDescendIndexMax;
   var _closeIndex;
   var _joyStickJiggleInProgress;
   var _numToysPickedUp;
   var _state;
   var _timesJoystickJiggled;
   var _toyHit;
   var _toyPickupOffset;
   var _toys;
   var _closeIndexMin = 8;
   var START_ARM_ROT = 45;
   var DROP_SPEED = 10;
   var RISE_SPEED = 3;
   var ARM_CLOSE_SPEED = 4;
   var ARM_OPEN_SPEED = 4;
   var ARM_ROT_MIN = -30;
   var ARM_ROT_MAX = 20;
   var MIN_X = 150;
   var MAX_X = 520;
   var MAX_Y = 300;
   var DROP_Y = 145;
   var START_X = 210;
   var MOVE_TO_CHUTE_SPEED = 10;
   var OVER_CHUTE_X = 130;
   var TIME_TO_WAIT_AFTER_DROP = 1;
   var GEAR_ROT_AMT = 4;
   var NUM_JIGGLES_TO_START = 4;
   var SWING_ROT_MAX = 20;
   function ClawGame()
   {
      super();
      trace("[ClawGame] constructor");
   }
   function init(__asset)
   {
      this._asset = __asset;
      this._claw = this._asset.mcClaw;
      this.MIN_Y = this._claw._y;
      this._clawDescendIndexMax = (this.MAX_Y - this.MIN_Y) / this.DROP_SPEED;
      this._toys = [this._asset.unicorn,this._asset.football,this._asset.robot,this._asset.vomit];
      var i = 0;
      while(i < this._toys.length)
      {
         com.greensock.TweenMax.killTweensOf(this._toys[i]);
         i++;
      }
      this._asset.mcSideline._currentframe = this.getSidelineTargetFrame();
      this._numToysPickedUp = 0;
      this._timesJoystickJiggled = 0;
      this._asset.joystick.onPress = com.poptropica.util.EventDelegate.create(this,this.onJoystickPress);
      this._asset.joystick.onRelease = this._asset.joystick.onReleaseOutside = com.poptropica.util.EventDelegate.create(this,this.onJoystickRelease);
      this._asset.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.step);
      this.updateClawGear();
      this._state = "waitForJoystickJiggle";
      this._joyStickJiggleInProgress = false;
      this._claw.swingVel = 10;
      this._claw.velocity = 0;
      this._claw.angle = 0;
      this._claw.rod_length = 20;
      this._asset.joystick.onRollOver = _root.useArrow;
   }
   function startGame()
   {
      this._claw._y = this.MIN_Y;
      this._toyHit = undefined;
   }
   function onJoystickPress()
   {
      switch(this._state)
      {
         case "waitForJoystickJiggle":
            this._state = "joystickJiggle";
            break;
         case "waitForJoystickPlay":
            this._state = "aimClaw";
         default:
            return;
      }
   }
   function onJoystickRelease()
   {
      com.greensock.TweenMax.to(this._asset.joystick,0.2,{_rotation:0});
      switch(this._state)
      {
         case "joystickJiggle":
            this._state = "waitForJoystickJiggle";
            break;
         case "aimClaw":
            this._state = "waitForJoystickPlay";
         default:
            return;
      }
   }
   function resetArms()
   {
      this._claw.clawElem.arm0._rotation = 270 - this.START_ARM_ROT;
      this._claw.clawElem.arm1._rotation = 270 + this.START_ARM_ROT;
      this.updateArmRots();
   }
   function updateArmRots()
   {
   }
   function checkToyHit(pt, checkOnlyToyHit)
   {
      var toyHit;
      var t;
      var toysToCheck;
      if(checkOnlyToyHit)
      {
         toysToCheck = [this._toyHit];
      }
      else
      {
         toysToCheck = this._toys;
      }
      var i = 0;
      while(i < toysToCheck.length)
      {
         t = toysToCheck[i];
         if(t.hitTest(pt.x,pt.y,true))
         {
            toyHit = t;
         }
         i++;
      }
      return toyHit;
   }
   function getSidelineTargetFrame()
   {
      return (this._claw._x - this.MIN_X) / (this.MAX_X - this.MIN_X) * this._asset.mcSidewire._totalframes;
   }
   function normalizeArmRotations()
   {
      return undefined;
   }
   function circleNormalize(n)
   {
      if(n >= 360)
      {
         n -= 360;
      }
      if(n < 0)
      {
         n += 360;
      }
      return n;
   }
   function onStartBtnPress()
   {
      this._asset.mcStartBtn.gotoAndStop(3);
      this._asset.mcStartBtn.onRollOver = _root.useArrow;
   }
   function onStartBtnRelease()
   {
      this.startGame();
      delete this._asset.mcStartBtn.onRelease;
      delete this._asset.mcStartBtn.onReleaseOutside;
      delete this._asset.mcStartBtn.onPress;
      delete this._asset.mcStartBtn.onRollOver;
      this._asset.mcStartBtn.gotoAndStop(1);
      delete this._asset.mcStartBtn.onRelease;
      this._asset.mcDropBtn.onPress = Delegate.create(this,this.onDropBtnPress);
      this._asset.mcDropBtn.onRelease = this._asset.mcDropBtn.onReleaseOutside = Delegate.create(this,this.onDropBtnRelease);
      this._asset.mcDropBtn.gotoAndStop(2);
      if(Math.abs(this._claw._x - this.OVER_CHUTE_X) < 15)
      {
         this._claw.velocity = -5;
         com.greensock.TweenMax.to(this._claw,1,{_x:this.START_X,ease:com.greensock.easing.Sine.easeInOut});
      }
      this._state = "waitForJoystickPlay";
   }
   function onDropBtnPress()
   {
      this._asset.mcDropBtn.gotoAndStop(3);
      this._asset.mcDropBtn.onRollOver = _root.useArrow;
   }
   function onDropBtnRelease()
   {
      delete this._asset.mcDropBtn.onRelease;
      delete this._asset.mcDropBtn.onReleaseOutside;
      delete this._asset.mcDropBtn.onPress;
      delete this._asset.mcDropBtn.onRollOver;
      this.drop();
   }
   function updateSideWire()
   {
      var targetFrame = this.getSidelineTargetFrame();
      var fr = this._asset.mcSidewire._currentframe;
      if(targetFrame < fr)
      {
         fr--;
         this._asset.horizontal_gear.rect._rotation -= this.GEAR_ROT_AMT;
      }
      if(targetFrame > fr)
      {
         fr++;
         this._asset.horizontal_gear.rect._rotation += this.GEAR_ROT_AMT;
      }
      this._asset.mcSidewire.gotoAndStop(fr);
   }
   function initStartBtn()
   {
      this._asset.mcJoystickArea._visible = false;
      this._asset.mcStartBtn.gotoAndStop(2);
      this._asset.mcStartBtn.onRelease = com.poptropica.util.EventDelegate.create(this,this.onStartBtnRelease);
      this._asset.mcStartBtn.onPress = com.poptropica.util.EventDelegate.create(this,this.onStartBtnPress);
      this.resetArms();
      this._state = "wait";
   }
   function onJiggleAnimComplete()
   {
      this._timesJoystickJiggled++;
      if(this._timesJoystickJiggled >= this.NUM_JIGGLES_TO_START)
      {
         this.initStartBtn();
         com.greensock.TweenMax.to(this._claw,1,{_x:this.OVER_CHUTE_X,ease:com.greensock.easing.Sine.easeInOut});
         this._claw.velocity += 8;
      }
      this._joyStickJiggleInProgress = false;
   }
   function getNewJoystickDir(range)
   {
      var dir;
      if(Math.abs(this._asset._xmouse - this._asset.mcJoystickArea._x) < range)
      {
         dir = 0;
      }
      else
      {
         dir = this._asset._xmouse >= this._asset.mcJoystickArea._x ? 1 : -1;
      }
      return dir;
   }
   function getJoystickDir()
   {
      var dir;
      if(Math.abs(this._asset.joystick._rotation) < 2 || Math.abs(this._asset.joystick._rotation + 360) < 2)
      {
         dir = 0;
      }
      else
      {
         dir = this._asset.joystick._rotation >= 0 ? 1 : -1;
      }
      return dir;
   }
   function step()
   {
      this.normalizeArmRotations();
      var headPt = new flash.geom.Point(0,10);
      this._claw.localToGlobal(headPt);
      this._asset.globalToLocal(headPt);
      this._asset.mcDot._x = headPt.x;
      this._asset.mcDot._y = headPt.y;
      var armPt0 = new flash.geom.Point(0,60);
      this._claw.clawElem.arm0.localToGlobal(armPt0);
      this._asset.globalToLocal(armPt0);
      var armPt1 = new flash.geom.Point(0,60);
      this._claw.clawElem.arm1.localToGlobal(armPt1);
      this._asset.globalToLocal(armPt1);
      var centerPt = new flash.geom.Point((armPt0.x + armPt1.x) / 2,(armPt0.y + armPt1.y) / 2);
      switch(this._state)
      {
         case "joystickJiggle":
            if(!this._joyStickJiggleInProgress)
            {
               var dir = this.getNewJoystickDir(10);
               if(this.getJoystickDir() != dir && dir != 0)
               {
                  var newRot = 20 * dir;
                  if(newRot != this._asset.joystick._rotation)
                  {
                     com.greensock.TweenMax.killTweensOf(this._asset.joystick);
                     com.greensock.TweenMax.to(this._asset.joystick,0.1,{_rotation:newRot,onComplete:this.onJiggleAnimComplete,onCompleteScope:this});
                     this._joyStickJiggleInProgress = true;
                  }
               }
            }
            break;
         case "waitForJoystickPlay":
            break;
         case "aimClaw":
            var dir = this.getNewJoystickDir(2);
            var newRot = this._asset._xmouse - this._asset.joystick._x;
            var max = 20;
            newRot = Math.min(Math.max(newRot,- max),max);
            var speedFactor = Math.abs(newRot) / 20;
            var newX = this._claw._x + dir * 8 * speedFactor;
            newX = Math.min(this.MAX_X,Math.max(this.MIN_X,newX));
            if(this.getNewJoystickDir(2) != 0)
            {
               this._claw.velocity = newX <= this._claw._x ? 2 : -2;
            }
            this._claw._x = newX;
            this._asset.joystick._rotation = newRot;
            this.updateSideWire(false);
            break;
         case "clawDrop":
            var pt;
            i = -1;
            while(i <= 1)
            {
               var checkPt = new flash.geom.Point(headPt.x + i * 17,headPt.y);
               this._asset.localToGlobal(checkPt);
               if(this._toyHit == undefined)
               {
                  this._toyHit = this.checkToyHit(checkPt,false);
               }
               i++;
            }
            var i = 0;
            while(i < 2)
            {
               var arm = this._claw.clawElem["arm" + i];
               pt = new flash.geom.Point(10,60);
               arm.localToGlobal(pt);
               var toyHit = this.checkToyHit(pt,true);
               if(toyHit != undefined)
               {
                  arm._rotation -= (i * 2 - 1) * 4;
               }
               i++;
            }
            if(this._toyHit == undefined)
            {
               this._claw._y += this.DROP_SPEED;
               this._claw.mcLine._height = this._claw._y;
            }
            else
            {
               var pct = this._clawDescendIndex / this._clawDescendIndexMax * 1 - (this._claw._y - this.MIN_Y) / (this.MAX_Y - this.MIN_Y);
               var f = Math.floor(pct * this._claw.mcLine._totalframes);
               if(f > this._claw.mcLine._currentframe && f <= this._claw.mcLine._totalframes)
               {
                  this._claw.mcLine.gotoAndStop(this._claw.mcLine._currentframe + 1);
               }
            }
            this._clawDescendIndex++;
            if(this._clawDescendIndex >= this._clawDescendIndexMax)
            {
               this._state = "grab";
               this._closeIndex = 0;
            }
            this.updateClawGear();
            break;
         case "grab":
            var clawMoving = false;
            this._closeIndex++;
            var i = 0;
            while(i < 2)
            {
               var arm = this._claw.clawElem["arm" + i];
               var toyHit;
               pt = new flash.geom.Point(10,60);
               arm.localToGlobal(pt);
               if(this._closeIndex > this._closeIndexMin)
               {
                  toyHit = this.checkToyHit(pt);
               }
               var dir = i * 2 - 1;
               if(toyHit == undefined)
               {
                  var targetRot = this.findNearestVersionOfAngle(arm,270 + dir * 100);
                  var d = targetRot - arm._rotation;
                  if(Math.abs(d) > this.ARM_CLOSE_SPEED)
                  {
                     var rotDir = Math.abs(d) / d;
                     arm._rotation += rotDir * this.ARM_CLOSE_SPEED;
                     clawMoving = true;
                  }
               }
               i++;
            }
            if(!clawMoving)
            {
               this._state = "rise";
               this._claw.mcLine.gotoAndStop(1);
               if(this._toyHit != undefined)
               {
                  this._numToysPickedUp++;
                  var toyPt = new flash.geom.Point(0,0);
                  this._toyHit.localToGlobal(toyPt);
                  this._asset.globalToLocal(toyPt);
                  if(this._toyHit != this._asset.vomit)
                  {
                     this._toyHit.elem._x += toyPt.x - centerPt.x;
                     this._toyHit._x -= toyPt.x - centerPt.x;
                     this._toyHit.elem._y += toyPt.y - centerPt.y;
                     this._toyHit._y -= toyPt.y - centerPt.y;
                  }
                  var rotAmt = 20;
                  var dir = 1;
                  if(this._toyHit == this._asset.robot)
                  {
                     dir = -1;
                  }
                  if(this._toyHit == this._asset.vomit)
                  {
                     com.greensock.TweenMax.to(this._toyHit,0.2,{_rotation:this._toyHit._rotation + 10 * dir,ease:com.greensock.easing.Sine.easeInOut});
                  }
                  else
                  {
                     com.greensock.TweenMax.to(this._toyHit,0.6,{_rotation:this._toyHit._rotation + rotAmt * 2 * dir,ease:com.greensock.easing.Sine.easeInOut,yoyo:true,repeat:999});
                  }
                  this._toyPickupOffset = new flash.geom.Point(this._toyHit._x - centerPt.x,this._toyHit._y - centerPt.y);
               }
            }
            break;
         case "rise":
            this._claw._y -= this.RISE_SPEED;
            if(this._toyHit != undefined)
            {
               this._toyHit._x = centerPt.x + this._toyPickupOffset.x;
               this._toyHit._y = centerPt.y + this._toyPickupOffset.y;
               var dropY = this.DROP_Y - this._numToysPickedUp * 15;
               if((this._claw._y < dropY || this._claw._y <= this.MIN_Y) && this._toyHit != this._asset.vomit)
               {
                  com.greensock.TweenMax.killTweensOf(this._toyHit);
                  com.greensock.TweenMax.to(this._toyHit,1,{_y:700,ease:com.greensock.easing.Sine.easeInOut});
                  this._toyHit = undefined;
               }
            }
            this.updateClawGear();
            if(this._claw._y < this.MIN_Y)
            {
               this._state = "moveToChute";
               this._claw.velocity += 8;
            }
            this.updateSideWire();
            break;
         case "moveToChute":
            this._claw._x -= this.MOVE_TO_CHUTE_SPEED;
            if(this._toyHit == this._asset.vomit)
            {
               this._toyHit._x = headPt.x;
               this._toyHit._xy = headPt.y + 40;
            }
            else
            {
               this._toyHit._x = centerPt.x + this._toyPickupOffset.x;
               this._toyHit._y = centerPt.y + this._toyPickupOffset.y;
            }
            if(this._claw._x <= this.OVER_CHUTE_X)
            {
               this._state = "openOverChute";
               if(this._toyHit != undefined)
               {
                  com.greensock.TweenMax.delayedCall(0.2,this.dropToyInChute,null,this);
               }
            }
            this.updateSideWire();
            break;
         case "openOverChute":
            var finished = true;
            var targetRot = this.findNearestVersionOfAngle(this._claw.clawElem.arm0,220);
            if(Math.abs(this._claw.clawElem.arm0._rotation - targetRot) > this.ARM_OPEN_SPEED)
            {
               this._claw.clawElem.arm0._rotation += this.ARM_OPEN_SPEED;
               finished = false;
            }
            targetRot = this.findNearestVersionOfAngle(this._claw.clawElem.arm1,320);
            if(Math.abs(this._claw.clawElem.arm1._rotation - targetRot) > this.ARM_OPEN_SPEED)
            {
               this._claw.clawElem.arm1._rotation -= this.ARM_OPEN_SPEED;
               finished = false;
            }
            if(finished)
            {
               this._state = "wait";
               com.greensock.TweenMax.delayedCall(0.6,this.openOverChuteComplete,null,this);
            }
            break;
         case "wait":
            break;
         case "returnToDefault":
            this._claw._x += this.MOVE_TO_CHUTE_SPEED;
            if(this._claw._x >= this._asset._xmouse)
            {
               this.startGame();
            }
      }
      this.updateArmRots();
      this.updateClawSwing();
   }
   function updateClawSwing()
   {
      var gravity = 9.8;
      var g_segment = gravity / 30;
      var r_angle = this._claw.angle * 0.017453292519943295;
      this._claw.velocity += g_segment / this._claw.rod_length * Math.sin(r_angle) * 57.29577951308232;
      var newAngle = this._claw.angle - this._claw.velocity;
      if(this._claw.angle * newAngle < 0)
      {
         this._claw.velocity *= 0.5;
      }
      var maxAngle = 35;
      this._claw.angle = Math.min(Math.max(newAngle,- maxAngle),maxAngle);
      this._claw.clawElem._rotation = this._claw.angle;
   }
   function swingClaw(amt)
   {
      this._claw.swingVel += amt;
   }
   function updateClawGear()
   {
      this._claw.clawElem.head.gear._rotation = this._claw._y;
   }
   function findNearestVersionOfAngle(elem, n)
   {
      var midline = n - 720;
      var i = 1;
      while(i <= 6)
      {
         var newVal = n - 720 + i * 360;
         if(Math.abs(newVal - elem._rotation) < Math.abs(midline - elem._rotation))
         {
            midline = newVal;
         }
         i++;
      }
      return midline;
   }
   function quiverRot(mc, amt, dir)
   {
      mc._rotation + dir * amt;
      com.greensock.TweenMax.to(mc,0.05,{delay:Math.random() * 0.2,_rotation:mc._rotation - dir * amt * 2,yoyo:true,repeat:2});
   }
   function dropToyInChute()
   {
      this._toyHit._x = this.OVER_CHUTE_X - 10;
      com.greensock.TweenMax.to(this._toyHit,0.85,{_y:700,ease:com.greensock.easing.Sine.easeIn});
      com.greensock.TweenMax.delayedCall(0.5,this.gameWon,null,this);
   }
   function gameWon()
   {
      _root.camera.scene.winClawGame();
      trace("[ClawGame] gameWon ");
   }
   function openOverChuteComplete()
   {
      this.onStartBtnRelease();
   }
   function between(a, b, c)
   {
      var min = Math.min(a,b);
      var max = Math.max(a,b);
      return min <= c && c <= max;
   }
   function drop()
   {
      this._state = "clawDrop";
      this._clawDescendIndex = 0;
      this._claw.mcLine.gotoAndStop(1);
      this._asset.mcDropBtn.gotoAndStop(1);
   }
}
