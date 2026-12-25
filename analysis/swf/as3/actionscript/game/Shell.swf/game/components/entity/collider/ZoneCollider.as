package game.components.entity.collider
{
   import ash.core.Component;
   import flash.utils.Dictionary;
   
   public class ZoneCollider extends Component
   {
      
      public var isHit:Boolean = false;
      
      public var zones:Dictionary = new Dictionary(true);
      
      public function ZoneCollider()
      {
         super();
      }
      
      override public function destroy() : void
      {
         zones = null;
         isHit = false;
      }
   }
}

