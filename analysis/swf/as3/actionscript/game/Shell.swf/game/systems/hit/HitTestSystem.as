package game.systems.hit
{
   import game.nodes.hit.HitTestNode;
   import game.systems.GameSystem;
   
   public class HitTestSystem extends GameSystem
   {
      
      public function HitTestSystem()
      {
         super(HitTestNode,updateNode);
         super._defaultPriority = 14;
      }
      
      public function updateNode(param1:HitTestNode, param2:Number) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         for each(_loc3_ in param1.entityIdList.entities)
         {
            _loc4_ = param1.hit.hitIds.indexOf(_loc3_);
            if(_loc4_ > -1)
            {
               param1.hit.hitIds.splice(_loc4_,1);
            }
            else
            {
               param1.hit.onEnter.dispatch(param1.entity,_loc3_);
            }
         }
         for each(_loc3_ in param1.hit.hitIds)
         {
            param1.hit.onExit.dispatch(param1.entity,_loc3_);
         }
         param1.hit.hitIds.length = 0;
         for each(_loc3_ in param1.entityIdList.entities)
         {
            param1.hit.hitIds.push(_loc3_);
         }
         param1.hit.hit = param1.hit.hitIds.length > 0;
      }
   }
}

