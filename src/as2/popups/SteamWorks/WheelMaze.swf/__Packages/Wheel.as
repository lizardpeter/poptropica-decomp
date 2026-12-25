class Wheel extends MovieClip
{
   static var MAX_OMEGA = 4;
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   static var Debug = false;
   function Wheel()
   {
      super();
      this.pane = this.createEmptyMovieClip("drawPane", 10);
      this.bg = this.createEmptyMovieClip("back", 1);
      this.curAngle = 0;
   }
   function kill()
   {
      if(this.rings == null)
      {
         return;
      }
      for(var _loc2_ = this.rings.length - 1; _loc2_ >= 0; _loc2_--)
      {
         delete this.rings[_loc2_];
      }
      delete this.rings;
   }
   function rebuild(R, ring_count)
   {
      this.kill();
      this.initRings(R, ring_count);
   }
   function initRings(R, ring_count)
   {
      this.ring_width = Math.floor(R / ring_count);
      this.rings = new Array(ring_count);
      var _loc3_ = 0;
      for(var _loc2_ = 0; _loc2_ < ring_count; _loc2_++)
      {
         _loc3_ += this.ring_width;
         this.rings[_loc2_] = new Ring(_loc3_, _loc3_ - this.ring_width, _loc2_);
      }
      this.radius = R;
      this.emptyWheel();
   }
   function initBall(x, y) /*: 4 3 2 */
   {
      if(this.ball == null)
      {
         this.ball = <Ball>(this.attachMovie("Ball", "bearing", 100));
      }
      this.ball._x = x;
      this.ball._y = y;
      this.ball.init(this);
   }
   function doStart()
   {
      this.ball.doStart();
      this.omega = 0;
      this.onEnterFrame = this.run;
   }
   function doPause()
   {
      this.ball.doStop();
      this.omega = 0;
      delete this.onEnterFrame;
   }
   function doStop()
   {
      this.ball.doStop();
      this.omega = 0;
      this.bg._rotation = this.pane._rotation = this.curAngle = 0;
      delete this.onEnterFrame;
   }
   function emptyWheel()
   {
      for(var _loc2_ = this.rings.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.rings[_loc2_].makeEmpty();
      }
   }
   function doTurn(turn)
   {
      this.omega += turn;
      if(Math.abs(this.omega) >= Wheel.MAX_OMEGA)
      {
         this.omega = Wheel.MAX_OMEGA * this.omega / Math.abs(this.omega);
      }
   }
   function run()
   {
      this.curAngle += this.omega;
      if(this.curAngle < -180)
      {
         this.curAngle += 360;
      }
      else if(this.curAngle > 180)
      {
         this.curAngle -= 360;
      }
      this.omega *= 0.8;
      if(Math.abs(this.omega) < 0.25)
      {
         this.omega = 0;
      }
      this.bg._rotation = this.pane._rotation = this.curAngle;
      this.ball.run();
   }
   function decode(code)
   {
      for(var _loc2_ = 0; _loc2_ < code.length && code.charAt(_loc2_) != "r"; _loc2_++)
      {
      }
      code = code.slice(_loc2_);
      if(code.charAt(0) != "r")
      {
         return;
      }
      var _loc4_ = code.split("#");
      var _loc5_ = _loc4_.length - 1;
      this.kill();
      this.initRings(Number(_loc4_[0].substr(1)), _loc5_);
      for(_loc2_ = 0; _loc2_ <= _loc5_; _loc2_++)
      {
         this.rings[_loc2_].decode(_loc4_[_loc2_ + 1]);
      }
   }
   function encode()
   {
      var _loc3_ = "r" + this.radius.toString();
      for(var _loc2_ = 0; _loc2_ < this.rings.length; _loc2_++)
      {
         _loc3_ += "#" + this.rings[_loc2_].encode();
      }
      return _loc3_;
   }
   function doDraw()
   {
      var _loc3_ = new RingDraw(this.pane);
      for(var _loc2_ = this.rings.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_.drawRing(this.rings[_loc2_]);
      }
   }
   function removeWall(x, y) /*: 7 6 5 */
   {
      var _loc3_ = Math.sqrt(x * x + y * y);
      var _loc2_ = Math.floor(_loc3_ / this.ring_width);
      var _loc4_ = this.getLocalAngle(x, y);
      if(this.rings[_loc2_].removeWall(_loc4_) == false)
      {
         if(_loc3_ - _loc2_ * this.ring_width < this.ring_width / 2)
         {
            if(--_loc2_ < 0)
            {
               _loc2_ = 0;
            }
         }
         this.rings[_loc2_].removeArc(_loc4_, _loc3_);
      }
   }
   function makeArc(x, y) /*: 6 5 4 */
   {
      var _loc3_ = Math.sqrt(x * x + y * y);
      var _loc2_ = Math.floor(_loc3_ / this.ring_width - 0.5);
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      this.rings[_loc2_].makeArc(this.getLocalAngle(x, y));
   }
   function getSectorAt(x, y) /*: 4 3 2 */
   {
      return this.rings[Math.floor(Math.sqrt(x * x + y * y) / this.ring_width)].getSectorAt(this.getLocalAngle(x, y));
   }
   function getLocalAngle(x, y) /*: 5 4 3 */
   {
      var _loc2_ = Wheel.DEG_PER_RAD * Math.atan2(y, x);
      _loc2_ -= this.curAngle;
      if(_loc2_ < 0)
      {
         _loc2_ += 360;
      }
      else if(_loc2_ >= 360)
      {
         _loc2_ -= 360;
      }
      return _loc2_;
   }
   function toGlobalAngle(angle)
   {
      var _loc2_ = angle + this.curAngle;
      if(_loc2_ > 360)
      {
         _loc2_ -= 360;
      }
      return _loc2_;
   }
   function doFill()
   {
      var _loc2_ = new RingDraw(this);
      _loc2_.fillCircle(this.radius);
   }
   function getPrevRing(i)
   {
      if(i > 0)
      {
         return this.rings[i - 1];
      }
      return null;
   }
   function getVelocity(r, rad)
   {
      var _loc2_ = Wheel.RAD_PER_DEG * this.omega * r;
      return new JVector(-_loc2_ * Math.sin(rad), _loc2_ * Math.cos(rad));
   }
   function getAccel(r, rad)
   {
      var _loc2_ = Wheel.RAD_PER_DEG * this.omega * r;
      var _loc3_ = new JVector(Math.sin(rad), Math.cos(rad));
      _loc3_.doScale((0 - _loc2_ * _loc2_) / r);
      return _loc3_;
   }
   function getSpeed(r)
   {
      return Wheel.RAD_PER_DEG * this.omega * r;
   }
   function getArcVector(rad)
   {
      return new JVector(-Math.sin(rad), Math.cos(rad));
   }
   function getWallVector(theta)
   {
      var _loc1_ = Wheel.RAD_PER_DEG * theta;
      return new JVector(Math.cos(_loc1_), Math.sin(_loc1_));
   }
   function getClipAngle(x, y) /*: 3 2 1 */
   {
      return Wheel.DEG_PER_RAD * Math.atan2(x, -y);
   }
   function getRingAt(x, y) /*: 4 3 2 */
   {
      return this.rings[Math.floor(Math.sqrt(x * x + y * y) / this.ring_width)];
   }
   function getRing(ind)
   {
      return this.rings[ind];
   }
   function getRingIndex(x, y) /*: 4 3 2 */
   {
      return Math.floor(Math.sqrt(x * x + y * y) / this.ring_width);
   }
   function getRingWidth()
   {
      return this.ring_width;
   }
   function getOmega()
   {
      return this.omega;
   }
   function getRotation()
   {
      return this.pane._rotation;
   }
   function doHide()
   {
      this.pane._visible = !this.pane._visible;
   }
   function drawVector(v, x, y) /*: 5 2 4 3 */
   {
      if(this.draws == null)
      {
         this.draws = this.createEmptyMovieClip("drawings", 200);
      }
      this.draws.clear();
      this.draws.lineStyle(1, 13369344);
      this.draws.moveTo(x, y);
      this.draws.lineTo(x + 30 * v.x, y + 30 * v.y);
   }
   function getBall()
   {
      return this.ball;
   }
   function getBackground()
   {
      return this.bg;
   }
}
