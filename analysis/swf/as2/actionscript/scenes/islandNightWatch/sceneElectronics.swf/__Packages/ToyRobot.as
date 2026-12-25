class ToyRobot extends MovieClip
{
   var baseGround;
   var curHit;
   var falling;
   var onEnterFrame;
   var plats;
   var pt;
   var timer;
   var vx;
   var vy;
   var walls;
   var xmax;
   var xmin;
   var maxSpeed = 1;
   var lastTurn = 0;
   function ToyRobot()
   {
      super();
      this.vx = this.vy = 0;
      this.timer = 0;
      this.stop();
   }
   function init()
   {
      this.xmin = this._x - 200;
      this.xmax = this._x + 200;
      this.pt = new flash.geom.Point(0,0);
      this.falling = true;
      this._visible = true;
      this.baseGround = this._parent.baseGround;
      this.initHits();
      this.onEnterFrame = this.doStart;
   }
   function doWalk()
   {
      if(this.vx < 0 && this._x < this.xmin)
      {
         this.lastTurn = 0;
         this.vx = - this.vx;
         this._xscale = - this._xscale;
      }
      else if(this.vx > 0 && this._x > this.xmax)
      {
         this.lastTurn = 0;
         this.vx = - this.vx;
         this._xscale = - this._xscale;
      }
      else if(this.lastTurn++ > 34 && Math.random() < 0.04)
      {
         this.lastTurn = 0;
         this.vx = - this.vx;
         this._xscale = - this._xscale;
      }
      this._x += this.vx;
      this.checkHits();
      if(this.falling)
      {
         this.vy = 0.98 * (this.vy + 1.5);
         this._y += this.vy;
         if(this._y >= this.baseGround)
         {
            this._y = this.baseGround;
            this.falling = false;
         }
      }
      this.timer += Math.abs(this.vx);
      if(this.timer > 0.4)
      {
         this.timer = 0;
         if(this._currentframe >= this._totalframes)
         {
            this.gotoAndStop(1);
         }
         else
         {
            this.nextFrame();
         }
      }
      if(Math.random() < 0.02)
      {
         this.onEnterFrame = this.doStop;
      }
   }
   function doStop()
   {
      this.vx *= 0.8;
      if(Math.abs(this.vx) <= 0.2)
      {
         this.onEnterFrame = this.doWait;
         this.vx = 0;
      }
      else
      {
         this.doWalk();
      }
   }
   function doStart()
   {
      if(this._xscale > 0)
      {
         this.vx -= 0.2;
      }
      else
      {
         this.vx += 0.2;
      }
      this.doWalk();
      if(Math.abs(this.vx) >= this.maxSpeed)
      {
         this.vx = this.vx <= 0 ? - this.maxSpeed : this.maxSpeed;
         this.onEnterFrame = this.doWalk;
      }
   }
   function checkHits()
   {
      var _loc2_;
      var _loc3_;
      this.pt.x = this.pt.y = 0;
      this.localToGlobal(this.pt);
      _loc3_ = this.walls.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.walls[_loc3_];
         if(_loc2_.hitTest(this.pt.x,this.pt.y))
         {
            if(this._x > _loc2_._x)
            {
               this._x = _loc2_._x + _loc2_._width / 2;
            }
            else
            {
               this._x = _loc2_._x - _loc2_._width / 2;
            }
         }
         _loc3_ = _loc3_ - 1;
      }
      if(this.curHit != null)
      {
         if(this.curHit.hitTest(this.pt.x,this.pt.y))
         {
            this.falling = false;
            this.vy = 0;
            return undefined;
         }
         this.curHit = null;
         this.falling = true;
      }
      else if(this._y >= this.baseGround)
      {
         return undefined;
      }
      _loc3_ = this.plats.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.plats[_loc3_];
         if(_loc2_.hitTest(this.pt.x,this.pt.y))
         {
            this._y = _loc2_._y;
            this.vy = 0;
            this.curHit = _loc2_;
            this.falling = false;
            return undefined;
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function doWait()
   {
      if(Math.random() < 0.1)
      {
         this.onEnterFrame = this.doStart;
      }
   }
   function initHits()
   {
      this.walls = [];
      this.plats = [];
      var _loc2_;
      for(var _loc3_ in this._parent)
      {
         _loc2_ = this._parent[_loc3_];
         if(!(typeof _loc2_ != "movieclip" || _loc2_.id != "hit"))
         {
            if(_loc2_.funcName == "platformHit")
            {
               this.plats.push(_loc2_);
            }
            else if(_loc2_.funcName == "wallHit")
            {
               this.walls.push(_loc2_);
            }
         }
      }
   }
}
