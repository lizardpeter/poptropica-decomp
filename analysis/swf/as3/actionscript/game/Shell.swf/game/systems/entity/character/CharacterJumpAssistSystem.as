package game.systems.entity.character
{
   import flash.display.DisplayObjectContainer;
   import game.nodes.entity.character.CharacterJumpAssistNode;
   import game.nodes.entity.character.JumpTargetIndicatorNode;
   import game.scene.template.PlatformerGameScene;
   import game.systems.GameSystem;
   
   public class CharacterJumpAssistSystem extends GameSystem
   {
      
      private var _jumpIndicatorNode:JumpTargetIndicatorNode;
      
      public function CharacterJumpAssistSystem()
      {
         super(CharacterJumpAssistNode,updateNode);
         super._defaultPriority = 7;
         super.fixedTimestep = 0.016666666666666666;
      }
      
      private function updateNode(param1:CharacterJumpAssistNode, param2:Number) : void
      {
         var _loc3_:DisplayObjectContainer = null;
         if(_jumpIndicatorNode == null)
         {
            _jumpIndicatorNode = super.systemManager.getNodeList(JumpTargetIndicatorNode).head;
            if(_jumpIndicatorNode != null)
            {
               _jumpIndicatorNode.display.visible = false;
               param1.charMotionControl.targetJumping = false;
            }
         }
         if(param1.charMotionControl.jumpTargetTrigger && _jumpIndicatorNode != null)
         {
            param1.charMotionControl.allowAutoTarget = false;
            _jumpIndicatorNode.display.visible = true;
            param1.charMotionControl.jumpTargetTrigger = false;
            param1.charMotionControl.targetJumping = true;
            _loc3_ = PlatformerGameScene(super.group).hitContainer;
            _jumpIndicatorNode.timeline.gotoAndPlay("animateIn");
            _jumpIndicatorNode.spatial.x = _loc3_.mouseX;
            _jumpIndicatorNode.spatial.y = _loc3_.mouseY;
         }
      }
   }
}

