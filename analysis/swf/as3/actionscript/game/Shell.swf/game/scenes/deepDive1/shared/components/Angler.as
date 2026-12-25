package game.scenes.deepDive1.shared.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   
   public class Angler extends Component
   {
      
      public var minWait:Number;
      
      public var maxWait:Number;
      
      public var retreatDistance:Number;
      
      public var onEaten:Signal;
      
      public var lightOn:Boolean = false;
      
      public var feeding:Boolean;
      
      public var inZone:Boolean = false;
      
      public var swimAccel:Number;
      
      public var originalLoc:Point;
      
      public var fishToEat:Entity;
      
      public function Angler(originalLoc:Point, swimAccel:Number, min:Number = 1, max:Number = 2, retreatDist:Number = 300)
      {
         super();
         this.originalLoc = originalLoc;
         this.swimAccel = swimAccel;
         minWait = min;
         maxWait = max;
         retreatDistance = retreatDist;
         onEaten = new Signal();
      }
   }
}

