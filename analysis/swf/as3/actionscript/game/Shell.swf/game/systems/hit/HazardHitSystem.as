package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Motion;
   import game.components.entity.collider.BitmapCollider;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.HazardCollisionNode;
   import game.nodes.hit.HazardBitmapHitNode;
   import game.nodes.hit.HazardHitNode;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   
   public class HazardHitSystem extends System
   {
      
      [Inject]
      public var _shellApi:ShellApi;
      
      private var _colliderNodes:NodeList;
      
      private var _hits:NodeList;
      
      private var _bitmapHits:NodeList;
      
      public function HazardHitSystem()
      {
         super();
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         this._defaultPriority = 13;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _colliderNodes = param1.getNodeList(HazardCollisionNode);
         _hits = param1.getNodeList(HazardHitNode);
         _bitmapHits = param1.getNodeList(HazardBitmapHitNode);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:HazardCollisionNode = null;
         var _loc7_:HazardHitNode = null;
         var _loc4_:Motion = null;
         var _loc3_:Display = null;
         var _loc8_:BitmapCollider = null;
         var _loc5_:HazardBitmapHitNode = null;
         var _loc6_:Boolean = false;
         _loc2_ = _colliderNodes.head;
         while(_loc2_)
         {
            _loc4_ = _loc2_.motion;
            if(_loc2_.collider.coolDown > 0)
            {
               _loc2_.collider.coolDown -= param1;
               _loc2_.collider.isHit = false;
               break;
            }
            if(_loc2_.collider.interval > 0)
            {
               _loc2_.collider.interval -= param1;
            }
            _loc8_ = _loc2_.bitmapCollider;
            if(_loc8_)
            {
               if(_loc8_.color != 0)
               {
                  _loc5_ = _bitmapHits.head;
                  while(_loc5_)
                  {
                     if(_loc8_.color == _loc5_.bitmapHit.color && _loc5_.hit.active)
                     {
                        hit(_loc2_,_loc5_);
                        return;
                     }
                     _loc5_ = _loc5_.next;
                  }
               }
            }
            _loc7_ = _hits.head;
            while(_loc7_)
            {
               if(!(EntityUtils.sleeping(_loc7_.entity) || _loc2_.entity == _loc7_.entity || !_loc7_.hit.active))
               {
                  _loc3_ = _loc7_.display;
                  if(_loc7_.hit.boundingBoxOverlapHitTest)
                  {
                     _loc6_ = MotionUtils.checkOverlap(_loc2_,_loc7_);
                  }
                  else
                  {
                     _loc6_ = Boolean(_loc3_.displayObject.hitTestPoint(_shellApi.offsetX(_loc2_.motion.x),_shellApi.offsetY(_loc2_.motion.y),true));
                  }
                  if(_loc6_)
                  {
                     hit(_loc2_,_loc7_);
                     return;
                  }
                  _loc2_.collider.isHit = _loc7_.hit.collided = false;
               }
               _loc7_ = _loc7_.next;
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      private function hit(param1:HazardCollisionNode, param2:Object) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         if(param2 is HazardBitmapHitNode)
         {
            _loc3_ = param1.bitmapCollider.hitX;
            _loc4_ = param1.bitmapCollider.hitY;
         }
         else
         {
            _loc3_ = Number(param2.spatial.x);
            _loc4_ = Number(param2.spatial.y);
         }
         if(param2.hit.slipThrough)
         {
            if(param1.motion.velocity.x > 0)
            {
               param1.motion.velocity.x = param2.hit.velocity.x;
            }
            else
            {
               param1.motion.velocity.x = -param2.hit.velocity.x;
            }
            param1.motion.velocity.y = -param2.hit.velocity.y;
         }
         else if(param2.hit.velocityByHitAngle)
         {
            _loc5_ = param1.motion.x - _loc3_;
            _loc6_ = param1.motion.y - _loc4_;
            _loc7_ = Math.atan2(_loc6_,_loc5_);
            _loc8_ = Math.abs(param2.hit.velocity.length);
            param1.motion.velocity.x = Math.cos(_loc7_) * _loc8_;
            param1.motion.velocity.y = Math.sin(_loc7_) * _loc8_;
         }
         else
         {
            if(_loc3_ > param1.motion.x)
            {
               param1.motion.velocity.x = -param2.hit.velocity.x;
            }
            else
            {
               param1.motion.velocity.x = param2.hit.velocity.x;
            }
            param1.motion.velocity.y = -param2.hit.velocity.y;
         }
         param1.collider.isHit = param2.hit.collided = true;
         param1.currentHit.hit = param2.entity;
         param1.motion.acceleration.x = 0;
         param1.motion.acceleration.y = 0;
         EntityUtils.playAudioAction(param1.hitAudio,param2.hitAudioData);
         param1.collider.coolDown = param2.hit.coolDown;
         param1.collider.interval = param2.hit.interval;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(HazardCollisionNode);
         param1.releaseNodeList(HazardHitNode);
         param1.releaseNodeList(HazardBitmapHitNode);
         _colliderNodes = null;
         _hits = null;
      }
   }
}

