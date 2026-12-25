class SnowFort extends ForeObject
{
   var _height;
   var _width;
   var _x;
   var _y;
   var hittable;
   var objType;
   var sym;
   function SnowFort()
   {
      super();
      this.sym = "SnowFort";
      this.objType = SledGame.SCENERY;
      this.hittable = true;
   }
   function testHit(mc)
   {
      if(mc._x < this._x || mc._x > this._x + this._width)
      {
         return false;
      }
      if(mc._y + this._height < this._y)
      {
         return false;
      }
      this.hittable = false;
      SledGame.CurGame.onWallHit(this);
      return false;
   }
}
