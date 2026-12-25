class Ball extends MovieClip
{
   var aLoc;
   var bSize;
   var curHit;
   var loc;
   var onEnterFrame;
   var rLoc;
   var ring;
   var sector;
   var vel;
   var wheel;
   static var DAMP = 0.3;
   var g = 1;
   function Ball()
   {
      super();
      this.bSize = (this._width + Ring.WALL_WIDTH) / 2;
      this.vel = new JVector(0,0);
      this.loc = new JVector(0,0);
   }
   function init(w)
   {
      this.wheel = w;
      this.ring = w.getRingAt(this._x,this._y);
      this.sector = this.ring.getSectorAt(w.getLocalAngle(this._x,this._y));
      this.vel.init(0,0);
      this.loc.init(this._x,this._y);
      this.rLoc = Math.sqrt(this.loc.x * this.loc.x + this.loc.y * this.loc.y);
   }
   function doStart()
   {
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function run()
   {
      this.loc.addVector(this.vel);
      this.aLoc = this.wheel.getLocalAngle(this.loc.x,this.loc.y);
      this.rLoc = Math.sqrt(this.loc.x * this.loc.x + this.loc.y * this.loc.y);
      this.testSector();
      var _loc2_ = this.ring.getMaxRadius() - this.rLoc;
      var _loc3_;
      if(_loc2_ <= this.bSize)
      {
         this.crossArc(this.sector,_loc2_,this.ring.getMaxRadius() - this.bSize);
      }
      else
      {
         _loc2_ = this.rLoc - this.ring.getMinRadius();
         if(_loc2_ <= this.bSize)
         {
            _loc3_ = this.wheel.getPrevRing(this.ring.id);
            this.crossArc(_loc3_.getSectorAt(this.aLoc),_loc2_,this.ring.getMinRadius() + this.bSize);
         }
      }
      this.vel.y += this.g;
      this.vel.doScale(0.98);
      this._x = this.loc.x;
      this._y = this.loc.y;
   }
   function testSector()
   {
      var _loc2_ = this.wheel.getWallVector(this.wheel.toGlobalAngle(this.sector.midAngle()));
      if(this.loc.cross(_loc2_) > 0)
      {
         if((this.sector.walls & Sector.LOW) != 0)
         {
            this.testWallHit(this.sector.minAngle,-1);
         }
         else
         {
            this.sector = this.ring.getSectorAt(this.aLoc);
         }
      }
      else if((this.sector.walls & Sector.HIGH) != 0)
      {
         this.testWallHit(this.sector.maxAngle,1);
      }
      else
      {
         this.sector = this.ring.getSectorAt(this.aLoc);
      }
   }
   function crossArc(sect, dr, nr)
   {
      if((sect.walls & Sector.BOTTOM) != 0)
      {
         this.loc.doScale(nr / this.rLoc);
         this.doArcHit(Wheel.RAD_PER_DEG * this.wheel.toGlobalAngle(this.aLoc));
      }
      else if(dr < 0)
      {
         this.findWheelLoc();
      }
   }
   function findWheelLoc()
   {
      this.ring = this.wheel.getRingAt(this.loc.x,this.loc.y);
      this.sector = this.ring.getSectorAt(this.aLoc);
   }
   function doArcHit(rad)
   {
      var _loc2_ = this.wheel.getArcVector(rad);
      this.vel.doDampBounce(_loc2_,1,DAMP);
      _loc2_.doScale(0.05 * this.wheel.getSpeed(this.rLoc));
      this.vel.addVector(_loc2_);
   }
   function testWallHit(theta, side)
   {
      var _loc4_ = this.wheel.getWallVector(this.wheel.toGlobalAngle(theta));
      var _loc2_ = this.loc.cross(_loc4_);
      if(_loc2_ == 0)
      {
         _loc2_ = 1;
      }
      if(Math.abs(_loc2_) > this.bSize && _loc2_ * side > 0)
      {
         return undefined;
      }
      var _loc3_ = this.loc.getProj(_loc4_.getNorm());
      this.loc.subVector(_loc3_);
      _loc3_.doScale(this.bSize / Math.abs(_loc2_));
      if(_loc2_ * side < 0)
      {
         _loc3_.reverse();
      }
      this.loc.addVector(_loc3_);
      this.aLoc = this.wheel.getLocalAngle(this.loc.x,this.loc.y);
      this.vel.doDampBounce(_loc4_,1,DAMP);
   }
   function testHits()
   {
      var _loc3_ = this.sector.objects;
      if(_loc3_ == null)
      {
         return undefined;
      }
      var _loc4_ = null;
      var _loc2_ = _loc3_.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.hitTest(_loc3_[_loc2_]))
         {
            _loc4_ = _loc3_[_loc2_];
            break;
         }
         _loc2_ = _loc2_ - 1;
      }
      if(_loc4_ != this.curHit)
      {
         _loc4_.doHit(this);
         this.curHit = _loc4_;
      }
   }
   function getRLoc()
   {
      return this.rLoc;
   }
}
