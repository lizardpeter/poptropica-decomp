package game.scenes.mocktropica.cheeseInterior.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class Wheel extends Component
   {
      
      public const RAD_PER_DEG:Number = 0.017453292519943295;
      
      public const DEG_PER_RAD:Number = 57.29577951308232;
      
      public var maxAcceleration:Number = 1.7453292519943295;
      
      public var omega:Number;
      
      public var minOmega:Number = 0.017453292519943295;
      
      public var maxOmega:Number = 12.566370614359172;
      
      public var drag:Number;
      
      public var angle:Number;
      
      public var onWheelStop:Signal;
      
      public function Wheel(curAngle:Number = 0, curDrag:Number = 1)
      {
         super();
         this.onWheelStop = new Signal(Entity,Wheel);
         this.angle = curAngle;
         this.omega = 0;
         this.drag = curDrag;
      }
   }
}

