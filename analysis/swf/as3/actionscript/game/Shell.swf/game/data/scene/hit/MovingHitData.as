package game.data.scene.hit
{
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   
   public class MovingHitData extends HitDataComponent
   {
      
      public var points:Array;
      
      public var velocity:Number;
      
      public var pointIndex:Number;
      
      public var friction:Point;
      
      public var loop:Boolean;
      
      public var pause:Boolean;
      
      public var reachedPoint:Signal = new Signal();
      
      public var reachedFinalPoint:Signal = new Signal();
      
      public function MovingHitData()
      {
         super();
      }
   }
}

