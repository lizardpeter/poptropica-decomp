class Racer
{
   var clip;
   var curState;
   var dist;
   var finishTime;
   var ground;
   var hurdleDepth;
   var hurdle_y;
   var hurdles;
   var isNpc;
   var vx;
   var vy;
   static var JUMP_SPEED = -18;
   static var JUMP_CHECK = 240;
   static var HIT_DIST = 70;
   static var MAX_SPEED = 20;
   static var X_ACCEL = 0.8;
   static var START = 1;
   static var RUN = 2;
   static var JUMP = 3;
   static var drag = 0.94;
   function Racer(mc, hurdle, depth, npc)
   {
      this.isNpc = npc;
      this.clip = mc;
      this.ground = mc._y;
      mc.swapDepths(depth);
      this.hurdleDepth = depth - 99;
      this.hurdle_y = hurdle._y;
      hurdle.swapDepths(this.clip._parent.getNextHighestDepth());
      hurdle.removeMovieClip();
      this.finishTime = -1;
      this.dist = this.vx = this.vy = 0;
      this.curState = START;
      this.hurdles = [];
   }
   function doStart(start_dist)
   {
      this.dist = start_dist;
      this.curState = RUN;
      this.clip.avatar.gotoAndPlay("hurdlerun");
   }
   function doUpdate()
   {
      this.dist += this.vx;
      this.vx += X_ACCEL;
      if(this.vx > MAX_SPEED)
      {
         this.vx = MAX_SPEED;
      }
      if(this.curState == JUMP)
      {
         this.moveVer();
      }
      if(this.isNpc == true)
      {
         if(this.curState == RUN && this.hurdles.length > 0)
         {
            this.doAI();
         }
      }
      if(this.hurdles.length > 0)
      {
         this.checkHurdles();
      }
   }
   function checkHurdles()
   {
      var _loc2_;
      var _loc3_;
      do
      {
         _loc2_ = this.hurdles[0];
         _loc3_ = _loc2_.dist - this.dist;
         if(_loc3_ > - HIT_DIST)
         {
            break;
         }
         _loc2_.passed = true;
         this.hurdles.shift();
         if(this.hurdles.length == 0)
         {
            return undefined;
         }
      }
      while(true);
      this.checkHits(_loc2_,_loc3_);
   }
   function doAI()
   {
      var _loc6_ = this.hurdles[0];
      var _loc3_ = _loc6_.dist - this.dist;
      if(_loc3_ < 0 || _loc3_ > JUMP_CHECK)
      {
         return undefined;
      }
      if(Math.random() < 0.2)
      {
         return undefined;
      }
      var _loc4_ = this.vx / (drag - 1);
      var _loc2_ = Math.log(_loc3_ / _loc4_ + 1) / (drag - 1);
      if(_loc2_ < 0 || isNaN(_loc2_))
      {
         return undefined;
      }
      var _loc5_ = _loc2_ * (0.75 * _loc2_ + JUMP_SPEED);
      if(_loc5_ < -98)
      {
         this.doJump();
      }
   }
   function checkHits(h, d)
   {
      d = Math.abs(d);
      if(d > HIT_DIST)
      {
         return undefined;
      }
      var _loc3_ = this.ground - this.clip._y - (98 - d);
      if(_loc3_ < -20)
      {
         this.vx *= 0.05;
         h.gotoAndPlay("fall");
         if(this.vy < 0)
         {
            this.vy = 0;
         }
      }
      else
      {
         if(_loc3_ >= 0)
         {
            return undefined;
         }
         this.vx *= 0.3;
         h.gotoAndPlay("trip");
      }
      h.passed = true;
      this.hurdles.shift();
   }
   function doJump()
   {
      if(this.curState != RUN)
      {
         return undefined;
      }
      this.curState = JUMP;
      this.clip.avatar.gotoAndPlay("hurdleJump");
      this.vy = JUMP_SPEED;
   }
   function set _x(val)
   {
      this.clip._x = val;
   }
   function moveVer()
   {
      this.vy += 1.5;
      this.clip._y += this.vy;
      if(this.clip._y >= this.ground)
      {
         this.clip._y = this.ground;
         this.vy = 0;
         this.curState = RUN;
         this.clip.avatar.gotoAndPlay("hurdlerun");
      }
      else
      {
         this.vx *= drag;
      }
   }
}
