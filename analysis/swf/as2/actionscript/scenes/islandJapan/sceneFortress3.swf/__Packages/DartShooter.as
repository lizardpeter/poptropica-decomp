class DartShooter extends MovieClip
{
   var char;
   var darts;
   var dir;
   var myState;
   var onEnterFrame;
   var range;
   var timer;
   var vx;
   var vy;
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
      this.myState = WAITING;
      this.timer = 0;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc7_ = DART_SPEED * this.dir;
      var _loc3_;
      var _loc4_;
      _loc4_ = this.darts.length - 1;
      while(_loc4_ >= 0)
      {
         _loc3_ = this.darts[_loc4_];
         _loc3_._x += _loc7_;
         _loc4_ = _loc4_ - 1;
      }
      if(this.dir == LEFT)
      {
         if(_loc3_ != null && _loc3_._x < - _root.camera._x - 100)
         {
            _loc3_.removeMovieClip();
            this.darts.shift();
         }
      }
      else if(_loc3_ != null && _loc3_._x > - _root.camera._x + 740)
      {
         _loc3_.removeMovieClip();
         this.darts.shift();
      }
      var _loc5_;
      var _loc8_;
      var _loc6_;
      if(this.char.hurting == false)
      {
         _loc6_ = this.darts.length;
         _loc4_ = 0;
         while(_loc4_ < _loc6_)
         {
            _loc3_ = this.darts[_loc4_];
            if(_loc3_.hittable != false)
            {
               _loc5_ = (this.char._x - _loc3_._x) * this.dir;
               if(_loc5_ > DART_SPEED)
               {
                  break;
               }
               if(Math.abs(_loc5_) <= DART_SPEED)
               {
                  if(Math.abs(this.char._y - 50 - _loc3_._y) < 50)
                  {
                     if(!(this.char.ninjaBlocking && this.char.dir == this.dir))
                     {
                        this.char.hitChar(-10,-2,this.dir * DART_SPEED,"ouch");
                        _loc3_.hittable = false;
                        break;
                     }
                     this.hitDart(_loc3_);
                     this.darts.splice(_loc4_,1);
                  }
               }
            }
            _loc4_ = _loc4_ + 1;
         }
      }
      _loc5_ = this.dir * (this.char._x - this._x);
      _loc8_ = this.char._y - this._y;
      if(_loc5_ < 0 || _loc5_ > this.range || _loc8_ > 100 || _loc8_ < - this._height)
      {
         return undefined;
      }
      if(this.myState == WAITING)
      {
         if(++this.timer >= WAIT_TIME)
         {
            this.timer = 0;
            this.myState = SHOOTING;
         }
      }
      else if(++this.timer >= SHOOT_TIME)
      {
         this.timer = 0;
         this.myState = WAITING;
      }
      else
      {
         this.makeDart();
      }
   }
   function hitDart(d)
   {
      d.hittable = false;
      d.vx = (- DART_SPEED) * this.dir;
      d.vy = 0.7 * (d._y - (this.char._y - 50));
      d._rotation = 57.29577951308232 * Math.atan2(d.vy,d.vx);
      d._xscale *= this.dir;
      d.onEnterFrame = function()
      {
         this._x += this.vx;
         this._y += this.vy;
         if(this.vx > 0)
         {
            if(this._x > - _root.camera._x + 740)
            {
               this.removeMovieClip();
            }
         }
         else if(this._x < - _root.camera._x - 100)
         {
            this.removeMovieClip();
         }
      };
   }
   function makeDart()
   {
      var _loc3_ = this._parent.getNextHighestDepth();
      var _loc2_ = this._parent.attachMovie("Dart","ninjaDart" + _loc3_,_loc3_);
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
