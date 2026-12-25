package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import flash.geom.Point;
   import game.components.entity.collider.SceneObjectCollider;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.GravityWellCollisionNode;
   import game.nodes.hit.GravityWellNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class GravityWellSystem extends GameSystem
   {
      
      private var _hits:NodeList;
      
      private const GRAVITY_CONST:Number = 4000;
      
      public function GravityWellSystem()
      {
         super(GravityWellCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 10;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(GravityWellNode);
      }
      
      private function updateNode(param1:GravityWellCollisionNode, param2:Number) : void
      {
         var _loc3_:GravityWellNode = null;
         var _loc4_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         _loc3_ = _hits.head;
         while(_loc3_)
         {
            _loc4_ = GeomUtils.dist(param1.spatial.x,param1.spatial.y,_loc3_.spatial.x,_loc3_.spatial.y);
            if(_loc4_ <= _loc3_.gravityWellHit.hitRange)
            {
               _loc3_.gravityWellHit.hitSignal.dispatch();
            }
            if(Math.abs(_loc4_) < _loc3_.gravityWellHit.radius && Math.abs(_loc4_) > _loc3_.gravityWellHit.hitRange)
            {
               param1.gravityWellCollider.inRange = true;
               _loc6_ = 4000 * (_loc3_.gravityWellHit.mass / (_loc4_ * _loc4_));
               _loc5_ = GeomUtils.radiansBetween(param1.spatial.x,param1.spatial.y,_loc3_.spatial.x,_loc3_.spatial.y);
               _loc7_ = _loc3_.gravityWellHit.reversed ? -1 : 1;
               if(!param1.motion.parentVelocity)
               {
                  param1.motion.parentVelocity = new Point();
               }
               param1.motion.parentVelocity.x = Math.cos(_loc5_) * _loc6_ * _loc7_;
               param1.motion.parentVelocity.y = Math.sin(_loc5_) * _loc6_ * _loc7_;
               if(param1.entity.get(SceneObjectCollider) != null)
               {
                  param1.entity.remove(SceneObjectCollider);
               }
            }
            else if(param1.gravityWellCollider.inRange)
            {
               param1.motion.zeroAcceleration();
               param1.gravityWellCollider.inRange = false;
            }
            _loc3_ = _loc3_.next;
         }
      }
   }
}

