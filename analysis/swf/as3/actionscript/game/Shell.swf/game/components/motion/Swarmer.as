package game.components.motion
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class Swarmer extends Component
   {
      
      public var obstacles:Vector.<Entity>;
      
      public var followTarget:FollowTarget;
      
      public var avoidWeight:Number;
      
      public var tetherWeight:Number;
      
      public var alignWeight:Number;
      
      public var separationWeight:Number;
      
      public var cohesionWeight:Number;
      
      public var wanderWeight:Number;
      
      public var followWeight:Number;
      
      public var tether:Number = 200;
      
      public var wanderRadius:Number = 40;
      
      public var wanderAngle:Number = 0;
      
      public var wanderDist:Number = 400;
      
      public var wanderMax:Number = 90;
      
      public function Swarmer(param1:Number = 8, param2:Number = 5, param3:Number = 6, param4:Number = 4, param5:Number = 10)
      {
         super();
         alignWeight = param1;
         separationWeight = param2;
         cohesionWeight = param3;
         wanderWeight = param4;
         tetherWeight = param5;
      }
   }
}

