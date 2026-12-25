class HollowLog extends Entity
{
   var _height;
   var _width;
   var _x;
   var _y;
   var art;
   var attachBitmap;
   var xmid;
   function HollowLog()
   {
      super();
   }
   function init()
   {
      this.doBitmap();
      this.xmid = this._x + this._width / 2;
   }
   function doHit(p)
   {
      if(Math.abs(p._y - this._y) > this._height)
      {
         return null;
      }
      if(Math.abs(p._x - this.xmid) > this._width / 2)
      {
         return null;
      }
      p.vy = 0;
      var _loc3_ = p.vx * p.vx + p.vy * p.vy;
      if(Math.sqrt(_loc3_) < 2)
      {
         return {stuck:true};
      }
      return null;
   }
   function doBitmap()
   {
      var _loc2_ = new flash.display.BitmapData(this.art._width,this.art._height,true,0);
      _loc2_.draw(this.art);
      this.attachBitmap(_loc2_,1,null,true);
      this.art._visible = false;
   }
}
