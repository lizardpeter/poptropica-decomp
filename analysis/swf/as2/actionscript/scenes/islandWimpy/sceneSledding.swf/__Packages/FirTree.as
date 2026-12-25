class FirTree extends ForeObject
{
   var _height;
   var _width;
   var _x;
   var _y;
   var hittable;
   var objType;
   var sym;
   function FirTree()
   {
      super();
      this.hittable = true;
      this.sym = "FirTree";
      this.objType = SledGame.SCENERY;
   }
   function testHit(obj, r)
   {
      if(Math.abs(obj._x - this._x) > 0.5 * this._width)
      {
         return false;
      }
      if(obj.ducking == true || obj._y < 0.8 * (this._y - this._height))
      {
         return false;
      }
      this.hittable = false;
      SledGame.CurGame.onWallHit(this);
      return false;
   }
}
