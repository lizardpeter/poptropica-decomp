package game.scenes.deepDive2.predatorArea.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   
   public class Shark extends Component
   {
      
      public var swimPoint:Point;
      
      public var attackPoint:Point;
      
      public var bite:Signal = new Signal();
      
      public var foodFish:Vector.<Entity> = new Vector.<Entity>();
      
      public var targetEntity:Entity;
      
      public function Shark()
      {
         super();
      }
   }
}

