package game.scenes.mocktropica.robotBossBattle.systems
{
   import game.scenes.mocktropica.robotBossBattle.components.Motion3D;
   import game.scenes.mocktropica.robotBossBattle.components.MoveTarget3D;
   import game.scenes.mocktropica.robotBossBattle.nodes.MoveTarget3DNode;
   import game.systems.GameSystem;
   
   public class MoveTarget3DSystem extends GameSystem
   {
      
      public function MoveTarget3DSystem()
      {
         super(MoveTarget3DNode,this.updateNode,this.nodeAdded,null);
      }
      
      public function updateNode(node:MoveTarget3DNode, time:Number) : void
      {
         var targetSpeed:Number = NaN;
         var target:MoveTarget3D = node.target;
         if(!target.active)
         {
            return;
         }
         var dx:Number = target.x - node.spatial.x;
         var dy:Number = target.y - node.spatial.y;
         var dz:Number = target.z - node.zdepth.z;
         var d:Number = Math.sqrt(dx * dx + dy * dy + dz * dz);
         var motion:Motion3D = node.motion;
         if(!target.continuous && d < target.stopRadius)
         {
            targetSpeed = 0;
            motion.maxAcceleration = target.decceleration;
            target.onReachedTarget.dispatch(node.entity);
         }
         else if(d < target.slowRadius)
         {
            targetSpeed = motion.maxSpeed / target.slowRadius;
            motion.maxAcceleration = target.decceleration;
         }
         else
         {
            targetSpeed = motion.maxSpeed / d;
            motion.maxAcceleration = target.acceleration;
         }
         motion.acceleration.x = dx * targetSpeed - motion.velocity.x;
         motion.acceleration.y = dy * targetSpeed - motion.velocity.y;
         motion.acceleration.z = dz * targetSpeed - motion.velocity.z;
      }
      
      private function nodeAdded(node:MoveTarget3DNode) : void
      {
      }
   }
}

