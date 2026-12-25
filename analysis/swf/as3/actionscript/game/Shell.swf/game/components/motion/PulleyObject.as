package game.components.motion
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import org.osflash.signals.Signal;
   
   public class PulleyObject extends Component
   {
      
      public var opposite:Entity;
      
      public var maxY:Number;
      
      public var currentCollisions:Vector.<String> = new Vector.<String>();
      
      public var wheel:DisplayObjectContainer;
      
      public var wheelSpeedMultiplier:Number = 0.25;
      
      public var moving:Boolean;
      
      public var startMoving:Signal;
      
      public var stopMoving:Signal;
      
      public function PulleyObject(param1:Entity, param2:Number)
      {
         super();
         this.opposite = param1;
         this.maxY = param2;
         startMoving = new Signal(Entity);
         stopMoving = new Signal(Entity);
      }
   }
}

