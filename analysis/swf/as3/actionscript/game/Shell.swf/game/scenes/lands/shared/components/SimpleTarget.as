package game.scenes.lands.shared.components
{
   import ash.core.Component;
   
   public class SimpleTarget extends Component
   {
      
      public var targetX:Number;
      
      public var targetY:Number;
      
      public var slowRadius:Number;
      
      public var maxSpeed:Number = 6;
      
      public var vx:Number = 0;
      
      public var vy:Number = 0;
      
      public var dx:Number;
      
      public var dy:Number;
      
      public var targetDistance:Number = 0;
      
      public function SimpleTarget(tX:Number = 0, tY:Number = 0, stopRadius:Number = 64)
      {
         super();
         this.slowRadius = stopRadius;
         this.targetX = tX;
         this.targetY = tY;
      }
   }
}

