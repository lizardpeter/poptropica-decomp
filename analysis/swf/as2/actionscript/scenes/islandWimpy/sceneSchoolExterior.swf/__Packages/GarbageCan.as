class GarbageCan extends MovieClip
{
   var curHit;
   var forces;
   var hits;
   var lid;
   var maxY;
   var onEnterFrame;
   var radius;
   var vx;
   var vy;
   var gravity = 1.5;
   var friction = 0.5;
   function GarbageCan()
   {
      super();
      this.radius = this._width / 2;
      this.maxY = this._y;
      this.lid.omega = 0;
      this.vx = this.vy = 0;
      this.forces = {dx:0,dy:0,fx:0,fy:0};
   }
   function init()
   {
      this.hits = [];
      var _loc2_ = this._parent;
      var _loc3_;
      for(var _loc4_ in _loc2_)
      {
         if(typeof _loc2_[_loc4_] == "movieclip")
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.hittable == true)
            {
               this.hits.push(_loc3_);
            }
         }
      }
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc3_;
      this.forces.fx = 0;
      this.forces.fy = 0;
      this.forces.dx = this.forces.dy = 0;
      this.curHit = null;
      var _loc2_ = this.hits.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.hits[_loc2_];
         if(_loc3_.doHit(this,this.forces) == true)
         {
            this._x += this.forces.dx;
            this._y += this.forces.dy;
            this.curHit = _loc3_;
         }
         _loc2_ = _loc2_ - 1;
      }
      if(this.curHit != null || this._y >= this.maxY)
      {
         this.vx = this.friction * (this.vx + this.forces.fx);
         this.vy = this.friction * (this.vy + this.forces.fy);
         this.lid.omega += this.forces.fy;
      }
      else
      {
         this.vy += this.gravity;
      }
      this._x += this.vx;
      this._y += this.vy;
      if(this._y > this.maxY)
      {
         this._y = this.maxY;
         this.lid.omega += - this.vy / 2;
         if(this.vy > 0)
         {
            this.vy = 0;
         }
      }
      this.lid._rotation += this.lid.omega;
      this.lid.omega *= 0.9;
      if(this.lid._rotation > 16)
      {
         this.lid.omega *= -1;
         this.lid._rotation = 16;
      }
      else if(this.lid._rotation < -16)
      {
         this.lid.omega *= -1;
         this.lid._rotation = -16;
      }
   }
}
