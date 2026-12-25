package game.scenes.deepDive1.maze.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.components.motion.Swarmer;
   
   public class FoodFish extends Component
   {
      
      public var entity:Entity;
      
      public var swarmer:Swarmer;
      
      public var originPoint:Point;
      
      public var originSpatial:Spatial;
      
      public var originRotation:Number;
      
      public var goingIntoMouth:Boolean = false;
      
      public var state:String = "resting";
      
      public function FoodFish()
      {
         super();
      }
      
      public function returnToOrigin() : void
      {
         var spatial:Spatial = entity.get(Spatial);
         var motion:Motion = entity.get(Motion);
         var display:Display = entity.get(Display);
         state = "resting";
         spatial.x = originPoint.x;
         spatial.y = originPoint.y;
         spatial.rotation = originRotation;
         swarmer = new Swarmer();
         swarmer.followTarget = new FollowTarget(new Spatial(originPoint.x,originPoint.y));
         swarmer.alignWeight = 8;
         swarmer.separationWeight = 7;
         swarmer.cohesionWeight = 5;
         swarmer.wanderWeight = 3;
         swarmer.tetherWeight = 10;
         swarmer.followWeight = 10;
         entity.add(swarmer);
         entity.add(new Sleep());
         motion.pause = false;
         goingIntoMouth = false;
         display.visible = true;
      }
   }
}

