class topDown.BitmapRegistry
{
   function BitmapRegistry()
   {
   }
   static function Init()
   {
      topDown.BitmapRegistry.bitmaps = {};
   }
   static function AddBitmap(bm, id)
   {
      if(topDown.BitmapRegistry.bitmaps[id] != null)
      {
         return;
      }
      topDown.BitmapRegistry.bitmaps[id] = bm;
   }
   static function GetBitmap(id)
   {
      return topDown.BitmapRegistry.bitmaps[id];
   }
   static function MakeBitmap(id, clip, trans) /*: 5 3 2 4 */
   {
      if(topDown.BitmapRegistry.bitmaps[id] != null)
      {
         return topDown.BitmapRegistry.bitmaps[id];
      }
      var _loc1_ = new flash.display.BitmapData(clip._width, clip._height, trans, 0);
      _loc1_.draw(clip);
      topDown.BitmapRegistry.bitmaps[id] = _loc1_;
      return _loc1_;
   }
   static function DeleteBitmap(id)
   {
      var _loc1_ = topDown.BitmapRegistry.bitmaps[id];
      if(_loc1_ != null)
      {
         _loc1_.dispose();
      }
   }
}
