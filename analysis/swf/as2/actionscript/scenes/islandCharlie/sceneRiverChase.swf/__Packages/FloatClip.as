class FloatClip extends ScrollClip
{
   var _height;
   var _width;
   var _y;
   var baseY;
   var initPlats;
   var mass;
   var plats;
   var vx;
   var vy;
   function FloatClip()
   {
      super();
   }
   function init(platforms)
   {
      super.init(platforms);
      this.vy = 0;
      this.baseY = this._y;
      this.mass = this._height * this._width / 2000;
      this.initPlats();
   }
   function doUpdate()
   {
      this.vy = 0.98 * (this.vy - (this._y - this.baseY) / 8);
      this._y += this.vy;
      var _loc3_;
      var _loc2_ = this.plats.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.plats[_loc2_];
         _loc3_._y = this._y + _loc3_.dy;
         _loc3_.speed = this.vx;
         _loc2_ = _loc2_ - 1;
      }
   }
   function playerLand(char)
   {
      this.vy += char.vSpeed / this.mass;
   }
   function playerOff(char)
   {
      if(char.vSpeed < 0)
      {
         this.vy -= char.vSpeed / this.mass;
      }
   }
}
