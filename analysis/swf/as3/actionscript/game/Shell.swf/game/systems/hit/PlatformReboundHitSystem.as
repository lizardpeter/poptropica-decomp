package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.collider.BitmapCollider;
   import game.components.motion.Edge;
   import game.data.motion.time.FixedTimestep;
   import game.data.scene.hit.HitAudioData;
   import game.data.scene.hit.MoverHitData;
   import game.nodes.entity.collider.BitmapCollisionNode;
   import game.nodes.entity.collider.PlatformReboundCollisionNode;
   import game.nodes.hit.BitmapHitAreaNode;
   import game.nodes.hit.PlatformBitmapReboundHitNode;
   import game.nodes.hit.PlatformReboundHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   
   public class PlatformReboundHitSystem extends GameSystem
   {
      
      private var _hitAreaNode:BitmapHitAreaNode;
      
      private var _hitAreaNodes:NodeList;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      private var _hits:NodeList;
      
      private var _bitmapHits:NodeList;
      
      public function PlatformReboundHitSystem()
      {
         super(PlatformReboundCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 12;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(PlatformReboundHitNode);
         _bitmapHits = param1.getNodeList(PlatformBitmapReboundHitNode);
         _hitAreaNodes = param1.getNodeList(BitmapHitAreaNode);
         _hitAreaNode = _hitAreaNodes.head;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _hitAreaNode = null;
         _hitAreaNodes = null;
         param1.releaseNodeList(BitmapCollisionNode);
         param1.releaseNodeList(BitmapHitAreaNode);
         super.removeFromEngine(param1);
      }
      
      override public function update(param1:Number) : void
      {
         if(_hitAreaNode == null)
         {
            _hitAreaNode = _hitAreaNodes.head;
         }
         else
         {
            super.update(param1);
         }
      }
      
      private function updateNode(param1:PlatformReboundCollisionNode, param2:Number) : void
      {
         var _loc6_:DisplayObjectContainer = null;
         var _loc5_:PlatformReboundHitNode = null;
         var _loc12_:PlatformBitmapReboundHitNode = null;
         var _loc3_:MoverHitData = null;
         var _loc13_:Boolean = false;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc4_:Motion = param1.motion;
         var _loc10_:Edge = param1.edge;
         var _loc7_:Number = 0;
         var _loc11_:Number = 0;
         var _loc14_:BitmapCollider = param1.bitmapCollider;
         param1.collider.collisionAngleDegrees = 0;
         if(_loc14_.platformColor != 0)
         {
            _loc12_ = _bitmapHits.head;
            while(_loc12_)
            {
               if(_loc14_.platformColor == _loc12_.bitmapHit.color)
               {
                  _loc3_ = _loc12_.bitmapHit.data as MoverHitData;
                  setBounceBitmapPlatform(_loc14_.platformHitY,param1,_loc3_.bounce,_loc12_.entity,_loc12_.hitAudioData);
                  return;
               }
               _loc12_ = _loc12_.next;
            }
         }
         _loc5_ = _hits.head;
         for(; _loc5_; _loc5_ = _loc5_.next)
         {
            if(!(EntityUtils.sleeping(_loc5_.entity) || param1.entity == _loc5_.entity))
            {
               if(param1.validHit != null)
               {
                  if(_loc5_.id != null)
                  {
                     if(!param1.validHit.hitIds[_loc5_.id.id] && !param1.validHit.inverse || param1.validHit.hitIds[_loc5_.id.id] && param1.validHit.inverse)
                     {
                        continue;
                     }
                  }
               }
               if(_loc10_ != null)
               {
                  _loc11_ = _loc10_.rectangle.bottom;
               }
               _loc6_ = _loc5_.display.displayObject;
               _loc13_ = false;
               if(_loc5_.hit.hitRect != null)
               {
                  _loc8_ = _loc4_.x + _loc7_ - _loc5_.motion.x;
                  _loc9_ = _loc4_.y + _loc11_ - _loc5_.motion.y;
                  _loc13_ = _loc5_.hit.hitRect.contains(_loc8_,_loc9_);
               }
               else
               {
                  _loc13_ = _loc6_.hitTestPoint(_shellApi.offsetX(_loc4_.x + _loc7_),_shellApi.offsetY(_loc4_.y + _loc11_),true);
               }
               if(_loc13_)
               {
                  setBouncePlatform(_loc5_,param1,_loc11_,param2);
                  param1.collider.collisionAngleDegrees = MotionUtils.getPositionComponent(_loc5_).rotation;
               }
            }
         }
      }
      
      private function setBounceBitmapPlatform(param1:Number, param2:PlatformReboundCollisionNode, param3:Number, param4:Entity, param5:HitAudioData) : void
      {
         var _loc6_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Point = null;
         var _loc8_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         if(param2.bitmapCollider.platformColor != 0)
         {
            _loc6_ = 0;
            if(param2.edge)
            {
               _loc6_ = param2.edge.rectangle.bottom;
            }
            while(checkHit(param2.motion.x,param1 + _loc6_ - 1,param2.bitmapCollider.platformColor))
            {
               param1--;
            }
            param2.currentHit.hit = param4;
            param2.collider.isHit = true;
            param2.motion.y = param1;
            param2.currentHit.hitX = param2.motion.x;
            param2.currentHit.hitY = param2.motion.y;
            param3 += param2.collider.bounce;
            _loc9_ = getCollisionAngle(param2.currentHit.hitX,param2.currentHit.hitY + _loc6_,param2.bitmapCollider.platformColor);
            _loc10_ = param2.motion.velocity;
            if(Math.abs(_loc9_) < 0.08)
            {
               _loc9_ = 0;
               if(_loc10_.length < param2.motion.restVelocity)
               {
                  param2.motion.acceleration.y = 0;
                  param2.motion.velocity.y = 0;
               }
            }
            _loc8_ = Math.cos(_loc9_);
            _loc7_ = Math.sin(_loc9_);
            _loc11_ = _loc8_ * _loc10_.x + _loc7_ * _loc10_.y;
            _loc12_ = _loc8_ * _loc10_.y - _loc7_ * _loc10_.x;
            _loc12_ = _loc12_ * param3;
            _loc10_.x = _loc8_ * _loc11_ - _loc7_ * _loc12_;
            _loc10_.y = _loc8_ * _loc12_ + _loc7_ * _loc11_;
            if(_loc10_.y > 100)
            {
               if(param2.motion.acceleration.y > 0)
               {
                  EntityUtils.playAudioAction(param2.hitAudio,param5);
               }
            }
            param2.collider.collisionAngleDegrees = _loc9_ * 180 / 3.141592653589793;
         }
         else
         {
            param2.currentHit.hit = param4;
            param2.collider.isHit = true;
            param2.motion.acceleration.y = 0;
            param2.motion.velocity.y = 0;
         }
      }
      
      private function setBouncePlatform(param1:PlatformReboundHitNode, param2:PlatformReboundCollisionNode, param3:Number, param4:Number) : void
      {
         var _loc9_:* = undefined;
         var _loc10_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc11_:Point = null;
         var _loc16_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc5_:Point = null;
         var _loc12_:Point = null;
         var _loc6_:Number = NaN;
         param2.currentHit.hit = param1.entity;
         param2.collider.isHit = true;
         if(param2.motion.velocity.length > 0)
         {
            _loc9_ = MotionUtils.getPositionComponent(param1);
            _loc10_ = _loc9_.rotation * 3.141592653589793 / 180;
            _loc7_ = Math.cos(_loc10_);
            _loc15_ = Math.sin(_loc10_);
            _loc8_ = Math.tan(_loc9_.rotation * 3.141592653589793 / 180);
            _loc13_ = param2.motion.x - _loc9_.x;
            _loc17_ = param1.hit.hitRect ? getYBaseFromRect(param1,param2) : getYBaseFromDisplay(param1,param2);
            _loc11_ = param2.motion.velocity;
            _loc16_ = param2.motion.x - _loc9_.x;
            _loc14_ = param2.motion.y - _loc9_.y;
            if(Math.abs(_loc10_) < 0.08)
            {
               if(_loc11_.length < param2.motion.restVelocity)
               {
                  param2.motion.acceleration.y = 0;
                  param2.motion.velocity.y = 0;
               }
            }
            _loc5_ = new Point();
            rotate(_loc5_,_loc16_,_loc14_,_loc15_,_loc7_,true);
            _loc12_ = new Point();
            rotate(_loc12_,_loc11_.x,_loc11_.y,_loc15_,_loc7_,true);
            if(_loc12_.y < 0)
            {
               return;
            }
            _loc5_.y = -param3;
            _loc6_ = param1.hit.bounce + param2.collider.bounce;
            _loc12_.y *= _loc6_;
            rotate(_loc11_,_loc12_.x,_loc12_.y,_loc15_,_loc7_);
            _loc16_ = _loc7_ * _loc5_.x - _loc15_ * _loc5_.y;
            _loc14_ = _loc7_ * _loc5_.y + _loc15_ * _loc5_.x;
            param2.motion.x = _loc9_.x + _loc16_;
            param2.motion.y = _loc17_ + _loc14_;
            param2.currentHit.hitX = param2.motion.x;
            param2.currentHit.hitY = param2.motion.y;
         }
      }
      
      private function getYBaseFromDisplay(param1:PlatformReboundHitNode, param2:PlatformReboundCollisionNode) : Number
      {
         var _loc3_:DisplayObjectContainer = param1.display.displayObject;
         var _loc5_:Number = Math.tan(_loc3_.rotation * 3.141592653589793 / 180);
         var _loc4_:Number = param2.motion.x - _loc3_.x;
         if(param1.hit.top)
         {
            return _loc3_.y + _loc3_.getBounds(_loc3_).top * 0.9 + _loc4_ * _loc5_;
         }
         return _loc3_.y + _loc4_ * _loc5_;
      }
      
      private function getYBaseFromRect(param1:PlatformReboundHitNode, param2:PlatformReboundCollisionNode) : Number
      {
         var _loc5_:Object = MotionUtils.getPositionComponent(param1);
         var _loc4_:Number = Math.tan(_loc5_.rotation * 3.141592653589793 / 180);
         var _loc3_:Number = param2.motion.x - _loc5_.x;
         if(param1.hit.top)
         {
            return _loc5_.y + param1.hit.hitRect.top * 0.9 + _loc3_ * _loc4_;
         }
         return _loc5_.y + param1.hit.hitRect.top + param1.hit.hitRect.height / 2 + _loc3_ * _loc4_;
      }
      
      private function rotate(param1:*, param2:Number, param3:Number, param4:Number, param5:Number, param6:Boolean = false) : *
      {
         if(param6)
         {
            param1.x = param2 * param5 + param3 * param4;
            param1.y = param3 * param5 - param2 * param4;
         }
         else
         {
            param1.x = param2 * param5 - param3 * param4;
            param1.y = param3 * param5 + param2 * param4;
         }
         return param1;
      }
      
      private function getCollisionAngle(param1:Number, param2:Number, param3:uint) : Number
      {
         var _loc6_:Number = _hitAreaNode.bitmapHitArea.hitTestRadius;
         var _loc13_:Number = _hitAreaNode.bitmapHitArea.hitTestRadialSteps;
         var _loc14_:Number = 0;
         var _loc11_:Number = param1 + _loc6_ * Math.cos(_loc14_);
         var _loc12_:Number = param2 + _loc6_ * Math.sin(_loc14_);
         var _loc9_:Boolean = notEmpty(_loc11_,_loc12_);
         var _loc10_:Number = 0;
         var _loc4_:Number = 0;
         var _loc7_:Number = 0;
         var _loc8_:Number = 0;
         var _loc5_:Number = 0;
         while(_loc14_ < 2 * 3.141592653589793)
         {
            _loc14_ += 2 * 3.141592653589793 / _loc13_;
            _loc11_ = param1 + _loc6_ * Math.cos(_loc14_);
            _loc12_ = param2 + _loc6_ * Math.sin(_loc14_);
            if(_loc9_ != notEmpty(_loc11_,_loc12_))
            {
               _loc9_ = !_loc9_;
               if(++_loc10_ > 2)
               {
                  break;
               }
               if(_loc10_ > 1)
               {
                  _loc8_ = _loc11_;
                  _loc5_ = _loc12_;
               }
               else
               {
                  _loc4_ = _loc11_;
                  _loc7_ = _loc12_;
               }
            }
         }
         return Math.atan2(_loc5_ - _loc7_,_loc8_ - _loc4_);
      }
      
      private function checkHit(param1:Number, param2:Number, param3:uint) : Boolean
      {
         var _loc4_:BitmapData = _hitAreaNode.bitmapHitArea.bitmapData;
         var _loc5_:Spatial = _hitAreaNode.spatial;
         var _loc6_:uint = _loc4_.getPixel(param1 * _loc5_.scale + _loc5_.x,param2 * _loc5_.scale + _loc5_.y);
         return _loc6_ == param3;
      }
      
      private function notEmpty(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:BitmapData = _hitAreaNode.bitmapHitArea.bitmapData;
         var _loc4_:Spatial = _hitAreaNode.spatial;
         var _loc5_:uint = _loc3_.getPixel(param1 * _loc4_.scale + _loc4_.x,param2 * _loc4_.scale + _loc4_.y);
         return _loc5_ != 0;
      }
   }
}

