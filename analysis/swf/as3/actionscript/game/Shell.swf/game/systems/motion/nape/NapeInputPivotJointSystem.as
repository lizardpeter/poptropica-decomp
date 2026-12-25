package game.systems.motion.nape
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import game.components.input.Input;
   import game.nodes.input.InputNode;
   import game.nodes.motion.NapePivotJointNode;
   import game.systems.GameSystem;
   
   public class NapeInputPivotJointSystem extends GameSystem
   {
      
      private var _input:Input;
      
      private var _inputNodes:NodeList;
      
      public function NapeInputPivotJointSystem()
      {
         super(NapePivotJointNode,updateNode);
      }
      
      public function updateNode(param1:NapePivotJointNode, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1.napePivotJoint.pivotJoint.active)
         {
            if(_input == null)
            {
               _input = InputNode(_inputNodes.head).input;
            }
            _loc4_ = super.group.shellApi.globalToScene(_input.target.x,"x");
            _loc3_ = super.group.shellApi.globalToScene(_input.target.y,"y");
            param1.napePivotJoint.pivotJoint.anchor1.setxy(_loc4_,_loc3_);
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _inputNodes = systemManager.getNodeList(InputNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         super.removeFromEngine(param1);
         param1.releaseNodeList(NapePivotJointNode);
         _input = null;
         _inputNodes = null;
      }
   }
}

