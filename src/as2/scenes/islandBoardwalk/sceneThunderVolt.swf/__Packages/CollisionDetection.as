class CollisionDetection
{
   function CollisionDetection()
   {
   }
   static function checkForCollision(p_clip1, p_clip2, p_alphaTolerance, offsetX, offsetY, simple) /*: 14 12 11 10 8 7 13 */
   {
      if(p_alphaTolerance == undefined)
      {
         p_alphaTolerance = 255;
      }
      if(offsetX == undefined)
      {
         offsetX = com.poptropica.models.PopModelConst.gameplayX;
      }
      if(offsetY == undefined)
      {
         offsetY = com.poptropica.models.PopModelConst.gameplayY;
      }
      var _loc4_ = p_clip1.getBounds(_root);
      var _loc3_ = p_clip2.getBounds(_root);
      _loc4_.xMin += offsetX;
      _loc4_.xMax += offsetX;
      _loc3_.xMin += offsetX;
      _loc3_.xMax += offsetX;
      _loc4_.yMin += offsetY;
      _loc4_.yMax += offsetY;
      _loc3_.yMin += offsetY;
      _loc3_.yMax += offsetY;
      if(_loc4_.xMax < _loc3_.xMin || _loc3_.xMax < _loc4_.xMin || (_loc4_.yMax < _loc3_.yMin || _loc3_.yMax < _loc4_.yMin))
      {
         return null;
      }
      else if(simple)
      {
         return true;
      }
      var _loc2_ = {};
      _loc2_.xMin = Math.max(_loc4_.xMin, _loc3_.xMin);
      _loc2_.xMax = Math.min(_loc4_.xMax, _loc3_.xMax);
      _loc2_.yMin = Math.max(_loc4_.yMin, _loc3_.yMin);
      _loc2_.yMax = Math.min(_loc4_.yMax, _loc3_.yMax);
      var _loc9_ = new flash.display.BitmapData(_loc2_.xMax - _loc2_.xMin, _loc2_.yMax - _loc2_.yMin, false);
      var _loc5_ = p_clip1.transform.concatenatedMatrix;
      _loc5_.tx -= _loc2_.xMin;
      _loc5_.ty -= _loc2_.yMin;
      _loc9_.draw(p_clip1, _loc5_, new flash.geom.ColorTransform(1, 1, 1, 1, 255, -255, -255, p_alphaTolerance));
      _loc5_ = p_clip2.transform.concatenatedMatrix;
      _loc5_.tx -= _loc2_.xMin;
      _loc5_.ty -= _loc2_.yMin;
      _loc9_.draw(p_clip2, _loc5_, new flash.geom.ColorTransform(1, 1, 1, 1, 255, 255, 255, p_alphaTolerance), "difference");
      var _loc6_ = _loc9_.getColorBoundsRect(4294967295.0, 4278255615.0);
      if(_loc6_.width == 0)
      {
         return null;
      }
      _loc6_.x += _loc2_.xMin;
      _loc6_.y += _loc2_.yMin;
      return _loc6_;
   }
   static function pointHitTest(clip, x, y) /*: 4 1 3 2 */
   {
      return clip.hitTest(x + com.poptropica.models.PopModelConst.__get__gameplayX(), y + com.poptropica.models.PopModelConst.__get__gameplayY(), true);
   }
}
