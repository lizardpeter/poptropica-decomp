class CannonMgr
{
   var cannons;
   var curState;
   var didIntro;
   var player;
   var scene;
   var timer;
   var vx;
   var zeus;
   static var C_DEPTH;
   static var ENTER = 1;
   static var FIRE = 2;
   static var EXIT = 3;
   static var NUM_CANNONS = 6;
   function CannonMgr(u, s, p)
   {
      this.zeus = u;
      this.scene = s;
      this.player = p;
      this.curState = ENTER;
      this.timer = 0;
      this.didIntro = false;
      this.zeus.setHittable(1000);
      this.zeus.myChar.action("proud");
      this.initCannons();
   }
   function initCannons()
   {
      this.cannons = new Array(NUM_CANNONS);
      var _loc2_;
      var _loc6_ = this.scene.downLimit / (NUM_CANNONS + 2);
      var _loc5_ = _loc6_ + _loc6_ * Math.random();
      var _loc4_ = C_DEPTH;
      var _loc3_ = 0;
      while(_loc3_ < NUM_CANNONS)
      {
         _loc2_ = this.scene.attachMovie("Cannon","can" + _loc4_,_loc4_++);
         if(_loc3_ % 2 == 0)
         {
            _loc2_._xscale = -100;
            _loc2_._x = -20;
         }
         else
         {
            _loc2_._x = this.scene.rightLimit + 20;
         }
         _loc2_.fireTimer = Math.floor(60 * Math.random());
         _loc2_._y = _loc5_;
         _loc5_ += _loc6_;
         this.cannons[_loc3_] = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
   }
   function doUpdate()
   {
      if(this.didIntro == false)
      {
         if(this.zeus.myChar.charState == null)
         {
            this.didIntro = true;
            this.zeus.setHittable(0);
            this.zeus.pickAction();
         }
      }
      if(this.curState == ENTER)
      {
         this.enterCannons();
      }
      else if(this.curState == FIRE)
      {
         if(++this.timer > 100)
         {
            this.vx = 0;
            this.curState = EXIT;
         }
         else
         {
            this.fireCannons();
         }
      }
      else if(this.curState == EXIT)
      {
         this.exitCannons();
      }
   }
   function enterCannons()
   {
      var _loc3_ = this.cannons[0];
      var _loc4_ = 0.9 * _loc3_._width - _loc3_._x;
      if(_loc4_ < 4)
      {
         this.curState = 2;
         return undefined;
      }
      this.vx = _loc4_ / 8;
      var _loc2_ = 0;
      while(_loc2_ < NUM_CANNONS)
      {
         _loc3_ = this.cannons[_loc2_];
         if(_loc3_._xscale < 0)
         {
            _loc3_._x += this.vx;
         }
         else
         {
            _loc3_._x -= this.vx;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function exitCannons()
   {
      var _loc3_ = this.cannons[0];
      var _loc2_;
      if(_loc3_._x < -4)
      {
         _loc2_ = 0;
         while(_loc2_ < NUM_CANNONS)
         {
            this.cannons[_loc2_].removeMovieClip();
            _loc2_ = _loc2_ + 1;
         }
         this.zeus.powerDone();
         return undefined;
      }
      this.vx += 0.5;
      _loc2_ = 0;
      while(_loc2_ < NUM_CANNONS)
      {
         _loc3_ = this.cannons[_loc2_];
         if(_loc3_._xscale < 0)
         {
            _loc3_._x -= this.vx;
         }
         else
         {
            _loc3_._x += this.vx;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function fireCannons()
   {
      var _loc2_;
      var _loc3_ = NUM_CANNONS - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.cannons[_loc3_];
         if(_loc2_.fireTimer-- <= 0)
         {
            if(_loc2_._xscale < 0)
            {
               this.scene.makeBall(_loc2_._x,_loc2_._y,20,-4);
            }
            else
            {
               this.scene.makeBall(_loc2_._x,_loc2_._y,-20,-4);
            }
            _loc2_.fireTimer = 50 + 20 * Math.random();
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   static function SetDepth(d)
   {
      C_DEPTH = d;
   }
}
