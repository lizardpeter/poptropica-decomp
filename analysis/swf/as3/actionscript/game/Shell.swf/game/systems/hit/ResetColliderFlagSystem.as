package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.BitmapCollisionNode;
   import game.nodes.entity.collider.PlatformCollisionNode;
   import game.nodes.entity.collider.PlatformReboundCollisionNode;
   import game.nodes.hit.HitEntityListNode;
   import game.nodes.hit.MovieClipHitNode;
   import game.util.EntityUtils;
   
   public class ResetColliderFlagSystem extends System
   {
      
      private var _platformCollisionNodes:NodeList;
      
      private var _bitmapCollisionNodes:NodeList;
      
      private var _movieClipHitNodes:NodeList;
      
      private var _hitEntityListNodes:NodeList;
      
      private var _bouncePlatformCollisionNodes:NodeList;
      
      public function ResetColliderFlagSystem()
      {
         super();
         super._defaultPriority = 11;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function update(param1:Number) : void
      {
         var _loc3_:PlatformCollisionNode = null;
         var _loc6_:BitmapCollisionNode = null;
         var _loc5_:MovieClipHitNode = null;
         var _loc4_:HitEntityListNode = null;
         var _loc2_:PlatformReboundCollisionNode = null;
         _loc3_ = _platformCollisionNodes.head;
         while(_loc3_)
         {
            updatePlatformCollisionNode(_loc3_,param1);
            _loc3_ = _loc3_.next;
         }
         _loc6_ = _bitmapCollisionNodes.head;
         while(_loc6_)
         {
            updateBitmapCollisionNode(_loc6_,param1);
            _loc6_ = _loc6_.next;
         }
         _loc5_ = _movieClipHitNodes.head;
         while(_loc5_)
         {
            updateMovieClipHitNode(_loc5_,param1);
            _loc5_ = _loc5_.next;
         }
         _loc4_ = _hitEntityListNodes.head;
         while(_loc4_)
         {
            updateHitEntityListNode(_loc4_,param1);
            _loc4_ = _loc4_.next;
         }
         _loc2_ = _bouncePlatformCollisionNodes.head;
         while(_loc2_)
         {
            updateBouncePlatformCollisionNode(_loc2_,param1);
            _loc2_ = _loc2_.next;
         }
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _platformCollisionNodes = param1.getNodeList(PlatformCollisionNode);
         _bitmapCollisionNodes = param1.getNodeList(BitmapCollisionNode);
         _movieClipHitNodes = param1.getNodeList(MovieClipHitNode);
         _hitEntityListNodes = param1.getNodeList(HitEntityListNode);
         _bouncePlatformCollisionNodes = param1.getNodeList(PlatformReboundCollisionNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _platformCollisionNodes = null;
         _bitmapCollisionNodes = null;
         _movieClipHitNodes = null;
         _hitEntityListNodes = null;
         _bouncePlatformCollisionNodes = null;
         param1.releaseNodeList(HitEntityListNode);
         super.removeFromEngine(param1);
      }
      
      private function updateHitEntityListNode(param1:HitEntityListNode, param2:Number) : void
      {
         param1.hits.entities.length = 0;
      }
      
      private function updateMovieClipHitNode(param1:MovieClipHitNode, param2:Number) : void
      {
         if(!EntityUtils.sleeping(param1.entity))
         {
            param1.hit.isHit = false;
         }
      }
      
      private function updatePlatformCollisionNode(param1:PlatformCollisionNode, param2:Number) : void
      {
         if(!EntityUtils.sleeping(param1.entity))
         {
            param1.collider.isHit = false;
            param1.collider.baseGround = false;
            if(param1.currentHit != null)
            {
               param1.currentHit.hit = null;
            }
         }
      }
      
      private function updateBouncePlatformCollisionNode(param1:PlatformReboundCollisionNode, param2:Number) : void
      {
         if(!EntityUtils.sleeping(param1.entity))
         {
            param1.collider.isHit = false;
            if(param1.currentHit != null)
            {
               param1.currentHit.hit = null;
            }
         }
      }
      
      private function updateBitmapCollisionNode(param1:BitmapCollisionNode, param2:Number) : void
      {
         if(!EntityUtils.sleeping(param1.entity))
         {
            param1.collider.color = 0;
            param1.collider.hitX = NaN;
            param1.collider.hitY = NaN;
            param1.collider.centerColor = 0;
            param1.collider.centerHitX = NaN;
            param1.collider.centerHitY = NaN;
         }
      }
   }
}

