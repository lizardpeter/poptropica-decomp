package game.systems.entity
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import game.components.entity.Detector;
   import game.nodes.entity.DetectorNode;
   import game.nodes.entity.HideNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class DetectionSystem extends GameSystem
   {
      
      private static const DEGRAD:Number = 0.017453292519943295;
      
      private var _hideList:NodeList;
      
      public function DetectionSystem()
      {
         super(DetectorNode,updateNode,addedNode);
      }
      
      private function updateNode(param1:DetectorNode, param2:Number) : void
      {
         var _loc4_:HideNode = null;
         var _loc3_:Number = NaN;
         var _loc5_:Detector = param1.detector;
         _loc4_ = _hideList.head;
         while(_loc4_)
         {
            if(!_loc4_.hide.hidden)
            {
               if(_loc5_.distance >= GeomUtils.dist(param1.spatial.x,param1.spatial.y,_loc4_.spatial.x,_loc4_.spatial.y))
               {
                  _loc3_ = GeomUtils.degreesBetween(param1.spatial.x,param1.spatial.y,_loc4_.spatial.x,_loc4_.spatial.y);
                  _loc3_ += _loc5_.offset;
                  if(_loc3_ < param1.spatialAddition.rotation + _loc5_.angle && _loc3_ > param1.spatialAddition.rotation - _loc5_.angle)
                  {
                     _loc5_.detectorHit.dispatch(_loc4_.entity);
                  }
               }
            }
            _loc4_ = _loc4_.next;
         }
      }
      
      private function addedNode(param1:DetectorNode) : void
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

