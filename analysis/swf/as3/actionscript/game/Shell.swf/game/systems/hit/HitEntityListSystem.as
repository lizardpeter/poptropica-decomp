package game.systems.hit
{
   import game.components.hit.EntityIdList;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.hit.CurrentHitNode;
   import game.systems.GameSystem;
   
   public class HitEntityListSystem extends GameSystem
   {
      
      public function HitEntityListSystem()
      {
         super(CurrentHitNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 14;
      }
      
      private function updateNode(param1:CurrentHitNode, param2:Number) : void
      {
         var _loc3_:EntityIdList = null;
         var _loc4_:String = null;
         if(param1.currentHit.hit != null)
         {
            _loc3_ = param1.currentHit.hit.get(EntityIdList);
            if(_loc3_ != null)
            {
               if(param1.id != null)
               {
                  _loc4_ = param1.id.id;
               }
               else
               {
                  _loc4_ = param1.entity.name;
               }
               if(_loc3_.entities.indexOf(_loc4_) < 0)
               {
                  _loc3_.entities.push(_loc4_);
               }
            }
         }
      }
   }
}

