class SnowTree extends MovieClip
{
   var hittable;
   function SnowTree()
   {
      super();
      this.hittable = false;
   }
   function testHit(obj, r)
   {
      if(obj.x < this._x || obj.x > this._x + 0.5 * this._width)
      {
         return false;
      }
      if(obj.ducking == true || obj.y < 0.7 * (this._y - this._height))
      {
         return false;
      }
      this.hittable = false;
      SledGame.CurGame.onWallHit(this);
      return false;
   }
}
