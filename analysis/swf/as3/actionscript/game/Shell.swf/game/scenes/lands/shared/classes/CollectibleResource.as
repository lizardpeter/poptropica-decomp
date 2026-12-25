package game.scenes.lands.shared.classes
{
   import flash.display.BitmapData;
   
   public class CollectibleResource extends ResourceType
   {
      
      public var swf:String;
      
      public var bitmap:BitmapData;
      
      public var useBitmap:Boolean = false;
      
      public function CollectibleResource()
      {
         super();
      }
   }
}

