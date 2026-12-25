class GlyphCompare
{
   static var START_ERROR = 20;
   static var POINT_ERROR = 30;
   static var LENGTH_ERROR = 0.18;
   function GlyphCompare(refGlyph)
   {
      this.goalGlyph = refGlyph;
   }
   function doReset()
   {
      var _loc2_ = this.goalGlyph.getStroke(0);
      this.strokeIndex = 0;
      this.goalStroke = this.goalGlyph.getStroke(this.strokeIndex);
      this.avgScale = 1;
   }
   function nextStroke()
   {
      this.goalStroke = this.goalGlyph.getStroke(++this.strokeIndex);
      return this.goalStroke;
   }
   function compareStroke(newStroke)
   {
      this.userStroke = newStroke;
      var _loc2_ = this.goalStroke.getPoints();
      var _loc6_ = this.goalStroke.getSegLengths();
      if(this.userStroke.pts.length < _loc2_.length)
      {
         return false;
      }
      var _loc7_ = Math.abs(this.userStroke.totLength - this.goalStroke.totLength);
      if(_loc7_ / this.goalStroke.totLength > GlyphCompare.LENGTH_ERROR)
      {
         return false;
      }
      var _loc5_ = _loc2_[0];
      var _loc4_ = this.goalStroke._x + _loc5_._x - this.userStroke._x / this.avgScale;
      var _loc3_ = this.goalStroke._y + _loc5_._y - this.userStroke._y / this.avgScale;
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < GlyphCompare.START_ERROR && this.comparePoints(_loc2_, _loc6_, this.avgScale, this.avgScale) == true)
      {
         return true;
      }
      else
      {
         _loc5_ = _loc2_[_loc2_.length - 1];
         _loc4_ = this.goalStroke._x + _loc5_._x - this.userStroke._x / this.avgScale;
         _loc3_ = this.goalStroke._y + _loc5_._y - this.userStroke._y / this.avgScale;
         if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < GlyphCompare.START_ERROR)
         {
            return this.compareReverse(_loc2_, _loc6_, this.avgScale, this.avgScale);
         }
      }
      return false;
   }
   function comparePoints(pts, lens, scalex, scaley) /*: 14 10 12 11 13 */
   {
      var _loc8_ = pts.length;
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      var _loc7_ = pts[0];
      var _loc9_ = 0;
      var _loc6_ = undefined;
      var _loc4_ = undefined;
      for(var _loc2_ = 1; _loc2_ < _loc8_; _loc2_++)
      {
         _loc5_ = pts[_loc2_];
         _loc3_ = this.userStroke.getPercentPt(lens[_loc2_] / this.goalStroke.totLength);
         _loc6_ = _loc5_._x - _loc7_._x - _loc3_._x * scalex;
         _loc4_ = _loc5_._y - _loc7_._y - _loc3_._y * scaley;
         _loc9_ += Math.sqrt(_loc6_ * _loc6_ + _loc4_ * _loc4_);
      }
      return _loc9_ / _loc8_ < GlyphCompare.POINT_ERROR;
   }
   function compareReverse(pts, lens, scalex, scaley) /*: 14 10 12 11 13 */
   {
      var _loc8_ = pts.length;
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      var _loc7_ = pts[_loc8_ - 1];
      var _loc9_ = 0;
      var _loc6_ = undefined;
      var _loc4_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc8_; _loc2_++)
      {
         _loc5_ = pts[_loc2_];
         _loc3_ = this.userStroke.getPercentPt(1 - lens[_loc2_] / this.goalStroke.totLength);
         _loc6_ = _loc5_._x - _loc7_._x - _loc3_._x * scalex;
         _loc4_ = _loc5_._y - _loc7_._y - _loc3_._y * scaley;
         _loc9_ += Math.sqrt(_loc6_ * _loc6_ + _loc4_ * _loc4_);
      }
      return _loc9_ / _loc8_ < GlyphCompare.POINT_ERROR;
   }
}
