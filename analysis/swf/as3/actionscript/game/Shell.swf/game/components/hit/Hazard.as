package game.components.hit
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class Hazard extends Component
   {
      
      public var active:Boolean = true;
      
      public var coolDown:Number = 1;
      
      public var interval:Number = 0;
      
      public var velocity:Point;
      
      public var damage:Number;
      
      public var collided:Boolean;
      
      public var boundingBoxOverlapHitTest:Boolean;
      
      public var velocityByHitAngle:Boolean;
      
      public var slipThrough:Boolean = false;
      
      public function Hazard(param1:Number = 0, param2:Number = 0, param3:Boolean = true)
      {
         super();
         this.velocity = new Point(param1,param2);
         this.active = param3;
      }
   }
}

