package game.systems.entity
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import game.nodes.entity.HideNode;
   import game.nodes.entity.NPCDetectorNode;
   import game.systems.GameSystem;
   
   public class NPCDetectionSystem extends GameSystem
   {
      
      private var _hideList:NodeList;
      
      public function NPCDetectionSystem()
      {
         super(NPCDetectorNode,updateNode,addedNode);
         this._defaultPriority = 12;
      }
      
      private function updateNode(param1:NPCDetectorNode, param2:Number) : void
      {
         var _loc3_:HideNode = null;
         _loc3_ = _hideList.head;
         while(_loc3_)
         {
            if(!_loc3_.hide.hidden)
            {
               if(param1.spatial.scaleX < 0 && _loc3_.spatial.x > param1.spatial.x || param1.spatial.scaleX >= 0 && _loc3_.spatial.x < param1.spatial.x)
               {
                  if(Math.abs(param1.spatial.x - _loc3_.spatial.x) < param1.npcDetector.distance && Math.abs(param1.spatial.y - _loc3_.spatial.y) < param1.spatial.height + param1.npcDetector.yVariant)
                  {
                     param1.npcDetector.detected.dispatch(_loc3_.entity);
                  }
               }
            }
            _loc3_ = _loc3_.next;
         }
      }
      
      private function addedNode(param1:NPCDetectorNode) : void
      {
         _hideList = systemManager.getNodeList(HideNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(HideNode);
         _hideList = null;
      }
   }
}

