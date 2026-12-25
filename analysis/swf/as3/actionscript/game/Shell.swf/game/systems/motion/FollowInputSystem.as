package game.systems.motion
{
   import ash.core.Engine;
   import ash.tools.ListIteratingSystem;
   import game.nodes.motion.FollowInputNode;
   import game.util.Utils;
   
   public class FollowInputSystem extends ListIteratingSystem
   {
      
      public function FollowInputSystem()
      {
         super(FollowInputNode,updateNode);
         super._defaultPriority = 7;
      }
      
      public function updateNode(param1:FollowInputNode, param2:Number) : void
      {
         var _loc4_:Number = param1.input.target.x - param1.spatial.x;
         var _loc5_:Number = param1.input.target.y - param1.spatial.y;
         var _loc3_:Number = Utils.getVariableTimeEase(param1.followInput.rate,param2);
         param1.spatial.x += _loc4_ * _loc3_;
         param1.spatial.y += _loc5_ * _loc3_;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(FollowInputNode);
         super.removeFromEngine(param1);
      }
   }
}

