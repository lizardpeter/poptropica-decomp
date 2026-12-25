class Catenary extends MovieClip
{
   var thickness = 8;
   var outlineColor = 0;
   var fillColor = 3750451;
   function Catenary() /*: 5 */
   {
      super();
      this.endPt = {x: 0, y: 0};
   }
   function doDraw()
   {
      var _loc3_ = 0.25 * this.endPt.x;
      var _loc2_ = Math.abs(this.endPt.y) / 4;
      this.clear();
      this.lineStyle(this.thickness + 2, this.outlineColor, 100);
      this.moveTo(0, 0);
      this.curveTo(_loc3_, _loc2_, this.endPt.x, this.endPt.y);
      this.lineStyle(this.thickness, this.fillColor, 100);
      this.moveTo(0, 0);
      this.curveTo(_loc3_, _loc2_, this.endPt.x, this.endPt.y);
   }
   function setEndPt(x, y) /*: 4 3 2 */
   {
      this.endPt.x = x - this._x;
      this.endPt.y = y - this._y;
      this.doDraw();
   }
}
