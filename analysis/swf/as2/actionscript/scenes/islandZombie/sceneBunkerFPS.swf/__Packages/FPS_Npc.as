class FPS_Npc extends FPS_Entity
{
   var active;
   var ai;
   var dispatchEvent;
   var hdepth;
   var height;
   var hitMask;
   var hitType;
   var mc;
   var targetZ;
   var x;
   var y;
   var z;
   var life = 4;
   var baseScale = 5.8;
   function FPS_Npc(clip)
   {
      super(clip);
      mx.events.EventDispatcher.initialize(this);
      this.hitType = 2;
      this.hitMask = 3;
      this.targetZ = this.z;
      clip.targetX = clip._x;
      this.height *= this.baseScale;
      this.active = true;
   }
   function setBaseScale(s)
   {
      this.height *= s / this.baseScale;
      this.baseScale = s;
   }
   function doReset(nx, ny, nz)
   {
      this.mc._x = this.mc.targetX = this.x = nx;
      this.y = ny;
      this.z = nz;
      this.hitType = 2;
      this.life = 4;
   }
   function doUpdate()
   {
      this.ai.doUpdate();
      this.x = this.mc._x;
      if(!(Math.abs(this.targetZ - this.z) < 2 || this.z <= 20))
      {
         if(this.targetZ > this.z)
         {
            this.z += Math.abs(this.mc.speed) / 3;
         }
         else
         {
            this.z -= Math.abs(this.mc.speed) / 3;
         }
      }
   }
   function doScale(scale)
   {
      this.mc.charScale = this.mc._yscale = this.baseScale * scale;
   }
   function doDisplay(sy, scale)
   {
      this.mc._y = this.mc.ground = sy;
      this.mc.charScale = this.mc._yscale = this.baseScale * scale;
   }
   function setTarget(tx, tz)
   {
      this.mc.targetX = tx;
      this.targetZ = tz;
   }
   function onCollide(e)
   {
      this.separate(e);
   }
   function onHit(e)
   {
      if(this.hitType == 0)
      {
         return undefined;
      }
      this.life = this.life - 1;
      if(this.life <= 0)
      {
         this.life = 0;
         this.hitType = 0;
         this.dispatchEvent({type:"onNpcDied",target:this,obj:e});
      }
      else
      {
         this.dispatchEvent({type:"onNpcHit",target:this,obj:e});
      }
   }
   function separate(e)
   {
      var _loc5_ = e.getClip();
      var _loc4_ = (this.mc._width + _loc5_._width) / 2 - Math.abs(this.x - e.x);
      var _loc3_ = this.hdepth + e.hdepth - Math.abs(this.z - e.z);
      if(_loc3_ < 0 || _loc4_ < _loc3_)
      {
         if(this.x > e.x)
         {
            this.mc._x = this.x += _loc4_ + 4;
         }
         else
         {
            this.mc._x = this.x -= _loc4_ - 4;
         }
         this.ai.onCollide(e,true);
      }
      else
      {
         if(this.z > e.z)
         {
            this.z += _loc3_ + 4;
         }
         else
         {
            this.z -= _loc3_ + 4;
         }
         this.ai.onCollide(e,false);
      }
   }
   function setClip(clip)
   {
      this.mc = clip;
   }
   function setHitType(ht)
   {
      this.hitType = ht;
   }
   function setAI(myAI)
   {
      this.ai = myAI;
   }
   function getAI()
   {
      return this.ai;
   }
}
