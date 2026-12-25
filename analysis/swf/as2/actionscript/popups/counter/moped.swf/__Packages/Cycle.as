class Cycle extends MovieClip
{
   var bid;
   var body;
   var dely;
   var jumpInfo;
   var oil;
   var onEnterFrame;
   var vx;
   var vy;
   var w1;
   var w2;
   var wide;
   static var User;
   static var ROTATION = -57.29577951308232;
   static var NONE = -1;
   function Cycle()
   {
      super();
      this.w1.cycle = this.w2.cycle = this;
      ROTATION = -57.29577951308232 / (this.w1._width / 2);
      this.w1.basex = this.w1._x;
      this.w2.basex = this.w2._x;
      this.wide = this.body._width;
      this.bid = NONE;
      this.body.vy = 0;
      this.oil._visible = false;
      this.vx = 0;
      this.vy = 0;
      this.dely = this.w1._y - this.body._y;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc2_ = ROTATION * this.vx;
      this.w1.turn(_loc2_);
      this.w2.turn(_loc2_);
      this.doAlign();
   }
   function doAlign()
   {
      var _loc2_ = this.w1;
      var _loc3_ = Math.atan2(- (this.w2._y - this.w1._y),this.w2._x - this.w1._x);
      this.body.slope._rotation = 12 * ROTATION * _loc3_;
      var _loc5_ = this.body._x + _loc2_.basex * Math.cos(_loc3_);
      var _loc4_ = this.body._y - _loc2_.basex * Math.sin(_loc3_) + this.dely;
      this.body._x += (_loc2_._x - _loc5_) / 8;
      this.body._y += (_loc2_._y - _loc4_) / 8;
   }
   function doThrow()
   {
      function moveUp()
      {
         this._rotation -= 12;
         if(this._rotation <= -40)
         {
            this.onEnterFrame = goFly;
         }
      }
      function goFly()
      {
         this._x -= this.vx;
         this._y += vy;
         vy += 2;
         this._rotation -= 3;
         if(this._x < -200)
         {
            delete this.onEnterFrame;
         }
      }
      var vy = -12;
      var _loc2_ = 0;
      this.onEnterFrame = moveUp;
   }
   function doRumble()
   {
      if(this.bid != NONE)
      {
         return undefined;
      }
      var _loc2_ = (- this.vx) / 2;
      this.w1.vy += _loc2_;
      this.bid = setInterval(this,"bounce",33 * this._width / this.vx,this.w2,_loc2_);
   }
   function bounce(w, dy)
   {
      clearInterval(this.bid);
      this.bid = NONE;
      this.body.impulse(dy / 2);
      w.vy = dy;
   }
   function shock(dy)
   {
      this.body.impulse(dy / 2);
      this.w1.vy = dy;
      this.w2.vy = dy;
   }
   function doHole(w)
   {
      clearInterval(this.bid);
      this.bid = NONE;
      this.oil._visible = false;
      this.doThrow();
   }
   function doJump(ramp, dx)
   {
      var _loc2_ = 0.2981129475786629;
      var _loc3_ = (- this.vx) * _loc2_;
      this._y = ramp._y + ramp._height - dx * _loc2_;
      this.jumpInfo = {yrate:_loc3_,ramp:ramp,ysave:this._y};
      this.onEnterFrame = this.jump;
   }
   function jump()
   {
      var _loc2_ = ROTATION * this.vx;
      this._rotation += (16.6 - this._rotation) / 4;
      this._y += this.jumpInfo.yrate;
      this.w1.turn(_loc2_);
      this.w2.turn(_loc2_);
      this.doAlign();
      if(this._x <= this.jumpInfo.ramp._x)
      {
         this.onEnterFrame = this.fall;
      }
   }
   function fall()
   {
      this._rotation -= this._rotation / 10;
      var _loc2_ = ROTATION * this.vx;
      this.w1.turn(_loc2_);
      this.w2.turn(_loc2_);
      this.jumpInfo.yrate += 0.6;
      this._y += this.jumpInfo.yrate;
      if(this._y >= this.jumpInfo.ysave)
      {
         this._y = this.jumpInfo._ysave;
         this._rotation = 0;
         this.onEnterFrame = this.doUpdate;
         delete this.jumpInfo;
         User.jumpDone();
      }
   }
}
