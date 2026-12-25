class Seesaw extends Platform
{
   var _alpha;
   var _rotation;
   var _x;
   var _y;
   var cos;
   var omega;
   var onEnterFrame;
   var radius;
   var sin;
   var theta;
   var torque;
   var RAD_PER_DEG = 0.017453292519943295;
   var DEG_PER_RAD = 57.29577951308232;
   var MinTheta = -0.3490658503988659;
   var MaxTheta = 0.3490658503988659;
   var drag = 0.98;
   var hittable = true;
   function Seesaw()
   {
      super();
      this._alpha = 100;
      this.theta = this.MinTheta;
      this.omega = this.torque = 0;
      this._rotation = this.theta * this.DEG_PER_RAD;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      this.theta += this.omega;
      if(this.theta > this.MaxTheta)
      {
         this.theta = this.MaxTheta;
         this.omega = 0;
      }
      else if(this.theta < this.MinTheta)
      {
         this.theta = this.MinTheta;
         this.omega = 0;
      }
      this.cos = Math.cos(this.theta);
      this.sin = Math.sin(this.theta);
      this.omega += this.torque;
      this.torque = 0;
      this._rotation = this.DEG_PER_RAD * this.theta;
   }
   function doHit(mc, forces)
   {
      var _loc8_ = mc._x - this._x;
      var _loc7_ = mc._y - this._y;
      var _loc3_ = _loc8_ * this.cos + _loc7_ * this.sin;
      if(Math.abs(_loc3_) > this.radius)
      {
         return false;
      }
      var _loc4_ = _loc8_ * this.sin - _loc7_ * this.cos;
      if(_loc4_ > 4 || _loc4_ < -22)
      {
         return false;
      }
      var _loc10_ = mc.vx - this.omega * _loc3_ * (- this.sin);
      var _loc9_ = mc.vy - this.omega * _loc3_ * this.cos;
      var _loc2_ = _loc10_ * this.sin - _loc9_ * this.cos;
      if(_loc2_ > 4)
      {
         return false;
      }
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      forces.dx = (- _loc4_) * this.sin;
      forces.dy = _loc4_ * this.cos;
      _loc2_ -= mc.mass;
      if(Math.abs(_loc2_) > 2)
      {
         forces.fx += (- _loc2_) * this.sin;
         forces.fy += 2 * _loc2_ * this.cos;
      }
      this.torque += _loc3_ / 14000 * (- _loc2_);
      return true;
   }
}
