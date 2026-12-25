package game.systems.motion
{
   import game.components.motion.SceneObjectMotion;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.SceneObjectMotionNode;
   import game.systems.GameSystem;
   import game.util.MotionUtils;
   
   public class SceneObjectMotionSystem extends GameSystem
   {
      
      public function SceneObjectMotionSystem()
      {
         super(SceneObjectMotionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 15;
      }
      
      public function updateNode(param1:SceneObjectMotionNode, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc3_:Boolean = false;
         var _loc6_:SceneObjectMotion = param1.sceneObjectMotion;
         if(param1.motionBounds)
         {
            if(param1.motionBounds.bottom)
            {
               param1.motion.velocity.y = -Math.abs(param1.motion.velocity.y) * _loc6_.edgeReboundFactor;
            }
            else if(param1.motionBounds.top)
            {
               param1.motion.velocity.y = Math.abs(param1.motion.velocity.y) * _loc6_.edgeReboundFactor;
            }
            if(param1.motionBounds.left)
            {
               param1.motion.velocity.x = Math.abs(param1.motion.velocity.x) * _loc6_.edgeReboundFactor;
            }
            else if(param1.motionBounds.right)
            {
               param1.motion.velocity.x = -Math.abs(param1.motion.velocity.x) * _loc6_.edgeReboundFactor;
            }
         }
         if(_loc6_.rotateByVelocity)
         {
            _loc4_ = param1.spatial.width / 2 * param1.spatial.scale;
            param1.spatial.rotation += 360 * param1.motion.velocity.x / (2 * 3.141592653589793 * _loc4_) * param2;
         }
         if(param1.bouncePlatformCollider != null && param1.bouncePlatformCollider.isHit)
         {
            _loc3_ = true;
            if(_loc6_.rotateByPlatform)
            {
               _loc5_ = param1.bouncePlatformCollider.collisionAngleDegrees;
               if(_loc5_ < -90)
               {
                  _loc5_ += 180;
               }
               else if(_loc5_ >= 90)
               {
                  _loc5_ -= 180;
               }
               param1.motion.rotation = _loc5_;
            }
         }
         if(param1.platformCollider != null && param1.platformCollider.isHit)
         {
            _loc3_ = true;
         }
         if(param1.waterCollider != null && param1.waterCollider.isHit)
         {
            _loc3_ = true;
         }
         if(param1.radialCollider != null && param1.radialCollider.isHit)
         {
            _loc3_ = true;
         }
         if(_loc3_)
         {
            if(_loc6_.platformFriction != 0)
            {
               if(param1.motion.friction)
               {
                  param1.motion.friction.x = _loc6_.platformFriction;
               }
            }
         }
         else
         {
            if(_loc6_.applyGravity)
            {
               param1.motion.acceleration.y = MotionUtils.GRAVITY;
            }
            if(_loc6_.platformFriction != 0)
            {
               if(param1.motion.friction)
               {
                  param1.motion.friction.x = 0;
               }
            }
         }
      }
   }
}

