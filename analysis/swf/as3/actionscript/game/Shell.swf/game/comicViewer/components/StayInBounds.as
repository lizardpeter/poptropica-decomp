package game.comicViewer.components
{
   import ash.core.Component;
   import flash.geom.Rectangle;
   
   public class StayInBounds extends Component
   {
      
      public var bounds:Rectangle;
      
      public var hitEdge:Boolean = false;
      
      public function StayInBounds(rec:Rectangle)
      {
         super();
         bounds = rec;
      }
   }
}

