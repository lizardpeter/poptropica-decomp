class Totem extends MovieClip
{
   var breakAmt;
   var debris;
   var onEnterFrame;
   var spec;
   var used;
   var vx;
   var vy;
   var radius = 55;
   var life = 100;
   function Totem()
   {
      super();
   }
   function initDebris(pref)
   {
      var _loc4_ = this._parent;
      var _loc3_ = 0;
      var _loc2_ = _loc4_[pref + _loc3_];
      this.used = [];
      this.debris = [];
      while(_loc2_ != null)
      {
         this.debris.push(_loc2_);
         _loc3_ = _loc3_ + 1;
         _loc2_ = _loc4_[pref + _loc3_];
         _loc2_.sx = _loc2_._x;
         _loc2_.sy = _loc2_._y;
      }
      if(this.debris.length > 0)
      {
         this.breakAmt = this.life / (this.debris.length + 1);
      }
   }
   function doHit()
   {
      this.life -= 3;
      if(this.life <= 0)
      {
         this.life = 0;
         this._alpha = 60;
         this.vy = this.vx = 0;
         this.onEnterFrame = this._parent.doFall;
      }
      if(this.spec != null)
      {
         this.spec.doUpdate(this.life);
      }
      if(this.debris.length == 0)
      {
         return undefined;
      }
      var _loc2_;
      if(this.life <= this.debris.length * this.breakAmt)
      {
         _loc2_ = MovieClip(this.debris.pop());
         _loc2_.vx = -10 + 20 * Math.random();
         _loc2_.vy = -4 - 8 * Math.random();
         _loc2_.onEnterFrame = this._parent.doFall;
         this.used.push(_loc2_);
      }
   }
   function doRepair(n)
   {
      this._alpha = 100;
      this.life += n;
      if(this.spec != null)
      {
         this.spec.doRepair(this.life);
      }
      if(this.used.length <= 0)
      {
         return undefined;
      }
      var _loc2_;
      if(this.life >= 100 - this.used.length * this.breakAmt)
      {
         _loc2_ = MovieClip(this.used.pop());
         _loc2_._x = _loc2_.sx;
         _loc2_._y = _loc2_.sy;
         _loc2_._visible = true;
         delete _loc2_.onEnterFrame;
         this.debris.push(_loc2_);
      }
   }
}
