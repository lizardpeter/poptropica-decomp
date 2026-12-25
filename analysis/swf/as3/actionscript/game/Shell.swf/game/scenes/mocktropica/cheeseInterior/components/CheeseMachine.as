package game.scenes.mocktropica.cheeseInterior.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class CheeseMachine extends Component
   {
      
      public var _wheel:Entity;
      
      public var _indicator:Entity;
      
      public var machineSpeed:Number = 1;
      
      public var targetSpeed:Number;
      
      public var _breakMachine:Boolean = false;
      
      public var breakTimer:Number = 0;
      
      public var onMachineBroken:Signal;
      
      public function CheeseMachine(wheel:Entity, indicator:Entity)
      {
         super();
         this._wheel = wheel;
         this._indicator = indicator;
         this.targetSpeed = this.machineSpeed;
         this.onMachineBroken = new Signal(Entity,CheeseMachine);
      }
      
      public function breakMachine(breakTime:Number) : void
      {
         this._breakMachine = true;
         this.breakTimer = breakTime;
      }
      
      public function setTargetSpeed(target:Number) : void
      {
         this.targetSpeed = target;
      }
   }
}

