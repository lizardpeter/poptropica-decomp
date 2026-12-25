package game.scenes.time.renaissance.systems
{
   import ash.core.Engine;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.hit.CurrentHit;
   import game.scenes.time.renaissance.components.HitPulley;
   import game.scenes.time.renaissance.nodes.HitPulleyNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class HitPulleySystem extends GameSystem
   {
      
      private static const STOPPED:String = "stopped";
      
      private static const RIGHT:String = "right";
      
      private static const LEFT:String = "left";
      
      private static const FLAT:String = "flat";
      
      private var motionState:String = "stopped";
      
      private var playerHit:CurrentHit;
      
      private var movableLeft:Boolean = true;
      
      private var movableRight:Boolean = true;
      
      private var stateChanged:Boolean = false;
      
      public function HitPulleySystem()
      {
         super(HitPulleyNode,updateNode);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         playerHit = group.shellApi.player.get(CurrentHit);
         super.addToEngine(systemManager);
      }
      
      public function updateNode(node:HitPulleyNode, time:Number) : void
      {
         updateState(node);
         updateMotion(node);
      }
      
      private function updateState(node:HitPulleyNode) : void
      {
         var hitPulley:HitPulley = node.hitPulley;
         var id:Id = node.id;
         if(!playerHit.hit || playerHit.hit.name != "right" && playerHit.hit.name != "left" && playerHit.hit.name != "flat")
         {
            hitPulley.hitSource = false;
            motionState = "stopped";
         }
         else if(playerHit.hit == node.entity)
         {
            hitPulley.hitSource = true;
            switch(id.id)
            {
               case "right":
                  if(movableRight)
                  {
                     motionState = "right";
                     if(!stateChanged)
                     {
                        stateChanged = true;
                     }
                  }
                  break;
               case "left":
                  if(movableLeft)
                  {
                     motionState = "left";
                     if(!stateChanged)
                     {
                        stateChanged = true;
                     }
                  }
                  break;
               case "flat":
                  motionState = "stopped";
                  if(!stateChanged)
                  {
                     stateChanged = true;
                  }
            }
         }
      }
      
      private function updateMotion(node:HitPulleyNode) : void
      {
         var hitPulley:HitPulley = node.hitPulley;
         var motion:Motion = node.motion;
         var id:Id = node.id;
         var spatial:Spatial = node.spatial;
         var distance1:Number = GeomUtils.dist(spatial.x,spatial.y,hitPulley.pointOne.x,hitPulley.pointOne.y);
         var distance2:Number = GeomUtils.dist(spatial.x,spatial.y,hitPulley.pointTwo.x,hitPulley.pointTwo.y);
         switch(motionState)
         {
            case "stopped":
               stopPulley(node);
               break;
            case "right":
               if(movableRight)
               {
                  movableLeft = true;
                  if(hitPulley.hitSource && id.id == "right")
                  {
                     if(distance1 < 6)
                     {
                        stopPulley(node);
                        movableRight = false;
                     }
                  }
                  else
                  {
                     if(stateChanged)
                     {
                        stateChanged = false;
                        super.group.shellApi.triggerEvent("pulley_move_sound");
                     }
                     movableRight = true;
                  }
                  motion.velocity = moveTo(node,hitPulley.pointOne);
               }
               else
               {
                  stopPulley(node);
               }
               break;
            case "left":
               if(movableLeft)
               {
                  movableRight = true;
                  if(hitPulley.hitSource && id.id == "left")
                  {
                     if(distance2 < 6)
                     {
                        stopPulley(node);
                        movableLeft = false;
                     }
                  }
                  else
                  {
                     if(stateChanged)
                     {
                        stateChanged = false;
                        super.group.shellApi.triggerEvent("pulley_move_sound");
                     }
                     movableLeft = true;
                  }
                  motion.velocity = moveTo(node,hitPulley.pointTwo);
               }
               else
               {
                  stopPulley(node);
               }
         }
      }
      
      private function stopPulley(node:HitPulleyNode) : void
      {
         var motion:Motion = node.motion;
         motionState = "stopped";
         if(Math.abs(motion.velocity.x) > 0 || Math.abs(motion.velocity.y) > 0)
         {
            motion.acceleration.x = motion.velocity.x = motion.previousAcceleration.x = motion.totalVelocity.x = 0;
            motion.acceleration.y = motion.velocity.y = motion.previousAcceleration.y = motion.totalVelocity.y = 0;
         }
      }
      
      private function moveTo(node:HitPulleyNode, target:Point) : Point
      {
         var dir:Number = NaN;
         var velocity:Point = null;
         var hitPulley:HitPulley = node.hitPulley;
         var spatial:Spatial = node.spatial;
         dir = GeomUtils.degreesBetween(target.x,target.y,spatial.x,spatial.y);
         velocity = new Point();
         velocity.x = Math.cos(GeomUtils.degreeToRadian(dir)) * hitPulley.acceleration;
         velocity.y = Math.sin(GeomUtils.degreeToRadian(dir)) * hitPulley.acceleration;
         return velocity;
      }
   }
}

