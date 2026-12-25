package game.scenes.virusHunter.joesCondo.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import engine.components.Motion;
   import game.components.hit.Zone;
   import game.scenes.virusHunter.joesCondo.components.RollingObject;
   import game.scenes.virusHunter.joesCondo.nodes.RollingObjectNode;
   import game.systems.GameSystem;
   
   public class RollingObjectSystem extends GameSystem
   {
      
      public var DEG_PER_RAD:Number = 57.29577951308232;
      
      public var pusher:Entity;
      
      public function RollingObjectSystem()
      {
         super(RollingObjectNode,updateNode,nodeAdded,nodeRemoved);
      }
      
      override public function addToEngine(e:Engine) : void
      {
         super.addToEngine(e);
         pusher = group.getEntityById("player");
      }
      
      override public function removeFromEngine(engine:Engine) : void
      {
         pusher = null;
         super.removeFromEngine(engine);
      }
      
      private function updateNode(node:RollingObjectNode, time:Number) : void
      {
         var roller:RollingObject = node.roller;
         var motion:Motion = node.motion;
         motion.friction.x = Math.abs(motion.velocity.x) * roller.friction;
         if(node.collider.isHit)
         {
            motion.rotationVelocity = DEG_PER_RAD * motion.velocity.x / roller.radius;
         }
         else
         {
            motion.rotationFriction = motion.rotationVelocity * roller.friction;
         }
      }
      
      private function nodeAdded(node:RollingObjectNode) : void
      {
         if(node.roller.pusher == null)
         {
            node.roller.pusher = pusher;
         }
      }
      
      private function nodeRemoved(node:RollingObjectNode) : void
      {
         var zone:Zone = node.zoneHit;
         if(zone != null)
         {
            zone.inside.remove(updateNode);
         }
         node.roller.pusher = null;
      }
   }
}

