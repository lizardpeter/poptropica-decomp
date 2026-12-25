class game3d.Entity extends MovieClip
{
   var acc;
   var forces;
   var pos;
   var radius;
   var vel;
   var invMass = 1;
   var hitCode = 1;
   var hitType = 1;
   var spring = 1;
   var autoCollide = false;
   function Entity(x, y, z, hits)
   {
      super();
      if(x == null)
      {
         x = 0;
      }
      if(y == null)
      {
         y = 0;
      }
      if(z == null)
      {
         z = 0;
      }
      this.pos = new game3d.Vector3d(x,y,z);
      this.vel = new game3d.Vector3d(0,0,0);
      this.acc = new game3d.Vector3d(0,0,0);
      this.radius = this._width / 2;
      if(hits != null)
      {
         this.hitCode = hits;
      }
      this.forces = [];
   }
   function addForce(f)
   {
      this.forces.push(f);
   }
   function setHits(hits)
   {
      this.hitCode = hits;
   }
   function removeForce(f)
   {
      var _loc3_ = this.forces.length - 1;
      var _loc2_ = 0;
      while(_loc2_ <= _loc3_)
      {
         if(this.forces[_loc2_] == f)
         {
            this.forces[_loc2_] = this.forces[_loc3_];
            this.forces.length = _loc3_;
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function doUpdate()
   {
      this.acc.x = this.acc.y = this.acc.z = 0;
      this.pos.add(this.vel);
      if(this.invMass == 0)
      {
         return undefined;
      }
      var _loc2_ = this.forces.length - 1;
      while(_loc2_ >= 0)
      {
         this.forces[_loc2_].apply(this);
         _loc2_ = _loc2_ - 1;
      }
      this.acc.doScale(this.invMass);
      this.vel.add(this.acc);
   }
   function testHit(e)
   {
      var _loc9_ = e.pos;
      var _loc7_ = this.pos.x - _loc9_.x;
      var _loc6_ = this.pos.y - _loc9_.y;
      var _loc5_ = this.pos.z - _loc9_.z;
      var _loc10_ = _loc7_ * _loc7_ + _loc6_ * _loc6_ + _loc5_ * _loc5_;
      if(Math.sqrt(_loc10_) > e.radius + this.radius)
      {
         return false;
      }
      if(this.autoCollide != true)
      {
         return true;
      }
      var _loc4_ = e.vel;
      var _loc11_ = new game3d.Vector3d(this.vel.x - _loc4_.x,this.vel.y - _loc4_.y,this.vel.z - _loc4_.z);
      var _loc2_ = new game3d.Vector3d(_loc7_,_loc6_,_loc5_);
      var _loc3_ = -2 * _loc11_.dot(_loc2_) / (_loc10_ * (this.invMass + e.invMass));
      if(_loc3_ <= 0)
      {
         return false;
      }
      _loc2_.doScale(_loc3_ * this.spring * this.invMass);
      this.vel.add(_loc2_);
      _loc3_ *= this.spring * e.invMass;
      _loc2_.x = (- _loc3_) * _loc7_;
      _loc2_.y = (- _loc3_) * _loc6_;
      _loc2_.z = (- _loc3_) * _loc5_;
      _loc4_.add(_loc2_);
      return true;
   }
   function setPos(px, py, pz)
   {
      this.pos.x = px;
      this.pos.y = py;
      this.pos.z = pz;
   }
   function setVel(velx, vely, velz)
   {
      this.vel.x = velx;
      this.vel.y = vely;
      this.vel.z = velz;
   }
   function set x(n)
   {
      this.pos.x = n;
   }
   function get x()
   {
      return this.pos.x;
   }
   function set y(n)
   {
      this.pos.y = n;
   }
   function get y()
   {
      return this.pos.y;
   }
   function set z(n)
   {
      this.pos.z = n;
   }
   function get z()
   {
      return this.pos.z;
   }
   function set vx(n)
   {
      this.vel.x = n;
   }
   function get vx()
   {
      return this.vel.x;
   }
   function set vy(n)
   {
      this.vel.y = n;
   }
   function get vy()
   {
      return this.vel.y;
   }
   function set vz(n)
   {
      this.vel.z = n;
   }
   function get vz()
   {
      return this.vel.z;
   }
   function set mass(m)
   {
      if(m <= 0)
      {
         this.invMass = 0;
      }
      else
      {
         this.invMass = 1 / m;
      }
   }
   function get mass()
   {
      if(this.invMass == 0)
      {
         return -1;
      }
      return 1 / this.invMass;
   }
}
