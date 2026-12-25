package game.systems.entity
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import flash.display.DisplayObjectContainer;
   import game.nodes.entity.ZDepthControlNode;
   import game.nodes.entity.ZDepthNode;
   import game.systems.GameSystem;
   
   public class ZDepthSystem extends GameSystem
   {
      
      private var _zNodes:NodeList;
      
      public function ZDepthSystem()
      {
         super(ZDepthControlNode,updateNode);
         super._defaultPriority = 92;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _zNodes = param1.getNodeList(ZDepthNode);
      }
      
      public function updateNode(param1:ZDepthControlNode, param2:Number) : void
      {
         var _loc4_:ZDepthNode = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         _zNodes.insertionSort(sortZNodes);
         var _loc3_:DisplayObjectContainer = param1.display.displayObject;
         var _loc7_:int = -999;
         if(!_loc3_)
         {
            return;
         }
         _loc4_ = _zNodes.head;
         while(_loc4_)
         {
            if(_loc4_.display)
            {
               if(_loc4_.display.displayObject)
               {
                  _loc3_.addChild(_loc4_.display.displayObject);
               }
            }
            _loc4_ = _loc4_.next;
         }
      }
      
      private function sortZNodes(param1:ZDepthNode, param2:ZDepthNode) : Number
      {
         if(param1.zDepth.z < param2.zDepth.z)
         {
            return -1;
         }
         if(param1.zDepth.z > param2.zDepth.z)
         {
            return 1;
         }
         return 0;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ZDepthNode);
         _zNodes = null;
         super.removeFromEngine(param1);
      }
   }
}

