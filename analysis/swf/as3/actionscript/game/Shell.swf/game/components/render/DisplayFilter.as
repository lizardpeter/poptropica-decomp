package game.components.render
{
   import ash.core.Component;
   import flash.display.Bitmap;
   import flash.filters.BitmapFilter;
   import flash.geom.Point;
   
   public class DisplayFilter extends Component
   {
      
      public var bitmap:Bitmap;
      
      public var filters:Vector.<BitmapFilter> = new Vector.<BitmapFilter>();
      
      public var inflate:Point = new Point();
      
      public function DisplayFilter()
      {
         super();
      }
   }
}

