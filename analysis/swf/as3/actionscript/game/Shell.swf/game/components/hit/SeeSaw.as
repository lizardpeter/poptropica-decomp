package game.components.hit
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class SeeSaw extends Component
   {
      
      public var follow:Entity;
      
      public var rightMass:Number;
      
      public var leftMass:Number;
      
      public var leftMaxAngle:Number;
      
      public var rightMaxAngle:Number;
      
      public var maxTiltReached:Signal;
      
      public var maxedLeft:Boolean;
      
      public var maxedRight:Boolean;
      
      public var tiltingRight:Boolean;
      
      public var changedDirections:Signal;
      
      public function SeeSaw(param1:Number, param2:Number, param3:Number = -20, param4:Number = 20, param5:Entity = null)
      {
         super();
         leftMass = param1;
         rightMass = param2;
         leftMaxAngle = param3;
         rightMaxAngle = param4;
         follow = param5;
         maxTiltReached = new Signal(Entity,Boolean);
         changedDirections = new Signal(Entity,Boolean);
         maxedLeft = maxedRight = false;
      }
   }
}

