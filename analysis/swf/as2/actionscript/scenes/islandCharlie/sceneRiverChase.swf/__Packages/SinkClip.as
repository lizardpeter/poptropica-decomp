class SinkClip extends FloatClip
{
   var _height;
   var _visible;
   var _y;
   var baseY;
   var mass;
   var plats;
   var sinkTimer;
   var startY;
   var touched;
   function SinkClip()
   {
      super();
      this.sinkTimer = 10;
   }
   function init(platforms)
   {
      this.startY = this._y;
      super.init(platforms);
      this.mass *= 4;
   }
   function doUpdate()
   {
      if(this.touched == true)
      {
         if(this.sinkTimer < 0)
         {
            this._y += 0.5;
            this.baseY += 0.5;
            if(this._y - this._height > this.startY)
            {
               this.doSunk();
            }
         }
         else
         {
            this.sinkTimer = this.sinkTimer - 1;
         }
      }
      super.doUpdate();
   }
   function playerLand(char)
   {
      super.playerLand(char);
      this.touched = true;
   }
   function doSunk()
   {
      var _loc2_ = this.plats.length - 1;
      while(_loc2_ >= 0)
      {
         this.plats[_loc2_].id = null;
         _loc2_ = _loc2_ - 1;
      }
      this._visible = false;
   }
}
