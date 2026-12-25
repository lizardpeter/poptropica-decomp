class Fan extends MovieClip
{
   var blades;
   var dispatchEvent;
   var gum;
   var omega;
   var onEnterFrame;
   var vectorArt;
   var tOmega = 23;
   var hittable = true;
   function Fan()
   {
      super();
      this.omega = 0;
      this.blades.stop();
      _root.convertToBitmap(this.vectorArt,true);
      mx.events.EventDispatcher.initialize(this);
   }
   function doStart()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function testHit(g)
   {
      var _loc4_ = g._x - this._x;
      if(_loc4_ < -120 || _loc4_ > 40)
      {
         return false;
      }
      var _loc3_ = g._y + g.radius - this._y;
      if(_loc3_ > 20 || _loc3_ < -40)
      {
         return false;
      }
      this.gum = g;
      g.pushable = false;
      this.hittable = false;
      this.onEnterFrame = this.suckGum;
      return true;
   }
   function suckGum()
   {
      var _loc2_ = this._x - 30 - this.gum._x;
      if(Math.abs(_loc2_) < 8)
      {
         this.gum._x = this._x - 30;
         this.gum._xscale = 82;
         this.tOmega = 0;
         this.blades.nextFrame();
         this.onEnterFrame = this.doUpdate;
      }
      else
      {
         if(this.gum.vx < 14)
         {
            this.gum.vx++;
         }
         this.gum._x += this.gum.vx;
         this.gum._y = this._y - this.gum.radius;
         this.gum._xscale += (82 - this.gum._xscale) / 4;
      }
      this.doUpdate();
   }
   function doUpdate()
   {
      if(this.tOmega != this.omega)
      {
         this.omega += (this.tOmega - this.omega) / 8;
         if(Math.abs(this.tOmega - this.omega) < 1)
         {
            this.omega = this.tOmega;
            if(this.omega == 0)
            {
               this.dispatchEvent({target:this,type:"onFanBroke"});
               delete this.onEnterFrame;
            }
         }
      }
      this.blades._rotation += this.omega;
   }
   function setTargetOmega(s)
   {
      this.tOmega = s;
   }
   function setOmega(s)
   {
      this.tOmega = this.omega = s;
   }
}
