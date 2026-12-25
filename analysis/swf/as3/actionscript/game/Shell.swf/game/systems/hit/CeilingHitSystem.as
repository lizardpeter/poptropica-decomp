package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Motion;
   import game.components.entity.collider.BitmapCollider;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.SceneCollisionNode;
   import game.nodes.hit.CeilingBitmapHitNode;
   import game.nodes.hit.CeilingHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class CeilingHitSystem extends GameSystem
   {
      
      private var _bitmapHits:NodeList;
      
      private var _hits:NodeList;
      
      public function CeilingHitSystem()
      {
         super(SceneCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 12;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(CeilingHitNode);
         _bitmapHits = param1.getNodeList(CeilingBitmapHitNode);
      }
      
      private function updateNode(param1:SceneCollisionNode, param2:Number) : void
      {
         var _loc6_:CeilingHitNode = null;
         var _loc4_:CeilingBitmapHitNode = null;
         var _loc5_:Motion = null;
         var _loc3_:Display = null;
         if(param1.climbCollider)
         {
            if(param1.climbCollider.isHit)
            {
               return;
            }
         }
         var _loc7_:BitmapCollider = param1.bitmapCollider;
         _loc5_ = param1.motion;
         if(_loc5_.velocity.y <= 0)
         {
            if(_loc7_.color != 0)
            {
               _loc4_ = _bitmapHits.head;
               while(_loc4_)
               {
                  if(_loc7_.color == _loc4_.bitmapHit.color)
                  {
                     setHit(param1,_loc4_);
                     return;
                  }
                  _loc4_ = _loc4_.next;
               }
            }
            _loc6_ = _hits.head;
            while(_loc6_)
            {
               if(!EntityUtils.sleeping(_loc6_.entity))
               {
                  _loc3_ = _loc6_.display;
                  if(_loc3_.displayObject.hitTestObject(param1.display.displayObject))
                  {
                     setHit(param1,_loc6_);
                     break;
                  }
               }
               _loc6_ = _loc6_.next;
            }
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(SceneCollisionNode);
         param1.releaseNodeList(CeilingHitNode);
         param1.releaseNodeList(CeilingBitmapHitNode);
         _hits = null;
         _bitmapHits = null;
         super.removeFromEngine(param1);
      }
      
      private function setHit(param1:SceneCollisionNode, param2:*) : void
      {
         param1.motion.zeroMotion("y");
         param1.currentHit.hit = param2.entity;
         if(param1.edge)
         {
            param1.motion.y -= param1.edge.rectangle.top;
         }
      }
   }
}

