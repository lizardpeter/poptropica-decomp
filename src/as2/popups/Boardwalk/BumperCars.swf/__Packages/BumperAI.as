class BumperAI
{
   static var SEEK = 1;
   static var FLEE = 2;
   static var WANDER = 3;
   static var AIM = 4;
   static var LOOK_AHEAD = 2;
   function BumperAI(car)
   {
      this.myCar = car;
      this.randomize = true;
   }
   function act()
   {
      if(this.randomize == true && Math.random() < 0.01)
      {
         this.randState();
      }
      if(this.checkWalls() == true)
      {
         return;
      }
      if(this.curState == BumperAI.FLEE)
      {
         this.flee();
      }
      else if(this.curState == BumperAI.SEEK)
      {
         this.seek();
      }
      else if(this.curState == BumperAI.WANDER)
      {
         this.wander();
      }
   }
   function checkWalls()
   {
      var _loc3_ = this.myCar.x + 2 * this.myCar.vx;
      var _loc2_ = this.myCar.y + 2 * this.myCar.vy;
      if(_loc3_ - BumperAI.Base.LEFT_WALL < 1.5 * BumperCar.RADIUS)
      {
         if(this.myCar.sin < 0)
         {
            this.myCar.turn(1);
         }
         else
         {
            this.myCar.turn(-1);
         }
         this.myCar.thrust();
         return true;
      }
      else if(BumperAI.Base.RIGHT_WALL - _loc3_ < 1.5 * BumperCar.RADIUS)
      {
         if(this.myCar.sin < 0)
         {
            this.myCar.turn(-1);
         }
         else
         {
            this.myCar.turn(1);
         }
         this.myCar.thrust();
         return true;
      }
      if(_loc2_ - BumperAI.Base.TOP_WALL < 1.5 * BumperCar.RADIUS)
      {
         if(this.myCar.cos < 0)
         {
            this.myCar.turn(-1);
         }
         else
         {
            this.myCar.turn(1);
         }
         this.myCar.thrust();
         return true;
      }
      else if(BumperAI.Base.BOTTOM_WALL - _loc2_ < 1.5 * BumperCar.RADIUS)
      {
         if(this.myCar.cos < 0)
         {
            this.myCar.turn(1);
         }
         else
         {
            this.myCar.turn(-1);
         }
         this.myCar.thrust();
         return true;
      }
      return false;
   }
   function wander()
   {
      if(this.gAngle == null)
      {
         this.gAngle = this.myCar._rotation;
      }
      else if(Math.random() < 0.1 && Math.abs(this.gAngle - this.myCar._rotation) < 10)
      {
         this.gAngle = this.myCar._rotation - 180 + 360 * Math.random();
         if(this.gAngle < -180)
         {
            this.gAngle += 360;
         }
         else if(this.gAngle > 180)
         {
            this.gAngle -= 360;
         }
      }
      if(this.myCar._rotation > this.gAngle)
      {
         this.myCar.turn(-1);
      }
      else if(this.myCar._rotation < this.gAngle)
      {
         this.myCar.turn(1);
      }
      if(Math.random() < 0.8)
      {
         this.myCar.thrust();
      }
   }
   function flee()
   {
      var _loc3_ = this.myCar.x - this.goalCar.x + BumperAI.LOOK_AHEAD * (this.myCar.vx - this.goalCar.vx);
      var _loc2_ = this.myCar.y - this.goalCar.y + BumperAI.LOOK_AHEAD * (this.myCar.vx - this.goalCar.vx);
      if(_loc3_ * _loc3_ + _loc2_ * _loc2_ > 360000)
      {
         this.wander();
         return;
      }
      var _loc4_ = this.myCar.cos * _loc2_ - this.myCar.sin * _loc3_;
      if(Math.abs(_loc4_) > 8)
      {
         this.myCar.turn(_loc4_);
      }
      this.myCar.thrust();
   }
   function seek()
   {
      var _loc4_ = this.myCar.x - this.goalCar.x + BumperAI.LOOK_AHEAD * (this.myCar.vx - this.goalCar.vx);
      var _loc3_ = this.myCar.y - this.goalCar.y + BumperAI.LOOK_AHEAD * (this.myCar.vx - this.goalCar.vx);
      var _loc2_ = this.myCar.cos * _loc3_ - this.myCar.sin * _loc4_;
      if(Math.abs(_loc2_) > 8)
      {
         this.myCar.turn(-_loc2_);
      }
      this.myCar.thrust();
   }
   function randState()
   {
      var _loc2_ = Math.random();
      if(_loc2_ < 0.3)
      {
         this.curState = BumperAI.SEEK;
      }
      else if(_loc2_ < 0.6)
      {
         this.curState = BumperAI.FLEE;
      }
      else
      {
         this.curState = BumperAI.WANDER;
      }
      do
      {
         this.goalCar = BumperAI.Cars[Math.floor(Math.random() * BumperAI.Cars.length)];
      }
      while(this.goalCar == this.myCar);
   }
}
