package game.components.hit
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Point;
   
   public class Bounce extends Component
   {
      
      public var velocity:Point;
      
      public var animate:Boolean = false;
      
      public var timeline:Entity;
      
      public function Bounce()
      {
         super();
      }
   }
}

