package engine.data.display
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   
   public class SharedBitmap extends Bitmap
   {
      
      public function SharedBitmap(param1:BitmapData = null, param2:String = "auto", param3:Boolean = false)
      {
         if(param1 && param1 is SharedBitmapData)
         {
            ++SharedBitmapData(param1)._bitmapsAddedTo;
         }
         super(param1,param2,param3);
      }
      
      public function destroy() : void
      {
         this.bitmapData.dispose();
         this.bitmapData = null;
      }
      
      override public function set bitmapData(param1:BitmapData) : void
      {
         var _loc2_:BitmapData = this.bitmapData;
         if(_loc2_ == param1)
         {
            return;
         }
         if(_loc2_ && _loc2_ is SharedBitmapData)
         {
            --SharedBitmapData(_loc2_)._bitmapsAddedTo;
         }
         if(param1 && param1 is SharedBitmapData)
         {
            ++SharedBitmapData(param1)._bitmapsAddedTo;
         }
         super.bitmapData = param1;
      }
   }
}

