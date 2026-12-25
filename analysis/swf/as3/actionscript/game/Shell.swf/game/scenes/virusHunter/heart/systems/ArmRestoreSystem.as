package game.scenes.virusHunter.heart.systems
{
   import game.scenes.virusHunter.heart.components.ArmSegment;
   import game.scenes.virusHunter.heart.nodes.RigidArmNode;
   import game.systems.GameSystem;
   
   public class ArmRestoreSystem extends GameSystem
   {
      
      public function ArmRestoreSystem()
      {
         super(RigidArmNode,nodeUpdate,null,null);
      }
      
      public function nodeUpdate(node:RigidArmNode, time:Number) : void
      {
         var seg:ArmSegment = null;
         var dtheta:Number = NaN;
         var i:int = 0;
         if((node.mode.curMode & 0x10) == 0)
         {
            return;
         }
         var segs:Vector.<ArmSegment> = node.arm.segments;
         for(i = segs.length - 1; i >= 0; )
         {
            seg = segs[i];
            dtheta = seg.baseTheta - seg.theta;
            if(dtheta > 3.141592653589793)
            {
               dtheta -= 2 * 3.141592653589793;
            }
            else if(dtheta < -3.141592653589793)
            {
               dtheta += 2 * 3.141592653589793;
            }
            seg.theta += dtheta * time;
            seg.omega *= 0.9;
            i--;
         }
      }
      
      public function nodeAdded(node:RigidArmNode) : void
      {
      }
   }
}

