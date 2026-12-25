package game.scenes.mocktropica.cheeseInterior.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class WheelTarget extends Component
   {
      
      public var useAngleTarget:Boolean = false;
      
      public var useOmegaTarget:Boolean = false;
      
      public var slowRadius:Number = 0.17453292519943295;
      
      public var stopRadius:Number = 0.03490658503988659;
      
      public var angle:Number;
      
      public var omega:Number;
      
      public var onTargetDone:Signal;
      
      public function WheelTarget()
      {
         super();
         this.onTargetDone = new Signal(Entity,WheelTarget);
      }
      
      public function setTargetAngle(target:Number) : void
      {
         this.angle = target;
         this.useAngleTarget = true;
         this.useOmegaTarget = false;
      }
      
      public function setTargetOmega(target:Number) : void
      {
         this.omega = target;
         this.useOmegaTarget = true;
         this.useAngleTarget = false;
      }
   }
}

