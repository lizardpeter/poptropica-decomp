class Cement extends MovieClip
{
   var activeStream;
   var isOn;
   var lever;
   var onEnterFrame;
   var origin;
   var pts;
   var streams;
   var thickness = 12;
   var color = 16711935;
   function Cement()
   {
      super();
      this.filters = [new flash.filters.ColorMatrixFilter([1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,0.6,0])];
   }
   function init(leverClip)
   {
      this.origin = {x:0,y:0};
      this.pts = [];
      this.isOn = false;
      this.lever = leverClip;
      this.lever.setUser(this);
   }
   function turnDone()
   {
      if(this.lever.isDown == true)
      {
         this.isOn = true;
         this.onEnterFrame = this.doUpdate;
      }
   }
   function doUpdate()
   {
      this.doDraw();
   }
   function doDraw()
   {
      this.clear();
      this.lineStyle(this.thickness,this.color,100,true);
      var _loc5_;
      var _loc2_;
      var _loc3_;
      var _loc9_;
      var _loc4_;
      var _loc8_;
      var _loc7_;
      var _loc6_;
      var _loc11_;
      var _loc10_;
      _loc9_ = this.streams.length - 1;
      for(; _loc9_ >= 0; _loc9_ = _loc9_ - 1)
      {
         _loc5_ = this.streams[_loc9_];
         _loc4_ = _loc5_.length;
         if(_loc5_ == this.activeStream)
         {
            _loc2_ = this.origin;
            _loc3_ = _loc5_[_loc4_ = _loc4_ - 1];
         }
         else
         {
            if(_loc4_ < 2)
            {
               continue;
            }
            _loc2_ = _loc5_[_loc4_ = _loc4_ - 1];
            _loc3_ = _loc5_[_loc4_ = _loc4_ - 1];
         }
         this.moveTo(_loc2_.x,_loc2_.y);
         while(_loc4_ >= 0)
         {
            _loc3_ = _loc5_[_loc4_--];
            _loc7_ = _loc3_.x - _loc2_.x;
            _loc6_ = _loc3_.y - _loc2_.y;
            _loc8_ = Math.sqrt(_loc7_ * _loc7_ + _loc6_ * _loc6_);
            if(_loc8_ >= this.thickness / 2)
            {
               this.curveTo(_loc2_.x,_loc2_.y,(_loc3_.x + _loc2_.x) / 2,(_loc3_.y + _loc2_.y) / 2);
               _loc2_ = _loc3_;
            }
         }
         this.lineTo(_loc3_.x,_loc3_.y);
      }
   }
}
