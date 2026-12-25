package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import game.creators.motion.ProjectileCreator;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.hit.ProjectileCollisionNode;
   import game.nodes.hit.ProjectileHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   
   public class ProjectileHitSystem extends GameSystem
   {
      
      private var _hits:NodeList;
      
      private var _creator:ProjectileCreator;
      
      public function ProjectileHitSystem(param1:ProjectileCreator)
      {
         super(ProjectileCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         _creator = param1;
      }
      
      private function updateNode(param1:ProjectileCollisionNode, param2:Number) : void
      {
         var _loc4_:ProjectileHitNode = null;
         var _loc3_:Boolean = false;
         param1.collider.hits.length = 0;
         _loc4_ = _hits.head;
         while(_loc4_)
         {
            if(!EntityUtils.sleeping(_loc4_.entity))
            {
               if(MotionUtils.checkOverlap(param1,_loc4_))
               {
                  _loc3_ = true;
                  param1.collider.hits.push(_loc4_.id.id);
                  if(_loc4_.projectile.removeOnHit)
                  {
                     _creator.releaseEntity(_loc4_.entity);
                  }
               }
            }
            _loc4_ = _loc4_.next;
         }
         param1.collider.isHit = _loc3_;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(ProjectileHitNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _hits = null;
         param1.releaseNodeList(ProjectileHitNode);
         super.removeFromEngine(param1);
      }
   }
}

