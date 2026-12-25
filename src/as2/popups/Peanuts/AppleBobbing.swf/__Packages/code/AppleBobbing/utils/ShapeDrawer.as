class code.AppleBobbing.utils.ShapeDrawer
{
   function ShapeDrawer()
   {
   }
   static function drawCircle(targetMovieClip, radius, borderColor, borderAlpha, borderThickness, fillColor, fillAlpha) /*: 10 2 1 8 9 7 6 5 */
   {
      var _loc4_ = radius * 0.41421356237309515;
      var _loc3_ = radius * 1.4142135623730951 / 2;
      targetMovieClip.lineStyle(borderThickness, borderColor, borderAlpha);
      targetMovieClip.moveTo(radius, 0);
      targetMovieClip.beginFill(fillColor, fillAlpha);
      targetMovieClip.curveTo(radius, _loc4_, _loc3_, _loc3_);
      targetMovieClip.curveTo(_loc4_, radius, 0, radius);
      targetMovieClip.curveTo(-_loc4_, radius, -_loc3_, _loc3_);
      targetMovieClip.curveTo(-radius, _loc4_, -radius, 0);
      targetMovieClip.curveTo(-radius, -_loc4_, -_loc3_, -_loc3_);
      targetMovieClip.curveTo(-_loc4_, -radius, 0, -radius);
      targetMovieClip.curveTo(_loc4_, -radius, _loc3_, -_loc3_);
      targetMovieClip.curveTo(radius, -_loc4_, radius, 0);
      targetMovieClip.endFill();
   }
}
