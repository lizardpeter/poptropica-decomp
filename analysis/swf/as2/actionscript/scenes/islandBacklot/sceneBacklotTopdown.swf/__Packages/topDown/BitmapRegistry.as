class topDown.BitmapRegistry
{
   static var bitmaps;
   function BitmapRegistry()
   {
   }
   static function Init()
   {
      bitmaps = {};
   }
   static function AddBitmap(bm, id)
   {
      if(bitmaps[id] != null)
      {
         return undefined;
      }
      bitmaps[id] = bm;
   }
   static function GetBitmap(id)
   {
      return bitmaps[id];
   }
   static function MakeBitmap(id, clip, trans)
   {
      if(bitmaps[id] != null)
      {
         return bitmaps[id];
      }
      var _loc1_ = new flash.display.BitmapData(clip._width,clip._height,trans,0);
      _loc1_.draw(clip);
      bitmaps[id] = _loc1_;
      return _loc1_;
   }
   static function DeleteBitmap(id)
   {
      var _loc1_ = bitmaps[id];
      if(_loc1_ != null)
      {
         _loc1_.dispose();
      }
   }
}
