class PanMgr
{
   var camera;
   var panLimit;
   var scene;
   var viewMax;
   var viewMin;
   var panMax = 70;
   function PanMgr(sc)
   {
      this.scene = sc;
      this.camera = this.scene._parent;
      this.panLimit = this.camera._x;
      this.viewMin = - this.camera._x;
      this.viewMax = - this.camera._x + 640;
   }
   function getPanLimit()
   {
      return this.panLimit;
   }
   function doStop()
   {
      this.panLimit = 1;
   }
   function doUpdate()
   {
      this.myPan();
      if(this.panLimit <= 0)
      {
         if(this.camera._x > this.panLimit)
         {
            this.camera._x = this.panLimit;
         }
         else if(this.camera._x + 60 < this.panLimit)
         {
            this.panLimit = this.camera._x;
         }
      }
      _root.coordinate(this.scene);
      this.viewMin = - this.camera._x;
      this.viewMax = - this.camera._x + 640;
   }
   function myPan()
   {
      var _loc3_ = Math.round((320 - this.scene.panChar._x - this.camera._x) / 4);
      var _loc2_ = Math.round((240 - (this.scene.panChar._y - 90) - this.camera._y) / 4);
      var _loc4_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      if(_loc4_ > this.panMax)
      {
         _loc3_ = this.panMax * (_loc3_ / _loc4_);
         _loc2_ = this.panMax * (_loc2_ / _loc4_);
      }
      if(_loc3_ > 0)
      {
         if(this.camera._x + _loc3_ < 0)
         {
            this.camera._x += _loc3_;
         }
         else
         {
            this.camera._x = 0;
         }
      }
      else if(_loc3_ < 0)
      {
         if(this.camera._x + _loc3_ > 640 - this.scene.rightLimit)
         {
            this.camera._x += _loc3_;
         }
         else
         {
            this.camera._x = 640 - this.scene.rightLimit;
         }
      }
      if(_loc2_ > 0)
      {
         if(this.camera._y + _loc2_ < 0)
         {
            this.camera._y += _loc2_;
         }
         else
         {
            this.camera._y = 0;
         }
      }
      else if(_loc2_ < 0)
      {
         if(this.camera._y + _loc2_ > 480 - this.scene.downLimit)
         {
            this.camera._y += _loc2_;
         }
         else
         {
            this.camera._y = 480 - this.scene.downLimit;
         }
      }
   }
}
