class WaterGun extends MovieClip
{
   var firing;
   var onEnterFrame;
   var spout;
   var time;
   var view;
   var world;
   var zScale;
   var V_WATER = 30;
   var wait = 3;
   function WaterGun()
   {
      super();
   }
   function init(w, s)
   {
      this.world = w;
      this.spout = s;
      this.spout._x = w._x;
      this.spout._y = w._y;
      this.view = w.getView();
      this.time = 0;
      this.firing = false;
   }
   function doUpdate()
   {
      this._x += this._xmouse / 12;
      if(this._x < 0)
      {
         this._x = 0;
      }
      else if(this._x > 640)
      {
         this._x = 640;
      }
      this.spout.doDraw();
      if(this.firing == false || this.time % this.wait != 0)
      {
         return undefined;
      }
      var _loc6_ = (this._parent._ymouse - 240) / this.zScale - (this._y - 240);
      var _loc7_ = (this._parent._xmouse - 320) / this.zScale - (this._x - 320);
      var _loc4_ = (_loc6_ - 108) / 12;
      var _loc3_ = _loc7_ / 12;
      if(_loc4_ < -40)
      {
         _loc4_ = -40;
      }
      if(Math.abs(_loc3_) > 22)
      {
         _loc3_ = _loc3_ <= 0 ? -22 : 22;
      }
      var _loc5_ = this.world.getNextHighestDepth();
      var _loc2_ = this.world.attachMovie("Water","w" + _loc5_,_loc5_);
      this.world.addClip(_loc2_,true,this._x - 320,this._y - 240,0,2);
      _loc2_.setVel(_loc3_,_loc4_,41.666666666666664);
      _loc2_.spring = 0.5;
      this.spout.addDrop(_loc2_);
   }
   function doEnable()
   {
      Mouse.addListener(this);
      this.onEnterFrame = this.doUpdate;
   }
   function doDisable()
   {
      Mouse.removeListener(this);
      delete this.onEnterFrame;
   }
   function onMouseDown()
   {
      this.firing = true;
      this.time = 0;
   }
   function onMouseUp()
   {
      this.firing = false;
      this.spout.split();
   }
}
