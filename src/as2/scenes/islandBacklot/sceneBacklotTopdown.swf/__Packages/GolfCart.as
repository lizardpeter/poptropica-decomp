class GolfCart extends topDown.entities.Vehicle
{
   function GolfCart(clip)
   {
      super(clip._x, clip._y, topDown.entities.Entity.RAD_PER_DEG * clip._rotation, null, clip._height * clip._width / 100);
      this.pvx = this.pvy = 0;
      this.setClip(clip);
      var _loc4_ = clip.hit;
      this.geom_dx = _loc4_._x;
      this.geom = new topDown.euclid.Rect(this.x + this.geom_dx * this.cos, this.y + this.geom_dx * this.sin, _loc4_._width, _loc4_._height);
      this.geom.orient(this.cos, this.sin);
      this.I = 8 * (this.geom.getMoment() + this.geom_dx * this.geom_dx);
      _loc4_.swapDepths(clip.getNextHighestDepth());
      _loc4_.removeMovieClip();
   }
   function update()
   {
      super.update();
      if(this.omega != 0)
      {
         this.omega *= this.drag;
         this.theta += this.omega;
      }
      if(this.ctrl != null)
      {
         this.ctrl.update();
         this.ctrl.getSteering(this.steering);
         _loc5_ = this.steering.turning;
         if(Math.abs(_loc5_) > this.maxTurn)
         {
            if(_loc5_ > 0)
            {
               this.rotate(this.maxTurn);
            }
            else
            {
               this.rotate(-this.maxTurn);
            }
         }
         else
         {
            this.rotate(_loc5_);
         }
         _loc4_ = this.steering.accel;
         if(Math.abs(_loc4_) > this.maxAccel)
         {
            _loc4_ = _loc4_ > 0 ? this.maxAccel : -this.maxAccel;
         }
         this.vx += _loc4_ * this.cos;
         this.vy += _loc4_ * this.sin;
      }
      else
      {
         this.setAngle(this.theta);
         if(Math.abs(this.omega) < 0.02 && Math.abs(this.vx * this.vx + this.vy * this.vy) < 2)
         {
            this.active = false;
         }
      }
      if(this.powers != null)
      {
         for(_loc3_ = this.powers.length - 1; _loc3_ >= 0; _loc3_--)
         {
            if(this.powers[_loc3_].update() == true)
            {
               this.powers[_loc3_].undoPower(this);
               this.powers[_loc3_] = this.powers[this.powers.length - 1];
               this.powers.pop();
            }
         }
      }
      if(this.visible == true)
      {
         this.inst.animate(this.vx - this.pvx, this.vy - this.pvy, _loc5_);
         this.pvx = this.vx;
         this.pvy = this.vy;
      }
   }
   function setClip(clip)
   {
      this.inst = clip;
      this.inst._x = this.x;
      this.inst._y = this.y;
      this.inst._rotation = topDown.entities.Entity.DEG_PER_RAD * this.theta;
      this.inst.entity = this;
   }
   function setAngle(angle)
   {
      this.theta = angle;
      this.cos = Math.cos(this.theta);
      this.sin = Math.sin(this.theta);
      this.inst._rotation = topDown.entities.Entity.DEG_PER_RAD * this.theta;
      this.geom.orient(this.cos, this.sin);
      this.geom.x = this.x + this.geom_dx * this.cos;
      this.geom.y = this.y + this.geom_dx * this.sin;
   }
   function rotate(angle)
   {
      this.theta += angle;
      this.cos = Math.cos(this.theta);
      this.sin = Math.sin(this.theta);
      this.inst._rotation = topDown.entities.Entity.DEG_PER_RAD * this.theta;
      this.geom.orient(this.cos, this.sin);
      this.geom.x = this.x + this.geom_dx * this.cos;
      this.geom.y = this.y + this.geom_dx * this.sin;
   }
   function setPos(nx, ny, ntheta) /*: 5 4 3 2 */
   {
      this.x = nx;
      this.y = ny;
      if(ntheta != null)
      {
         this.theta = ntheta;
         this.cos = Math.cos(ntheta);
         this.sin = Math.sin(ntheta);
         this.inst._rotation = topDown.entities.Entity.DEG_PER_RAD * ntheta;
         this.geom.orient(this.cos, this.sin);
      }
      if(this.inst != null)
      {
         this.inst._x = nx;
         this.inst._y = ny;
      }
      this.geom.x = this.x + this.geom_dx * this.cos;
      this.geom.y = this.y + this.geom_dx * this.sin;
   }
   function translate(dx, dy) /*: 4 3 2 */
   {
      this.x += dx;
      this.y += dy;
      this.geom.x = this.x + this.geom_dx * this.cos;
      this.geom.y = this.y + this.geom_dx * this.sin;
      if(this.inst != null)
      {
         this.inst._x = this.x;
         this.inst._y = this.y;
      }
   }
   function addPower(p)
   {
      if(this.powers == null)
      {
         this.powers = [p];
      }
      else
      {
         for(_loc2_ = this.powers.length - 1; _loc2_ >= 0; _loc2_--)
         {
            if(this.powers[_loc2_].type == p.type)
            {
               this.powers[_loc2_].reset();
               return;
            }
         }
         this.powers.push(p);
      }
      p.applyPower(this);
   }
   function setCtrl(obj)
   {
      this.ctrl = obj;
   }
   function getCtrl()
   {
      return this.ctrl;
   }
   function kill()
   {
      this.deleted = true;
      delete this.geom;
      delete this.inst.entity;
      this.inst.removeMovieClip();
      delete this.ctrl;
   }
}
