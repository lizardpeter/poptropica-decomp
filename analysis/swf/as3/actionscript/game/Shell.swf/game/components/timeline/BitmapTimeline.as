package game.components.timeline
{
   import ash.core.Component;
   import flash.display.Bitmap;
   
   public class BitmapTimeline extends Component
   {
      
      public var bitmap:Bitmap;
      
      public var frame:int;
      
      public function BitmapTimeline(param1:Bitmap)
      {
         super();
         this.bitmap = param1;
      }
   }
}

