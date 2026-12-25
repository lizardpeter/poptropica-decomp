package game.scenes.examples.dynamicBoatScene
{
   import ash.core.Component;
   import flash.geom.Rectangle;
   
   public class EntityGridElement extends Component
   {
      
      public var show:Boolean = false;
      
      public var creator:*;
      
      public var data:*;
      
      public var hitArea:Rectangle;
      
      public function EntityGridElement()
      {
         super();
      }
   }
}

