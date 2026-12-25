class ConveyerBelt extends MovieClip
{
   var cogRadius;
   var cogs;
   var onEnterFrame;
   var platform;
   var speed;
   var tSpeed;
   var vector;
   var deg_per_rad = 57.29577951308232;
   function ConveyerBelt()
   {
      super();
      this.cogs = [];
      if(this.vector != null)
      {
         this.doBitmap(this.vector);
      }
      this.tSpeed = this.speed = 0;
   }
   function init(plat, s)
   {
      this.initCogs();
      if(s != null)
      {
         this.speed = this.tSpeed = s;
      }
      this.platform = plat;
      this.platform.speed = this.speed;
   }
   function doStart(vel)
   {
      if(vel != null)
      {
         this.tSpeed = vel;
      }
      this.onEnterFrame = this.doUpdate;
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
   }
   function initCogs()
   {
      var _loc3_ = 0;
      var _loc2_ = this["cog" + _loc3_];
      while(_loc2_ != null)
      {
         this.cogs.push(_loc2_);
         _loc3_ = _loc3_ + 1;
         _loc2_ = this["cog" + _loc3_];
      }
      if(this.cogs.length <= 0)
      {
         return undefined;
      }
      this.cogRadius = this.cogs[0]._width / 2;
      this.bitmapCogs();
   }
   function getPlatform()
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
   function bitmapCogs()
   {
      var _loc2_ = this.cogs[0];
      var _loc5_ = new flash.display.BitmapData(_loc2_._width,_loc2_._height,true,0);
      _loc5_.draw(_loc2_.vectorArt);
      var _loc3_;
      var _loc4_ = this.cogs.length - 1;
      while(_loc4_ >= 0)
      {
         _loc2_ = this.cogs[_loc4_];
         _loc3_ = _loc2_.createEmptyMovieClip("bitClip",1);
         _loc3_._x = _loc2_.vectorArt._x;
         _loc3_._y = _loc2_.vectorArt._y;
         _loc3_.attachBitmap(_loc5_,1,null,false);
         _loc3_.swapDepths(_loc2_.vectorArt);
         _loc2_.vectorArt.removeMovieClip();
         _loc4_ = _loc4_ - 1;
      }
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
