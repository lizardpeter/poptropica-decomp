package game.systems.motion
{
   import engine.ShellApi;
   import game.components.motion.MotionTarget;
   import game.components.motion.TargetEntity;
   import game.nodes.motion.TargetEntityNode;
   import game.systems.GameSystem;
   
   public class TargetEntitySystem extends GameSystem
   {
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function TargetEntitySystem()
      {
         super(TargetEntityNode,updateNode);
         super._defaultPriority = 2;
      }
      
      private function updateNode(param1:TargetEntityNode, param2:Number) : void
      {
         var _loc4_:MotionTarget = null;
         var _loc3_:TargetEntity = param1.targetEntity;
         if(_loc3_.target != null && _loc3_.active)
         {
            _loc4_ = param1.motionTarget;
            _loc4_.minTargetDelta = _loc3_.minTargetDelta;
            if(_loc3_.applyCameraOffset)
            {
               _loc4_.targetX = _shellApi.globalToScene(_loc3_.target.x,"x");
               _loc4_.targetY = _shellApi.globalToScene(_loc3_.target.y,"y");
            }
            else if(_loc3_.offset != null)
            {
               _loc4_.targetX = _loc3_.target.x + _loc3_.offset.x;
               _loc4_.targetY = _loc3_.target.y + _loc3_.offset.y;
            }
            else
            {
               _loc4_.targetX = _loc3_.target.x;
               _loc4_.targetY = _loc3_.target.y;
            }
         }
      }
   }
}

