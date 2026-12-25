class DartShooter extends MovieClip
{
   static var LEFT = -1;
   static var RIGHT = 1;
   static var WAIT_TIME = 60;
   static var SHOOT_TIME = 45;
   static var WAITING = 1;
   static var SHOOTING = 2;
   static var DART_SPEED = 34;
   function DartShooter()
   {
      super();
      this.char = this._parent.char;
   }
   function init(facing, shootingRange)
   {
      this.dir = facing;
      if(shootingRange == undefined)
      {
         this.range = 800;
      }
      else
      {
         this.range = shootingRange;
      }
      this.darts = [];
      this.myState = DartShooter.WAITING;
      this.timer = 0;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc7_ = DartShooter.DART_SPEED * this.dir;
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      for(_loc4_ = this.darts.length - 1; _loc4_ >= 0; _loc4_--)
      {
         _loc3_ = this.darts[_loc4_];
         _loc3_._x += _loc7_;
      }
      if(this.dir == DartShooter.LEFT)
      {
         if(_loc3_ != null && _loc3_._x < -_root.camera._x - 100)
         {
            _loc3_.removeMovieClip();
            this.darts.shift();
         }
      }
      else if(_loc3_ != null && _loc3_._x > -_root.camera._x + 740)
      {
         _loc3_.removeMovieClip();
         this.darts.shift();
      }
      var _loc5_ = undefined;
      var _loc8_ = undefined;
      if(this.char.hurting == false)
      {
         _loc6_ = this.darts.length;
         _loc4_ = 0;
         for(; _loc4_ < _loc6_; _loc4_++)
         {
            _loc3_ = this.darts[_loc4_];
            if(_loc3_.hittable == false)
            {
               continue;
            }
            _loc5_ = (this.char._x - _loc3_._x) * this.dir;
            if(_loc5_ > DartShooter.DART_SPEED)
            {
               break;
               continue;
            }
            if(Math.abs(_loc5_) > DartShooter.DART_SPEED)
            {
               continue;
               continue;
            }
            if(Math.abs(this.char._y - 50 - _loc3_._y) < 50)
            {
               if(this.char.ninjaBlocking && this.char.dir == this.dir)
               {
                  this.hitDart(_loc3_);
                  this.darts.splice(_loc4_, 1);
                  continue;
               }
               this.char.hitChar(-10, -2, this.dir * DartShooter.DART_SPEED, "ouch");
               _loc3_.hittable = false;
               break;
            }
         }
      }
      _loc5_ = this.dir * (this.char._x - this._x);
      _loc8_ = this.char._y - this._y;
      if(_loc5_ < 0 || _loc5_ > this.range || _loc8_ > 100 || _loc8_ < -this._height)
      {
         return;
      }
      if(this.myState == DartShooter.WAITING)
      {
         if(++this.timer >= DartShooter.WAIT_TIME)
         {
            this.timer = 0;
            this.myState = DartShooter.SHOOTING;
         }
      }
      else if(++this.timer >= DartShooter.SHOOT_TIME)
      {
         this.timer = 0;
         this.myState = DartShooter.WAITING;
      }
      else
      {
         this.makeDart();
      }
   }
   function hitDart(d)
   {
      d.hittable = false;
      d.vx = -DartShooter.DART_SPEED * this.dir;
      d.vy = 0.7 * (d._y - (this.char._y - 50));
      d._rotation = 57.29577951308232 * Math.atan2(d.vy, d.vx);
      d._xscale *= this.dir;
      d.onEnterFrame = function()
      {
         this._x += this.vx;
         this._y += this.vy;
         if(this.vx > 0)
         {
            if(this._x > -_root.camera._x + 740)
            {
               this.removeMovieClip();
            }
         }
         else if(this._x < -_root.camera._x - 100)
         {
            this.removeMovieClip();
         }
      };
   }
   function makeDart()
   {
      var _loc3_ = this._parent.getNextHighestDepth();
      var _loc2_ = this._parent.attachMovie("Dart", "ninjaDart" + _loc3_, _loc3_);
      _loc2_._x = this._x;
      _loc2_._y = this._y - Math.random() * this._height;
      _loc2_.hittable = true;
      if(this.dir < 0)
      {
         _loc2_._xscale = -100;
      }
      this.darts.push(_loc2_);
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function doStart()
   {
      this.onEnterFrame = this.doUpdate;
   }
}
