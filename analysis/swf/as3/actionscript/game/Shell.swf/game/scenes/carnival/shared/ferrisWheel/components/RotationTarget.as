package game.scenes.carnival.shared.ferrisWheel.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class RotationTarget extends Component
   {
      
      public var enabled:Boolean = false;
      
      public var useVelocityTarget:Boolean = true;
      
      public var autoRemove:Boolean = false;
      
      public var autoDisable:Boolean = true;
      
      public var maxAngularAcceleration:Number = 90;
      
      public var rotationVelocity:Number = 0;
      
      public var rotation:Number = 0;
      
      public var stopRadius:Number = 4;
      
      public var onReachedTarget:Signal;
      
      public function RotationTarget()
      {
         super();
         this.onReachedTarget = new Signal(Entity);
      }
      
      public function rotateTo(angle:Number, callback:Function = null) : void
      {
         this.rotation = angle;
         this.useVelocityTarget = false;
         this.enabled = true;
         if(Boolean(callback))
         {
            this.onReachedTarget.addOnce(callback);
         }
      }
      
      public function rotationVelocityTo(angularVelocity:Number) : void
      {
         this.rotationVelocity = angularVelocity;
         this.useVelocityTarget = true;
         this.enabled = true;
      }
   }
}

