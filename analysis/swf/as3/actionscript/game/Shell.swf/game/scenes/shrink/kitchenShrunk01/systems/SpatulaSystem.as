package game.scenes.shrink.kitchenShrunk01.systems
{
   import ash.core.Entity;
   import engine.components.Motion;
   import engine.util.Command;
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   import game.scenes.shrink.kitchenShrunk01.nodes.SpatulaNode;
   import game.systems.GameSystem;
   import game.util.MotionUtils;
   import game.util.PointUtils;
   
   public class SpatulaSystem extends GameSystem
   {
      
      public const DEFAULT_AIR_VEL_X:Number = 500;
      
      public const DEFAULT_RUN_VEL_X:Number = 800;
      
      public function SpatulaSystem()
      {
         super(SpatulaNode,updateNode,onNodeAdded);
      }
      
      public function onNodeAdded(node:SpatulaNode) : void
      {
         node.spatula.headHit.onEnter.add(Command.create(hitHead,node));
         node.spatula.handleHit.onEnter.add(Command.create(hitHandle,node));
      }
      
      private function hitHandle(handle:Entity, hitId:String, node:SpatulaNode) : void
      {
         var i:int = 0;
         var id:String = null;
         var entity:Entity = null;
         var motion:Motion = null;
         var control:CharacterMotionControl = null;
         var fsm:FSMControl = null;
         var hitEntity:Entity = group.getEntityById(hitId);
         var hitEntityMotion:Motion = hitEntity.get(Motion);
         node.spatula.atMax = false;
         node.motion.rotationVelocity = -hitEntityMotion.lastVelocity.y / (2 * 3.141592653589793);
         for(i = 0; i < node.spatula.headHit.hitIds.length; )
         {
            id = node.spatula.headHit.hitIds[i];
            entity = group.getEntityById(id);
            motion = entity.get(Motion);
            control = entity.get(CharacterMotionControl);
            if(control != null)
            {
               control.allowAutoTarget = false;
               control.maxAirVelocityX = 1.7976931348623157e+308;
               control.maxVelocityX = 1.7976931348623157e+308;
               fsm = entity.get(FSMControl);
            }
            motion.velocity = PointUtils.times(node.spatula.headTrajectory,hitEntityMotion.lastVelocity.y * node.spatula.trajectoryAmplification);
            motion.acceleration.y = MotionUtils.GRAVITY;
            i++;
         }
      }
      
      private function hitHead(head:Entity, hitId:String, node:SpatulaNode) : void
      {
         var i:int = 0;
         var id:String = null;
         var entity:Entity = null;
         var motion:Motion = null;
         var hitEntity:Entity = group.getEntityById(hitId);
         var hitEntityMotion:Motion = hitEntity.get(Motion);
         node.spatula.atMax = false;
         node.motion.rotationVelocity = hitEntityMotion.lastVelocity.y / (2 * 3.141592653589793);
         for(i = 0; i < node.spatula.handleHit.hitIds.length; )
         {
            id = node.spatula.handleHit.hitIds[i];
            entity = group.getEntityById(id);
            motion = entity.get(Motion);
            if(motion != null)
            {
               motion.velocity = PointUtils.times(node.spatula.handleTrajectory,hitEntityMotion.lastVelocity.y * node.spatula.trajectoryAmplification);
               motion.acceleration.y = MotionUtils.GRAVITY;
            }
            i++;
         }
      }
      
      public function updateNode(node:SpatulaNode, time:Number) : void
      {
         if(node.spatula.atMax)
         {
            return;
         }
         if(node.spatial.rotation > node.spatula.maxRotation && node.motion.rotationVelocity > 0)
         {
            node.spatial.rotation = node.spatula.maxRotation;
            node.spatula.atMax = true;
         }
         if(node.spatial.rotation < 0 && node.motion.rotationVelocity < 0)
         {
            node.spatial.rotation = 0;
            node.spatula.atMax = true;
         }
         if(node.spatula.headHit.hit)
         {
            node.motion.rotationAcceleration = 0;
         }
         else
         {
            node.motion.rotationAcceleration = -100;
         }
         if(node.spatula.atMax)
         {
            node.motion.rotationVelocity = 0;
            node.motion.rotationAcceleration = 0;
            if(node.spatial.rotation > 0)
            {
               node.spatula.atMax = false;
            }
         }
      }
   }
}

