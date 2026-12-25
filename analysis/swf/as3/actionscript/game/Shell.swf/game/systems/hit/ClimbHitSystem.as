package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Motion;
   import game.components.entity.collider.BitmapCollider;
   import game.components.motion.Edge;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.ClimbCollisionNode;
   import game.nodes.hit.ClimbBitmapHitNode;
   import game.nodes.hit.ClimbHitNode;
   import game.nodes.hit.WallBitmapHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class ClimbHitSystem extends GameSystem
   {
      
      private var _bitmapHits:NodeList;
      
      private var _hits:NodeList;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function ClimbHitSystem()
      {
         super(ClimbCollisionNode,updateNode,null,null);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(ClimbHitNode);
         _bitmapHits = param1.getNodeList(ClimbBitmapHitNode);
      }
      
      private function updateNode(param1:ClimbCollisionNode, param2:Number) : void
      {
         var _loc3_:Display = null;
         var _loc8_:ClimbHitNode = null;
         var _loc7_:ClimbBitmapHitNode = null;
         var _loc4_:Edge = null;
         var _loc6_:Motion = param1.motion;
         var _loc5_:Number = 0;
         var _loc9_:BitmapCollider = param1.bitmapCollider;
         if(_loc9_ != null)
         {
            if(_loc9_.centerColor != 0)
            {
               _loc7_ = _bitmapHits.head;
               for(; _loc7_; _loc7_ = _loc7_.next)
               {
                  if(param1.validHit != null)
                  {
                     if(_loc7_.id != null)
                     {
                        if(!param1.validHit.hitIds[_loc7_.id.id] && !param1.validHit.inverse || param1.validHit.hitIds[_loc7_.id.id] && param1.validHit.inverse)
                        {
                           continue;
                        }
                     }
                  }
                  if(_loc9_.centerColor == _loc7_.bitmapHit.color)
                  {
                     bitmapHit(param1,_loc7_);
                     return;
                  }
               }
            }
         }
         _loc8_ = _hits.head;
         for(; _loc8_; _loc8_ = _loc8_.next)
         {
            if(!EntityUtils.sleeping(_loc8_.entity))
            {
               _loc3_ = _loc8_.display;
               _loc4_ = param1.edge;
               if(_loc4_ != null)
               {
                  _loc5_ = _loc4_.rectangle.bottom;
               }
               if(param1.validHit != null)
               {
                  if(_loc8_.id != null)
                  {
                     if(!param1.validHit.hitIds[_loc8_.id.id] && !param1.validHit.inverse || param1.validHit.hitIds[_loc8_.id.id] && param1.validHit.inverse)
                     {
                        continue;
                     }
                  }
               }
               if(_loc3_.displayObject.hitTestPoint(_shellApi.offsetX(param1.motion.x),_shellApi.offsetY(param1.motion.y) + _loc5_,true))
               {
                  hit(param1,_loc8_,_loc3_);
                  return;
               }
            }
         }
         param1.collider.isHit = false;
      }
      
      private function hit(param1:ClimbCollisionNode, param2:*, param3:Display = null) : void
      {
         if(!param1.collider.isHit)
         {
            param1.collider.isHit = true;
            if(param3 != null)
            {
               param1.motion.x = param3.displayObject.x;
            }
         }
         param1.currentHit.hit = param2.entity;
      }
      
      private function bitmapHit(param1:ClimbCollisionNode, param2:ClimbBitmapHitNode) : void
      {
         if(!param1.collider.isHit)
         {
            param1.collider.isHit = true;
         }
         param1.currentHit.hit = param2.entity;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(ClimbCollisionNode);
         param1.releaseNodeList(ClimbHitNode);
         param1.releaseNodeList(WallBitmapHitNode);
         _hits = null;
         super.removeFromEngine(param1);
      }
   }
}

