class BluePrint
{
   var _active;
   var _asset;
   var _origMouseX;
   var _origMouseY;
   var XMAX = 27;
   var YMAX = 20;
   var XMIN = -611;
   var YMIN = -70;
   function BluePrint(pTarget)
   {
      super(pTarget);
      this._asset = pTarget;
      this._asset.onEnterFrame = com.poptropica.util.EventDelegate.create(this,this.step);
      this._origMouseX = this._asset._xmouse;
      this._origMouseY = this._asset._ymouse;
      this._active = false;
   }
   function step()
   {
      var _loc2_;
      var _loc9_;
      var _loc6_;
      var _loc5_;
      var _loc3_;
      var _loc8_;
      var _loc7_;
      var _loc4_;
      if(!this._active)
      {
         if(this._origMouseX != this._asset._xmouse || this._origMouseY != this._asset._ymouse)
         {
            this._active = true;
         }
      }
      else
      {
         _loc2_ = _xmouse - 340;
         _loc9_ = Math.abs(_loc2_) / _loc2_;
         if(Math.abs(_loc2_) > 10)
         {
            _loc6_ = (- Math.sqrt(Math.abs(_loc2_))) * _loc9_;
            _loc5_ = this._asset.blueprint._x + _loc6_;
            _loc5_ = Math.max(this.XMIN,Math.min(_loc5_,this.XMAX));
            this._asset.blueprint._x = _loc5_;
            _loc3_ = _ymouse - 220;
         }
         if(Math.abs(_loc3_) > 10)
         {
            _loc8_ = Math.abs(_loc3_) / _loc3_;
            _loc7_ = (- Math.sqrt(Math.abs(_loc3_))) * _loc8_;
            _loc4_ = this._asset.blueprint._y + _loc7_;
            _loc4_ = Math.max(this.YMIN,Math.min(_loc4_,this.YMAX));
            this._asset.blueprint._y = _loc4_;
         }
      }
   }
}
