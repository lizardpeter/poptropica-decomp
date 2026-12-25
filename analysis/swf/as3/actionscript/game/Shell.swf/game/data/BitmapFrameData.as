package game.data
{
   import flash.display.BitmapData;
   
   public class BitmapFrameData
   {
      
      public var data:BitmapData;
      
      public var x:Number;
      
      public var y:Number;
      
      public function BitmapFrameData(param1:BitmapData, param2:Number, param3:Number)
      {
         super();
         this.data = param1;
         this.x = param2;
         this.y = param3;
      }
      
      public function destroy() : void
      {
         data.dispose();
         data = null;
      }
   }
}

