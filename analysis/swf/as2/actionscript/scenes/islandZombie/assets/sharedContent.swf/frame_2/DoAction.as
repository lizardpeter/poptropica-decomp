function makeDark()
{
   beam = scene.darkOverlay.createEmptyMovieClip("beam",scene.darkOverlay.getNextHighestDepth());
   var _loc5_ = new MovieClipLoader();
   var _loc3_ = new Object();
   _loc5_.addListener(_loc3_);
   _loc5_.loadClip("scenes/islandZombie/assets/beam.swf",beam);
   _loc3_.onLoadInit = function()
   {
      if(char.avatar.itemFrame == "flashlight")
      {
         beam._visible = true;
         beam.onEnterFrame = moveBeam;
      }
      else
      {
         beam._visible = false;
      }
      if(_root.desc != "BunkerFPS" && _root.desc != "Carrot")
      {
         loadCameraButton();
      }
   };
   cameraFlash = scene.darkOverlay.createEmptyMovieClip("cameraFlash",scene.darkOverlay.getNextHighestDepth());
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = new Object();
   _loc4_.addListener(_loc2_);
   _loc4_.loadClip("scenes/islandZombie/assets/cameraFlash.swf",cameraFlash);
   _loc2_.onLoadInit = function()
   {
      cameraFlash._visible = false;
   };
   setCroppedDarkOverlay();
}
function setCroppedDarkOverlay()
{
   scene.darkOverlay._visible = false;
   scene.darkOverlay.blendMode = "normal";
   scene.createEmptyMovieClip("darkOverlayCropped",scene.getNextHighestDepth());
   scene.darkOverlayCropped.swapDepths(scene.darkOverlay);
   darkOverlayBMD = new flash.display.BitmapData(gameWidth + drawPadding * 2,gameHeight + drawPadding * 2,false,0);
   darkOverlayRect = new flash.geom.Rectangle(0,0,gameWidth + drawPadding * 2,gameHeight + drawPadding * 2);
   scene.darkOverlayCropped.attachBitmap(darkOverlayBMD,1);
   scene.darkOverlayCropped.blendMode = "multiply";
   scene.darkOverlayCropped.onEnterFrame = drawCroppedDarkOverlay;
}
function drawCroppedDarkOverlay()
{
   cameraDelX = camera._x - lastCameraX;
   cameraDelY = camera._y - lastCameraY;
   mat = new flash.geom.Matrix();
   mat.translate(camera._x + drawPadding + cameraDelX,camera._y + drawPadding + cameraDelY);
   darkOverlayBMD.draw(scene.darkOverlay,mat,null,null,darkOverlayRect);
   this._x = - camera._x - drawPadding - cameraDelX;
   this._y = - camera._y - drawPadding - cameraDelY;
   lastCameraX = camera._x;
   lastCameraY = camera._y;
}
function useFlashlight()
{
   if(char.avatar.itemFrame == "flashlight")
   {
      if(beam._visible)
      {
         turnOffFlashlight();
      }
      else
      {
         turnOnFlashlight();
      }
   }
   else
   {
      char.avatar.itemFrame = "flashlight";
      char.avatar.loadPart("item",char.avatar.itemFrame);
      char.avatar.savePartsToSO();
      beam._visible = true;
      beam.onEnterFrame = moveBeam;
   }
}
function turnOffFlashlight()
{
   beam._visible = false;
   char.avatar.item.active_obj.gotoAndStop(2);
}
function turnOnFlashlight()
{
   beam._visible = true;
   char.avatar.item.active_obj.gotoAndStop(1);
}
function moveBeam()
{
   this._x += (this._parent._xmouse - this._x) / 8;
   this._y += (this._parent._ymouse - this._y) / 8;
   if(this._x + _root.camera._x > gameWidth)
   {
      this._x = gameWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = - _root.camera._x;
   }
   if(this._y + _root.camera._y > gameHeight)
   {
      this._y = gameHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = - _root.camera._y;
   }
   if(beam._visible)
   {
      this.dx = char.avatar.arm1._xmouse;
      if(this.dx > 0)
      {
         char.avatar.item.active_obj._rotation = -110;
      }
      else
      {
         char.avatar.item.active_obj._rotation = -80;
      }
      this.dy = char.avatar.arm1._ymouse;
      this.radians = Math.atan2(this.dy,this.dx);
      char.avatar.hand1._x = char.avatar.arm1._x + 50 * Math.cos(this.radians);
      char.avatar.hand1._y = char.avatar.arm1._y + 50 * Math.sin(this.radians);
   }
   else
   {
      char.avatar.hand1._x = - char.avatar.hand2._x;
      char.avatar.hand1._y = char.avatar.hand2._y;
   }
   if(beam._visible && char.avatar.itemFrame != "flashlight")
   {
      turnOffFlashlight();
   }
}
function loadBatteryMeter()
{
   batteryMeter = _root.createEmptyMovieClip("zombieBatteryMeter",_root.navDepth - 100);
   var _loc3_ = new MovieClipLoader();
   var _loc2_ = new Object();
   _loc3_.addListener(_loc2_);
   _loc3_.loadClip("scenes/islandZombie/assets/batteryMeter.swf",batteryMeter);
   _loc2_.onLoadInit = function()
   {
      if(!beam._visible)
      {
         batteryMeter._visible = false;
      }
      batteryMeter.onRollOver = _root.useArrow;
      batteryMeter.onRelease = function()
      {
         useFlashlight();
      };
      batteryMeter.t = 0;
   };
}
function doBatteryLife()
{
   if(beam._visible)
   {
      batteryLife -= batteryLifeSpeed;
      if(batteryLife < 100 / batteryLifeRatio)
      {
         beam._alpha = batteryLife * batteryLifeRatio;
         batteryMeter.powerBar.gotoAndStop(2);
         batteryMeter.t += 0.7853981633974483;
         batteryMeter._alpha = 50 + 50 * Math.cos(batteryMeter.t);
      }
   }
   else
   {
      batteryLife += 6 * batteryLifeSpeed;
      beam._alpha = 100;
      batteryMeter.powerBar.gotoAndStop(1);
      batteryMeter.t = 0;
      batteryMeter._alpha = 100;
   }
   if(batteryLife < 0)
   {
      batteryLife = 0;
      useFlashlight();
   }
   else if(batteryLife > 100)
   {
      batteryLife = 100;
   }
   batteryMeter.powerBar._xscale = batteryLife;
   if(!batteryMeter._visible && char.avatar.itemFrame == "flashlight")
   {
      batteryMeter._visible = true;
   }
   else if(batteryMeter._visible && char.avatar.itemFrame != "flashlight")
   {
      turnOffFlashlight();
      batteryMeter._visible = false;
   }
}
function makeLightFlicker(lightClip)
{
   lightClip.onEnterFrame = function()
   {
      if(this._visible)
      {
         if(Math.random() * 60 < 1)
         {
            this._visible = false;
         }
      }
      else if(Math.random() * 60 < 1)
      {
         this._visible = true;
      }
   };
}
function makeZombie(charClip)
{
   if(char.avatar.checkItem(1032) && _root.desc != "SewerDay2" && _root.desc != "BunkerFPS" && _root.desc != "Carrot")
   {
      charClip._visible = false;
      charClip._x = -100;
      charClip._y = -100;
      delete charClip.onEnterFrame;
      return undefined;
   }
   charClip.maxSpeed = charClip.walkMaxSpeed = zombieWalkSpeed;
   charClip.avatar.head.eyes.createEmptyMovieClip("zombieEyes",100);
   charClip.avatar.head.eyes.zombieEyes.loadMovie("scenes/islandZombie/assets/zombieEyes.swf");
   charClip.avatar.mouthFrame = "z_zombie";
   charClip.avatar.marksFrame = "z_zombie";
   charClip.avatar.changeSkinColor(6514591);
   charClip.avatar.hairColor = 4471431;
   charClip.avatar.setParts();
   charClip.createEmptyMovieClip("zombieUpdater",charClip.getNextHighestDepth());
   charClip.zombieUpdater.t = 0;
   charClip.zombieUpdater.vPupils = 0;
   charClip.zombieUpdater.onEnterFrame = updateZombie;
   delete charClip.onRollOver;
   delete charClip.onPress;
   setZombieFoot(charClip.avatar.foot1,0);
   setZombieFoot(charClip.avatar.foot2,-3.141592653589793);
}
function setZombieFoot(footClip, radOffset)
{
   footClip.savedEnterFrame = footClip.onEnterFrame;
   footClip.char = footClip._parent._parent;
   footClip.t = radOffset;
   footClip.bx = footClip._x;
   footClip.by = footClip._y;
   footClip.vr = -0.2;
}
function moveZombieFoot(footClip)
{
   footClip.savedEnterFrame();
   if(Math.cos(footClip.t) > 0)
   {
      footClip.vr = -0.1;
   }
   else
   {
      footClip.vr = -0.35;
   }
   footClip.t += footClip.vr;
   footClip._x = footClip.bx + Math.abs(footClip.char.speed * 10) * Math.cos(footClip.t);
   footClip._y = footClip.by + Math.abs(footClip.char.speed * 10) * Math.sin(footClip.t);
   if(footClip._y > footClip.by)
   {
      footClip._y = footClip.by;
   }
   footClip._rotation = (footClip._y - footClip.by) * 3;
}
function updateZombie()
{
   if(!zombiesAreSafe && Math.abs(char._x - this._parent._x) < 200 && Math.abs(char._y - this._parent._y) < 100)
   {
      this._parent.targetX = char._x;
      if(char._x > this._parent.maxRight)
      {
         this._parent.targetX = this._parent.maxRight;
      }
      else if(char._x < this._parent.maxLeft)
      {
         this._parent.targetX = this._parent.maxLeft;
      }
   }
   checkZombieLights(this._parent);
   if(beam._visible)
   {
      this.dx = _xmouse - this._parent._x;
      this.dy = _ymouse - (this._parent._y + zombieEyesY);
      this.dLight = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
   }
   else
   {
      this.dLight = 1000;
   }
   if(this.dLight < 50 || this._parent.curLight != null)
   {
      this.isAnnoyed = true;
   }
   else
   {
      this.isAnnoyed = false;
   }
   if(this.isAnnoyed)
   {
      this.vPupils = 30;
      this.t += 0.5;
      this._parent.avatar.hand1._x += (20 - this._parent.avatar.hand1._x) / 4;
      this._parent.avatar.hand1._y += (-90 - this._parent.avatar.hand1._y) / 4;
      this._parent.avatar.hand2._x += (-60 - this._parent.avatar.hand2._x) / 4;
      this._parent.avatar.hand2._y += (-90 - this._parent.avatar.hand2._y) / 4;
      this._parent.avatar.head.vy += 20;
   }
   else
   {
      this.vPupils = 4;
      this.t += 0.1;
      this._parent.avatar.hand1._x += (-50 - this._parent.avatar.hand1._x) / 4;
      this._parent.avatar.hand1._y += (-15 + 5 * Math.sin(this.t) - this._parent.avatar.hand1._y) / 4;
      this._parent.avatar.hand2._x += (-80 - this._parent.avatar.hand2._x) / 4;
      this._parent.avatar.hand2._y += (-15 - 5 * Math.sin(this.t) - this._parent.avatar.hand2._y) / 4;
   }
   this._parent.avatar.head._rotation = 5 * Math.sin(this.t);
   this._parent.avatar.hair._rotation = 5 * Math.sin(this.t);
   this._parent.avatar.head.mouth._yscale = 50 * Math.sin(this.t) + 100;
   this._parent.avatar.head.eyes.zombieEyes.pupil1._rotation += this.vPupils;
   this._parent.avatar.head.eyes.zombieEyes.pupil2._rotation += - this.vPupils;
   moveZombieFoot(this._parent.avatar.foot1);
   moveZombieFoot(this._parent.avatar.foot2);
   if(!zombiesAreSafe && !runningFromZombie && this._parent.avatar.hit.hitTest(char.avatar.hit))
   {
      touchZombie(this._parent);
   }
}
function touchZombie(zombieClip)
{
   runningFromZombie = true;
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   char.airControl = false;
   char.maxSpeed = 12;
   scene.useTargetControl = true;
   char.targetHor = true;
   char.trackingClip = false;
   char.targetClip = null;
   if(scene.forceFleeDirection != undefined)
   {
      char.targetX = char._x + scene.forceFleeDirection * maxFleeDistance;
   }
   else if(char._x > zombieClip._x)
   {
      char.targetX = char._x + maxFleeDistance;
   }
   else
   {
      char.targetX = char._x - maxFleeDistance;
   }
   savedMouthFrame = char.avatar.mouthFrame;
   _root.manualSay(char,"AAAAAAAAAHHH!!!!!");
   char.avatar.mouthFrame = 52;
   char.avatar.head.mouth.gotoAndStop(52);
   if(zombieTouchTimer == undefined)
   {
      createEmptyMovieClip("zombieTouchTimer",getNextHighestDepth());
   }
   zombieTouchTimer.wait = 60;
   zombieTouchTimer.onEnterFrame = function()
   {
      this.wait--;
      if(this.wait < -40)
      {
         runningFromZombie = false;
         delete this.onEnterFrame;
      }
      if(this.wait == 0)
      {
         _root.takeClick._visible = false;
         scene.useTargetControl = false;
         char.avatar.mouthFrame = savedMouthFrame;
      }
      else if(this.wait > 0)
      {
         if(!char.jumping && char.currentWallHit != null)
         {
            char.jump();
         }
         else if(char.jumping)
         {
            char.speed = char.savedSpeed;
         }
         else
         {
            char.savedSpeed = char.speed;
         }
      }
   };
}
function checkZombieLights(zombieClip)
{
   zombieClip.curLight = null;
   i = 0;
   var _loc3_;
   var _loc2_;
   var _loc4_;
   while(i < zombieLightsArray.length)
   {
      curLight = zombieLightsArray[i];
      if(zombieClip.curLight == null)
      {
         if(curLight._visible)
         {
            if(curLight.radius == 0)
            {
               if(curLight.hitTest(zombieClip.coordinates.x,zombieClip.coordinates.y + zombieEyesY,true))
               {
                  zombieClip.curLight = curLight;
               }
            }
            else
            {
               _loc3_ = curLight._x - zombieClip._x;
               _loc2_ = curLight._y - (zombieClip._y + zombieEyesY);
               _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
               if(_loc4_ < curLight.radius)
               {
                  zombieClip.curLight = curLight;
               }
            }
         }
      }
      i++;
   }
   if(zombieClip.curLight != null)
   {
      if(zombieClip.curLight == cameraFlash)
      {
         zombieClip.targetX = zombieClip._x;
         zombieClip.action("standNinja");
      }
      else
      {
         zombieClip.maxSpeed = zombieClip.walkMaxSpeed = zombieRunSpeed;
         zombieClip.targetX = zombieClip._x + 40 * (2 * (zombieClip._x > zombieClip.curLight._x) - 1);
      }
   }
   else
   {
      zombieClip.maxSpeed = zombieClip.walkMaxSpeed = zombieWalkSpeed;
   }
}
function addZombieLight(lightClip, lightRadius)
{
   if(lightRadius == undefined)
   {
      lightRadius = 0;
   }
   zombieLightsArray.push(lightClip);
   lightClip.radius = lightRadius;
}
function removeZombieLight(lightClip)
{
   i = 0;
   while(i < zombieLightsArray.length)
   {
      curLight = zombieLightsArray[i];
      if(curLight == lightClip)
      {
         zombieLightsArray.splice(i,1);
         return undefined;
      }
      i++;
   }
}
function loadCameraButton()
{
   cameraButton = _root.createEmptyMovieClip("zombieCameraButton",_root.navDepth - 99);
   var _loc3_ = new MovieClipLoader();
   var _loc2_ = new Object();
   _loc3_.addListener(_loc2_);
   _loc3_.loadClip("scenes/islandZombie/assets/cameraButton.swf",cameraButton);
   _loc2_.onLoadInit = function()
   {
      if(char.avatar.FunBrain_so.data.zombieCameraEquipped)
      {
         cameraButton._visible = true;
      }
      else
      {
         cameraButton._visible = false;
      }
      cameraButton.btnCamera.onRollOver = _root.useArrow;
      cameraButton.btnCamera.onRelease = function()
      {
         useCamera();
      };
   };
}
function equipCamera()
{
   if(char.avatar.FunBrain_so.data.zombieCameraEquipped)
   {
      char.avatar.FunBrain_so.data.zombieCameraEquipped = false;
      cameraButton._visible = false;
   }
   else
   {
      char.avatar.FunBrain_so.data.zombieCameraEquipped = true;
      cameraButton._visible = true;
   }
}
function useCamera()
{
   if(cameraButton._alpha < 100)
   {
      return undefined;
   }
   cameraButton._alpha = 30;
   if(_root.camera.scene.stunMonsterZombie)
   {
      _root.camera.scene.stunMonsterZombie();
   }
   char.action("takephoto");
   cameraFlash.wait = 0;
   cameraFlash.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait == 16)
      {
         delete this.onEnterFrame;
         makeCameraFlash();
      }
   };
}
function makeCameraFlash()
{
   if(!cameraFlash._visible)
   {
      addZombieLight(cameraFlash,350);
   }
   cameraFlash._x = char._x;
   cameraFlash._y = char._y - char.charScale * 0.75;
   cameraFlash._visible = true;
   cameraFlash._alpha = 100;
   cameraFlash.onEnterFrame = fadeCameraFlash;
   if(cameraFlashEffect == undefined)
   {
      attachMovie("CameraFlashEffect","cameraFlashEffect",getNextHighestDepth());
   }
   cameraFlashEffect._x = cameraFlash._x;
   cameraFlashEffect._y = cameraFlash._y;
   cameraFlashEffect._visible = true;
   cameraFlashEffect._alpha = 100;
   cameraFlashEffect._xscale = cameraFlashEffect._yscale = 100;
}
function fadeCameraFlash()
{
   this._x = cameraFlashEffect._x = char._x;
   this._y = cameraFlashEffect._y = char._y - char.charScale * 0.75;
   this._alpha -= 1;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      this._visible = false;
      cameraFlashEffect._visible = false;
      removeZombieLight(cameraFlash);
      cameraButton._alpha = 100;
   }
   cameraFlashEffect._alpha -= 2;
   cameraFlashEffect._rotation += 5;
   if(cameraFlashEffect._xscale > 0)
   {
      cameraFlashEffect._xscale = cameraFlashEffect._yscale -= 2;
   }
}
_parent.sharedContentLoaded();
camera = _parent._parent;
scene = _parent;
char = _parent.char;
startX = char._x;
startY = char._y;
gameWidth = 640;
gameHeight = 480;
depthShift = 30;
lastCameraX = camera._x;
lastCameraY = camera._y;
drawPadding = 30;
batteryLife = 100;
batteryLifeSpeed = 0.08;
batteryLifeRatio = 4;
zombieWalkSpeed = 2;
zombieRunSpeed = 4;
zombieLightsArray = new Array();
zombieEyesY = -75;
maxFleeDistance = 2000;
scene.darkOverlay.onEnterFrame = function()
{
   if(_root._currentframe > 3)
   {
      delete this.onEnterFrame;
      makeDark();
   }
};
