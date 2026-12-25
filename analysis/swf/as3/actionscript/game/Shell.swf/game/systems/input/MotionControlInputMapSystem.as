package game.systems.input
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import game.components.input.Input;
   import game.components.motion.MotionControl;
   import game.nodes.input.InputNode;
   import game.nodes.input.MotionControlInputMapNode;
   import game.systems.GameSystem;
   
   public class MotionControlInputMapSystem extends GameSystem
   {
      
      private var _inputNodes:NodeList;
      
      public function MotionControlInputMapSystem()
      {
         super(MotionControlInputMapNode,updateNode);
         super._defaultPriority = 2;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _inputNodes = param1.getNodeList(InputNode);
      }
      
      public function updateNode(param1:MotionControlInputMapNode, param2:Number) : void
      {
         var _loc3_:Input = null;
         var _loc4_:MotionControl = null;
         if(_inputNodes.head)
         {
            _loc3_ = InputNode(_inputNodes.head).input;
            _loc4_ = param1.motionControl;
            if(!_loc4_.lockInput)
            {
               _loc4_.inputStateChange = _loc4_.inputActive != _loc3_.inputActive;
               _loc4_.inputActive = _loc3_.inputActive;
               _loc4_.inputStateDown = _loc3_.inputStateDown;
            }
            else
            {
               _loc4_.inputStateChange = false;
            }
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(InputNode);
         param1.releaseNodeList(MotionControlInputMapNode);
         _inputNodes = null;
         super.removeFromEngine(param1);
      }
   }
}

