package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import engine.components.Motion;
   import game.components.hit.EntityIdList;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.collider.SceneObjectCollisionCircleNode;
   import game.nodes.hit.SceneObjectHitNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class SceneObjectHitCircleSystem extends GameSystem
   {
      
      private const SPRING_COLLISION:Number = 0.7;
      
      private var _hits:NodeList;
      
      public function SceneObjectHitCircleSystem()
      {
         super(SceneObjectCollisionCircleNode,updateNode);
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
      
      public function updateNode(param1:SceneObjectCollisionCircleNode, param2:Number) : void
      {
         var _loc3_:SceneObjectHitNode = null;
         if(param1.radialCollider != null && param1.radialCollider.isHit)
         {
            return;
         }
         _loc3_ = _hits.head;
         while(_loc3_)
         {
            if(_loc3_.hit.active && _loc3_.entity != param1.entity)
            {
               if(checkHit(param1,_loc3_))
               {
                  param1.sceneObjectCollider.isHit = true;
                  hit(param1,_loc3_);
                  updateHitList(param1,_loc3_);
               }
               else
               {
                  param1.sceneObjectCollider.isHit = false;
               }
            }
            _loc3_ = _loc3_.next;
         }
      }
      
      private function checkHit(param1:SceneObjectCollisionCircleNode, param2:SceneObjectHitNode) : Boolean
      {
         var _loc4_:* = getHitPosition(param2);
         var _loc3_:Number = 0;
         if(param1.edge)
         {
            _loc3_ = param1.edge.rectangle.right;
         }
         if(param2.edge)
         {
            _loc3_ += param2.edge.rectangle.right;
         }
         return GeomUtils.dist(param1.motion.x,param1.motion.y,_loc4_.x,_loc4_.y) < _loc3_;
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
      
      private function hit(param1:SceneObjectCollisionCircleNode, param2:SceneObjectHitNode) : void
      {
         var _loc3_:Motion = param1.motion;
         var _loc4_:Number = 0;
         var _loc12_:Number = 0;
         var _loc10_:* = getHitPosition(param2);
         var _loc13_:Boolean = false;
         if(param1.edge)
         {
            _loc4_ = param1.edge.rectangle.right;
         }
         if(param2.edge)
         {
            _loc12_ = param2.edge.rectangle.right;
         }
         var _loc14_:Number = _loc4_ + _loc12_;
         var _loc15_:Number = _loc10_.x - _loc3_.x;
         var _loc17_:Number = _loc10_.y - _loc3_.y;
         var _loc22_:Number = Math.atan2(_loc17_,_loc15_);
         var _loc19_:Number = Math.cos(_loc22_);
         var _loc20_:Number = Math.sin(_loc22_);
         var _loc5_:Number = _loc3_.x + _loc19_ * _loc14_;
         var _loc6_:Number = _loc3_.y + _loc20_ * _loc14_;
         var _loc11_:Number = 0;
         var _loc7_:Number = 0;
         var _loc16_:Number = 0.7;
         var _loc18_:Number = (_loc5_ - _loc10_.x) * _loc16_;
         var _loc21_:Number = (_loc6_ - _loc10_.y) * _loc16_;
         var _loc9_:Number = 1;
         var _loc8_:Number = 1;
         if(param1.mass != null && param2.mass != null)
         {
            _loc9_ = param2.mass.mass;
            _loc8_ = param1.mass.mass;
         }
         _loc3_.x -= _loc18_;
         _loc3_.y -= _loc21_;
         _loc10_.x += _loc18_;
         _loc10_.y += _loc21_;
         _loc3_.velocity.x -= _loc18_ * _loc9_;
         _loc3_.velocity.y -= _loc21_ * _loc9_;
         if(param2.motion)
         {
            if(param2.hit.minImpulseVelocity != 0)
            {
               _loc11_ = _loc19_ * param2.hit.minImpulseVelocity;
               _loc7_ = _loc20_ * param2.hit.minImpulseVelocity;
            }
            param2.motion.velocity.x += _loc11_ + _loc18_ * _loc8_;
            param2.motion.velocity.y += _loc7_ + _loc21_ * _loc8_;
         }
         if(param1.wallCollider && param2.hit.triggerPush)
         {
            param1.wallCollider.isHit = param1.wallCollider.isPushing = true;
            param1.wallCollider.direction = param1.motion.velocity.x;
         }
      }
      
      private function updateHitList(param1:SceneObjectCollisionCircleNode, param2:SceneObjectHitNode) : void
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

