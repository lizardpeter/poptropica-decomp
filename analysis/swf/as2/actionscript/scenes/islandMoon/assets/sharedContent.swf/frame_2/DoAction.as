function setZeroGravity(clip, radius)
{
   if(zeroGravityHits == undefined)
   {
      zeroGravityHits = new Array();
      for(var _loc2_ in scene)
      {
         zgh = scene[_loc2_];
         if(zgh.id == "zeroGravityHit")
         {
            zgh.radians = 3.141592653589793 * zgh._rotation / 180;
            zeroGravityHits.push(zgh);
         }
      }
   }
   if(zeroGravityObjects == undefined)
   {
      zeroGravityObjects = new Array();
   }
   if(clip.isPlayer)
   {
      clip.radius = clip.charScale / 3;
      clip.savedEnterFrame = clip.onEnterFrame;
      clip.onEnterFrame = moveZeroGravityPlayer;
   }
   else
   {
      zeroGravityObjects.push(clip);
      clip.id = "zeroGravityObject";
      clip.radius = radius;
      clip.speed = 0;
      clip.vSpeed = 0;
      clip.turn = (2 * (Math.random() < 0.5) - 1) * 1;
      clip.onEnterFrame = moveZeroGravityObject;
   }
}
function stopZeroGravity()
{
   char.charState = null;
   char.onEnterFrame = char.savedEnterFrame;
}
function moveZeroGravityPlayer()
{
   this.speed += this.accel;
   this.vSpeed += this.vAccel;
   this.speed *= 0.98;
   this.vSpeed *= 0.98;
   this._x += this.speed;
   this._y += this.vSpeed;
   this.avatar._rotation += this.turn;
   checkZeroGravityHits(this,this._x,this._y - this.charScale / 2);
   checkZeroGravityObjects(this,this._x,this._y - this.charScale / 2);
   if(this.mouseFollow || this.trackingClip && this._parent.useTargetControl)
   {
      if(this.charState != "moving")
      {
         this.avatar.gotoAndPlay("swim");
         this.charState = "moving";
      }
      if(this.trackingClip && this._parent.useTargetControl)
      {
         this.targetX = this.targetClip._x;
         this.targetY = this.targetClip._y;
      }
      else
      {
         this.targetX = this._parent._xmouse;
         this.targetY = this._parent._ymouse;
      }
      this.dX = this.targetX - this._x;
      this.dY = this.targetY - this._y + this.charScale / 2;
      this.radians = Math.atan2(this.dY,this.dX);
      this.d = Math.sqrt(this.dX * this.dX + this.dY * this.dY) / 200;
      if(this.d > 0.2)
      {
         this.d = 0.2;
      }
      this.accel = this.d * Math.cos(this.radians);
      this.vAccel = this.d * Math.sin(this.radians);
      this.turn = (-8 * this.vSpeed - this.avatar._rotation) / 4;
      if(this.turn > 2)
      {
         this.turn = 2;
      }
      else if(this.turn < -2)
      {
         this.turn = -2;
      }
      if(this.d < 0.1 && this.trackingClip)
      {
         this.speed = 0;
         this.vSpeed = 0;
         this.trackingClip = false;
         this._parent.useTargetControl = false;
         this.targetClip.targetFunction();
         this.targetClip = null;
      }
   }
   else
   {
      if(this.charState != "stopped")
      {
         this.avatar.gotoAndPlay("tread");
         this.charState = "stopped";
      }
      this.accel = 0;
      this.vAccel = 0;
   }
   if(this.accel > 0.1)
   {
      this._xscale = - this.charScale;
   }
   else if(this.accel < -0.1)
   {
      this._xscale = this.charScale;
   }
   if(this.talking)
   {
      this.avatar.head.mouth.gotoAndStop("talk");
   }
}
function moveZeroGravityObject()
{
   if(this.targetChar)
   {
      this.targetX = this.targetChar._x + this.radius * Math.cos(this.targetChar.radians);
      this.targetY = this.targetChar._y - this.targetChar.charScale / 2 + this.radius * Math.sin(this.targetChar.radians);
      this._x += (this.targetX - this._x) / 2;
      this._y += (this.targetY - this._y) / 2;
      this.speed = this.targetChar.speed;
      this.vSpeed = this.targetChar.vSpeed;
   }
   else
   {
      this._x += this.speed;
      this._y += this.vSpeed;
      this._rotation += this.turn;
      checkZeroGravityHits(this,this._x,this._y);
      checkZeroGravityObjects(this,this._x,this._y);
   }
}
function checkZeroGravityHits(clip, centerX, centerY)
{
   i = 0;
   var _loc6_;
   var _loc4_;
   var _loc3_;
   var _loc7_;
   var _loc5_;
   while(i < zeroGravityHits.length)
   {
      curHit = zeroGravityHits[i];
      if(curHit.id != null)
      {
         if(curHit.pushFromCenter)
         {
            curHit.dX = curHit._x - centerX;
            curHit.dY = curHit._y - centerY;
            curHit.radians = Math.atan2(curHit.dY,curHit.dX);
            if(curHit.reversePush)
            {
               curHit.radians += 3.141592653589793;
            }
         }
         pX = centerX + _root._x + _root.camera._x + clip.radius * Math.cos(curHit.radians);
         pY = centerY + _root._y + _root.camera._y + clip.radius * Math.sin(curHit.radians);
         if(curHit.directionalForce)
         {
            if(curHit.hitTest(pX,pY,true))
            {
               clip.speed += -1 * Math.cos(curHit.radians);
               clip.vSpeed += -1 * Math.sin(curHit.radians);
               clip.curGrabObject.targetChar = null;
               clip.curGrabObject.id = "zeroGravityHit";
               clip.curGrabObject = null;
            }
         }
         else if(curHit.hitTest(pX,pY,true))
         {
            clip.trajStepX = - Math.cos(curHit.radians);
            clip.trajStepY = - Math.sin(curHit.radians);
            while(curHit.hitTest(pX,pY,true))
            {
               clip._x += clip.trajStepX;
               clip._y += clip.trajStepY;
               pX += clip.trajStepX;
               pY += clip.trajStepY;
            }
            _loc6_ = curHit.radians - 1.5707963267948966;
            _loc4_ = Math.cos(_loc6_);
            _loc3_ = Math.sin(_loc6_);
            _loc7_ = _loc4_ * clip.speed + _loc3_ * clip.vSpeed;
            _loc5_ = _loc4_ * clip.vSpeed - _loc3_ * clip.speed;
            _loc5_ *= rebound;
            clip.speed = _loc4_ * _loc7_ - _loc3_ * _loc5_;
            clip.vSpeed = _loc4_ * _loc5_ + _loc3_ * _loc7_;
         }
      }
      i++;
   }
}
function checkZeroGravityObjects(clip, centerX, centerY)
{
   i = 0;
   while(i < zeroGravityObjects.length)
   {
      curObject = zeroGravityObjects[i];
      if(curObject != clip && curObject.id != null)
      {
         dX = curObject._x - centerX;
         dY = curObject._y - centerY;
         dMag = Math.sqrt(dX * dX + dY * dY);
         curRadians = curObject.curRadians = Math.atan2(dY,dX);
         if(dMag < clip.radius + curObject.radius)
         {
            curObject._x = centerX + (clip.radius + curObject.radius) * Math.cos(curRadians);
            curObject._y = centerY + (clip.radius + curObject.radius) * Math.sin(curRadians);
            curObject.speed += (clip.speed - curObject.speed) / 4;
            curObject.vSpeed += (clip.vSpeed - curObject.vSpeed) / 4;
            curObject.turn += (clip.turn - curObject.turn) / 2;
            curObject.hitClip = clip;
         }
         else
         {
            curObject.hitClip = null;
         }
      }
      i++;
   }
}
camera = _parent._parent;
scene = _parent;
char = _parent.char;
gameWidth = 640;
gameHeight = 480;
rebound = -0.5;
isLoaded = true;
scene.sharedContentLoaded();
