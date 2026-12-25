class Uvula extends MovieClip
{
   var char;
   var cos;
   var high;
   var omega;
   var onEnterFrame;
   var sin;
   var vectorArt;
   var wide;
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   function Uvula()
   {
      super();
      this.wide = 0.4 * this._width;
      this.high = this.vectorArt._y + this._height;
      var _loc4_ = new flash.display.BitmapData(this.vectorArt._width,this.vectorArt._height,true,0);
      _loc4_.draw(this.vectorArt);
      var _loc3_ = this.createEmptyMovieClip("bitClip",1);
      _loc3_.attachBitmap(_loc4_,1,null,true);
      _loc3_._x = this.vectorArt._x;
      _loc3_._y = this.vectorArt._y;
      _loc3_.swapDepths(this.vectorArt);
      this.vectorArt.removeMovieClip();
      this.omega = 0;
      this.cos = 0;
      this.sin = 1;
   }
   function init()
   {
      this.char = this._parent.char;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      this.testChar();
      this._rotation += this.omega * DEG_PER_RAD;
      var _loc2_ = this._rotation * RAD_PER_DEG;
      this.omega = 0.8 * (this.omega - _loc2_ / 40);
      this.cos = - Math.sin(_loc2_);
      this.sin = Math.cos(_loc2_);
      if(this._rotation > 10 && this._parent.shard._visible == true)
      {
         this._parent.getShard();
      }
   }
   function testChar()
   {
      var _loc4_ = this.char._x - this._x;
      var _loc3_ = this.char._y - 50 - this._y;
      var _loc5_ = _loc4_ * this.cos + _loc3_ * this.sin;
      if(_loc5_ < 0 || _loc5_ > this.high)
      {
         return undefined;
      }
      var _loc2_ = _loc4_ * this.sin - _loc3_ * this.cos;
      if(Math.abs(_loc2_) > this.wide)
      {
         return undefined;
      }
      if(Math.abs(_loc2_) < 1)
      {
         _loc2_ = 1;
      }
      if(_loc2_ > 0 && this.char.speed < 0)
      {
         this.char.pushLeft = true;
         if(this._parent.sharedContent.strengthEquipped != true)
         {
            this.char._x -= this.char.speed;
            this.char.speed = 0;
            return undefined;
         }
         this.char.speed *= 0.6;
      }
      else if(_loc2_ < 0 && this.char.speed > 0)
      {
         this.char.pushRight = true;
         if(this._parent.sharedContent.strengthEquipped != true)
         {
            this.char._x -= this.char.speed;
            this.char.speed = 0;
            return undefined;
         }
         this.char.speed *= 0.6;
      }
      this.omega += 0.3 / _loc2_;
   }
}
