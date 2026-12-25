package engine.data.display
{
   import flash.display.BitmapData;
   
   public class SharedBitmapData extends BitmapData
   {
      
      internal var _bitmapsAddedTo:int = 0;
      
      public function SharedBitmapData(param1:int, param2:int, param3:Boolean = true, param4:uint = 4294967295)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      public function get bitmapsAddedTo() : int
      {
         return this._bitmapsAddedTo;
      }
   }
}

