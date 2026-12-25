package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Motion;
   import flash.geom.Point;
   import game.components.hit.EntityIdList;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.SceneObjectCollisionRectNode;
   import game.nodes.hit.SceneObjectHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class SceneObjectHitRectSystem extends GameSystem
   {
      
      private const X_ADJUST:Number = 10;
      
      private var _hits:NodeList;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function SceneObjectHitRectSystem()
      {
         super(SceneObjectCollisionRectNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 14;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(SceneObjectHitNode);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(SceneObjectHitNode);
         _hits = null;
         super.removeFromEngine(param1);
      }
      
      public function updateNode(param1:SceneObjectCollisionRectNode, param2:Number) : void
      {
         if(param1.radialCollider != null && param1.radialCollider.isHit)
         {
            return;
         }
         checkForHits(param1);
      }
      
      private function checkForHits(param1:SceneObjectCollisionRectNode) : void
      {
         var _loc2_:SceneObjectHitNode = null;
         var _loc3_:Boolean = false;
         _loc2_ = _hits.head;
         while(_loc2_)
         {
            if(param1.entity != _loc2_.entity)
            {
               if(_loc2_.hit.active)
               {
                  if(checkHit(param1,_loc2_))
                  {
                     _loc3_ = hit(param1,_loc2_);
                     updateHitList(param1,_loc2_);
                     if(_loc3_)
                     {
                        EntityUtils.playAudioAction(_loc2_.hitAudio,_loc2_.hitAudioData,"push");
                     }
                  }
               }
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      private function checkHit(param1:SceneObjectCollisionRectNode, param2:SceneObjectHitNode) : Boolean
      {
         var _loc5_:* = getHitPosition(param2);
         var _loc7_:Number = 0;
         var _loc4_:Number = 0;
         var _loc3_:Number = 0;
         var _loc6_:Number = 0;
         if(param1.edge)
         {
            _loc7_ = param1.edge.rectangle.right;
            _loc4_ = -param1.edge.rectangle.left;
            _loc3_ = -param1.edge.rectangle.top;
            _loc6_ = param1.edge.rectangle.bottom;
         }
         if(param2.edge)
         {
            _loc7_ -= param2.edge.rectangle.left;
            _loc4_ += param2.edge.rectangle.right;
            _loc3_ -= param2.edge.rectangle.top;
            _loc6_ += param2.edge.rectangle.bottom;
         }
         if(param1.motion.x > _loc5_.x - _loc4_ && param1.motion.x < _loc5_.x + _loc7_ && param1.motion.y > _loc5_.y - _loc3_ && param1.motion.y < _loc5_.y + _loc6_)
         {
            return true;
         }
         return false;
      }
      
      private function getHitPosition(param1:SceneObjectHitNode) : *
      {
         var _loc2_:* = undefined;
         if(param1.motion)
         {
            _loc2_ = param1.motion;
         }
         else
         {
            _loc2_ = param1.spatial;
         }
         return _loc2_;
      }
      
      private function hit(param1:SceneObjectCollisionRectNode, param2:SceneObjectHitNode) : Boolean
      {
         var _loc8_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc4_:Motion = param1.motion;
         var _loc9_:Number = 0;
         var _loc6_:Number = 0;
         var _loc5_:Number = 0;
         var _loc3_:Number = 0;
         var _loc7_:* = getHitPosition(param2);
         if(param1.edge)
         {
            _loc9_ = param1.edge.rectangle.right;
            _loc6_ = -param1.edge.rectangle.left;
            _loc3_ = param1.edge.rectangle.bottom;
         }
         if(_loc4_.y + _loc3_ >= _loc7_.y)
         {
            if(param2.edge)
            {
               _loc9_ -= param2.edge.rectangle.left;
               _loc6_ += param2.edge.rectangle.right;
               _loc5_ = -param2.edge.rectangle.top;
            }
            _loc8_ = 0;
            _loc10_ = 1;
            if(param1.mass != null && param2.mass != null)
            {
               _loc8_ = param2.mass.mass;
               _loc10_ = param1.mass.mass;
            }
            if(_loc7_.x > _loc4_.x && _loc7_.x - _loc4_.x < _loc9_)
            {
               _loc4_.x = _loc7_.x - _loc6_;
               if(_loc4_.velocity.x > 0)
               {
                  if(!param2.hit.anchored)
                  {
                     applyCollisionForce(_loc4_,_loc10_,_loc8_,param2);
                  }
                  triggerPush(param1,param2);
                  return true;
               }
            }
            else if(_loc7_.x < _loc4_.x && _loc4_.x - _loc7_.x < _loc6_)
            {
               _loc4_.x = _loc7_.x + _loc9_;
               if(_loc4_.velocity.x < 0)
               {
                  if(!param2.hit.anchored)
                  {
                     applyCollisionForce(_loc4_,_loc10_,_loc8_,param2);
                  }
                  triggerPush(param1,param2);
                  return true;
               }
            }
         }
         return false;
      }
      
      private function applyCollisionForce(param1:Motion, param2:Number, param3:Number, param4:SceneObjectHitNode) : void
      {
         var _loc5_:Number = NaN;
         if(param3 > 0)
         {
            _loc5_ = (1 - param2 / (param3 + param2)) * -param1.velocity.x;
            if(param1.parentVelocity == null)
            {
               param1.parentVelocity = new Point(_loc5_,0);
            }
            else
            {
               param1.parentVelocity.x += _loc5_;
            }
            if(param4.motion)
            {
               param4.motion.velocity.x = param1.velocity.x + _loc5_;
            }
         }
         else if(param4.motion)
         {
            param4.motion.velocity.x = param1.velocity.x;
         }
      }
      
      private function triggerPush(param1:SceneObjectCollisionRectNode, param2:SceneObjectHitNode) : void
      {
         if(param1.wallCollider && param2.hit.triggerPush)
         {
            param1.wallCollider.isHit = param1.wallCollider.isPushing = true;
            param1.wallCollider.direction = param1.motion.velocity.x;
         }
      }
      
      private function updateHitList(param1:SceneObjectCollisionRectNode, param2:SceneObjectHitNode) : void
      {
         var _loc4_:String = null;
         var _loc3_:EntityIdList = param2.hits;
         if(_loc3_ != null)
         {
            if(param1.id)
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

