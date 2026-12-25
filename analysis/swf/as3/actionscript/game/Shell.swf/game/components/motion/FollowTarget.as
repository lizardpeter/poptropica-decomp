package game.components.motion
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.geom.Point;
   import org.osflash.signals.Signal;
   
   public class FollowTarget extends Component
   {
      
      public var accountForRotation:Boolean;
      
      public var rotationOffSet:Number = 0;
      
      public var reachSignal:Signal;
      
      public var isTargetReached:Boolean = false;
      
      public var target:Spatial;
      
      public var rate:Number;
      
      public var properties:Vector.<String>;
      
      public var offset:Point;
      
      public var applyCameraOffset:Boolean;
      
      public var allowXFlip:Boolean;
      
      public function FollowTarget(param1:Spatial = null, param2:Number = 1, param3:Boolean = false, param4:Boolean = false, param5:Boolean = false)
      {
         super();
         reachSignal = new Signal();
         this.target = param1;
         this.rate = param2;
         this.applyCameraOffset = param3;
         this.accountForRotation = param4;
         this.allowXFlip = param5;
         properties = new <String>["x","y"];
      }
   }
}

