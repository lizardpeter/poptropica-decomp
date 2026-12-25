class ConveyerBelt extends MovieClip
{
   var cogRadius;
   var cogs;
   var objs;
   var onEnterFrame;
   var platform;
   var speed;
   var tSpeed;
   var vector;
   var deg_per_rad = 57.29577951308232;
   var rad_per_deg = 0.017453292519943295;
   function ConveyerBelt()
   {
      super();
      this.cogs = [];
      this.objs = [];
      this.initCogs();
      if(this.vector != null)
      {
         this.doBitmap(this.vector);
      }
      this.tSpeed = this.speed = 0;
   }
   function init(plat)
   {
      this.platform = plat;
      this.platform.speed = this.speed;
      this.platform.objOn = mx.utils.Delegate.create(this,this.objOn);
      this.platform.objOff = mx.utils.Delegate.create(this,this.objOff);
   }
   function doStart(vel)
   {
      if(vel != null)
      {
         this.tSpeed = vel;
      }
      this.onEnterFrame = this.doUpdate;
   }
   function objOn(obj)
   {
      obj.vx += this.speed / 8;
      if(Math.abs(obj.vy) <= 1)
      {
         this.objs.push(obj);
      }
   }
   function objOff(obj)
   {
      var _loc2_ = this.objs.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.objs[_loc2_] == obj)
         {
            this.objs[_loc2_] = this.objs[this.objs.length - 1];
            this.objs.pop();
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function doUpdate()
   {
      if(this.speed != this.tSpeed)
      {
         this.speed += (this.tSpeed - this.speed) / 8;
         if(Math.abs(this.tSpeed - this.speed) < 1)
         {
            this.speed = this.tSpeed;
         }
         this.platform.speed = this.speed;
      }
      var _loc3_ = this.deg_per_rad * (this.speed / this.cogRadius);
      var _loc2_ = this.cogs.length - 1;
      while(_loc2_ >= 0)
      {
         this.cogs[_loc2_]._rotation += _loc3_;
         _loc2_ = _loc2_ - 1;
      }
      _loc2_ = this.objs.length - 1;
      while(_loc2_ >= 0)
      {
         this.objs[_loc2_]._x += this.speed;
         _loc2_ = _loc2_ - 1;
      }
   }
   function initCogs()
   {
      var _loc2_;
      for(var _loc3_ in this)
      {
         _loc2_ = this[_loc3_];
         if(!(typeof _loc2_ != "movieclip" || _loc2_._name == "vector"))
         {
            this.cogs.push(_loc2_);
         }
      }
      if(this.cogs.length > 0)
      {
         this.cogRadius = this.cogs[0]._width / 2;
      }
   }
   function getPlat()
   {
      return this.platform;
   }
   function disablePlat()
   {
      this.platform.id = null;
   }
   function enablePlat()
   {
      this.platform.id = "hit";
   }
   function setTargetSpeed(ts)
   {
      this.tSpeed = ts;
   }
   function setSpeed(s)
   {
      this.speed = this.tSpeed = this.platform.speed = s;
   }
   function doBitmap(vector)
   {
      var _loc4_ = new flash.display.BitmapData(vector._width,vector._height,true,0);
      _loc4_.draw(vector);
      var _loc2_ = this.createEmptyMovieClip("bm",this.getNextHighestDepth());
      _loc2_.attachBitmap(_loc4_,1,null,true);
      _loc2_.swapDepths(vector);
      _loc2_._x = vector._x;
      _loc2_._y = vector._y;
      vector.removeMovieClip();
      _loc2_._name = "vector";
   }
}
