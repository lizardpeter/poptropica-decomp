class SinkClip extends FloatClip
{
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
            this.sinkTimer--;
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
      for(var _loc2_ = this.plats.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.plats[_loc2_].id = null;
      }
      this._visible = false;
   }
}
