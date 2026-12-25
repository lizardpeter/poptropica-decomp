package game.components.hit
{
   import ash.core.Component;
   import flash.display.BitmapData;
   
   public class BitmapHitArea extends Component
   {
      
      private var _bitmapData:BitmapData;
      
      public var hitTestRadius:Number = 10;
      
      public var hitTestRadialSteps:Number = 48;
      
      public function BitmapHitArea(param1:BitmapData)
      {
         super();
         _bitmapData = param1;
      }
      
      override public function destroy() : void
      {
         if(_bitmapData)
         {
            _bitmapData.dispose();
            _bitmapData = null;
         }
         super.destroy();
      }
      
      public function get bitmapData() : BitmapData
      {
         return _bitmapData;
      }
      
      public function set bitmapData(param1:BitmapData) : void
      {
         _bitmapData = param1;
      }
   }
}

