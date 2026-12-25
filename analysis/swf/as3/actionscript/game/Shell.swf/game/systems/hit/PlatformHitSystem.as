package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.ShellApi;
   import engine.components.Motion;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.collider.BitmapCollider;
   import game.components.hit.Platform;
   import game.components.motion.Edge;
   import game.data.motion.time.FixedTimestep;
   import game.data.scene.hit.EmitterHitData;
   import game.data.scene.hit.HitAudioData;
   import game.data.scene.hit.HitDataComponent;
   import game.data.scene.hit.MoverHitData;
   import game.nodes.entity.collider.PlatformCollisionNode;
   import game.nodes.hit.PlatformBitmapHitNode;
   import game.nodes.hit.PlatformHitNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   
   public class PlatformHitSystem extends GameSystem
   {
      
      private const MIN_HIT_DIST:int = 100;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      private var _hits:NodeList;
      
      private var _bitmapHits:NodeList;
      
      public function PlatformHitSystem()
      {
         super(PlatformCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 12;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _hits = param1.getNodeList(PlatformHitNode);
         _bitmapHits = param1.getNodeList(PlatformBitmapHitNode);
      }
      
      private function updateNode(param1:PlatformCollisionNode, param2:Number) : void
      {
         var _loc6_:DisplayObjectContainer = null;
         var _loc5_:PlatformHitNode = null;
         var _loc13_:PlatformBitmapHitNode = null;
         var _loc3_:* = null;
         var _loc14_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc4_:Motion = param1.motion;
         var _loc11_:Edge = param1.edge;
         var _loc8_:Number = 0;
         var _loc12_:Number = 0;
         var _loc15_:BitmapCollider = param1.bitmapCollider;
         param1.collider.collisionAngleDegrees = 0;
         if(_loc15_.platformColor != 0)
         {
            _loc13_ = _bitmapHits.head;
            while(_loc13_)
            {
               if(_loc15_.platformColor == _loc13_.bitmapHit.color)
               {
                  setPlatform(_loc15_.platformHitY,param1,_loc13_.entity,_loc13_.hitAudioData,isStickToPlatform(_loc13_.hit,_loc13_.bitmapHit.data));
                  return;
               }
               _loc13_ = _loc13_.next;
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
               if(_loc11_ != null)
               {
                  _loc12_ = _loc11_.rectangle.bottom;
               }
               _loc6_ = _loc5_.display.displayObject;
               _loc14_ = false;
               if(_loc5_.hit.hitRect != null)
               {
                  if(_loc5_.motion)
                  {
                     _loc9_ = _loc4_.x + _loc8_ - _loc5_.motion.x;
                     _loc10_ = _loc4_.y + _loc12_ - _loc5_.motion.y;
                     _loc14_ = _loc5_.hit.hitRect.contains(_loc9_,_loc10_);
                  }
               }
               else
               {
                  _loc14_ = _loc6_.hitTestPoint(_shellApi.offsetX(_loc4_.x + _loc8_),_shellApi.offsetY(_loc4_.y + _loc12_),true);
               }
               if(_loc14_)
               {
                  if(platformHit(_loc5_,param1,_loc12_,param2))
                  {
                     param1.collider.collisionAngleDegrees = MotionUtils.getPositionComponent(_loc5_).rotation;
                  }
               }
            }
         }
      }
      
      private function isStickToPlatform(param1:Platform = null, param2:HitDataComponent = null) : Boolean
      {
         var _loc3_:Boolean = false;
         if(param1 != null)
         {
            _loc3_ = param1.stickToPlatforms;
         }
         if(param2 != null)
         {
            if(!_loc3_)
            {
               if(param2 is MoverHitData)
               {
                  _loc3_ = Boolean(MoverHitData(param2).stickToPlatforms);
               }
            }
         }
         return _loc3_;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(PlatformCollisionNode);
         param1.releaseNodeList(PlatformHitNode);
         param1.releaseNodeList(PlatformBitmapHitNode);
         _hits = null;
         _bitmapHits = null;
         super.removeFromEngine(param1);
      }
      
      private function platformHit(param1:PlatformHitNode, param2:PlatformCollisionNode, param3:Number, param4:Number) : Boolean
      {
         var _loc6_:Number = NaN;
         var _loc7_:Number = param1.hit.hitRect ? getYBaseFromRect(param1,param2) : getYBaseFromDisplay(param1,param2);
         var _loc5_:Number = Math.max(100,Math.ceil(param2.motion.velocity.length) * param4);
         var _loc8_:Boolean = isStickToPlatform(param1.hit);
         if(Math.abs(_loc7_ - param2.motion.y - param3) <= _loc5_)
         {
            _loc6_ = 0;
            if(param1.motion != null && param1.motion.velocity)
            {
               if(param1.motion.velocity.x != 0)
               {
                  if(param2.motion.parentVelocity == null)
                  {
                     param2.motion.parentVelocity = new Point(0,0);
                  }
                  param2.motion.parentVelocity.x = param1.motion.velocity.x * param2.motion.parentMotionFactor;
               }
               if(param1.motion.velocity.y > 0)
               {
                  _loc6_ = param1.motion.velocity.y * param4 * 0.5;
               }
               else if(param1.motion.velocity.y < 0)
               {
                  _loc6_ = param1.motion.velocity.y * param4;
               }
               if(_loc6_ != 0)
               {
                  _loc8_ = true;
               }
            }
            return setPlatform(_loc7_ - param3 + _loc6_,param2,param1.entity,param1.hitAudioData,_loc8_);
         }
         return false;
      }
      
      private function getYBaseFromRect(param1:PlatformHitNode, param2:PlatformCollisionNode) : Number
      {
         var _loc5_:Object = MotionUtils.getPositionComponent(param1);
         var _loc6_:Number = Number(_loc5_.rotation);
         if(param1.hit.limitHitRectAngle)
         {
            if(_loc6_ <= -180)
            {
               _loc6_ += 360;
            }
            else if(_loc6_ >= 180)
            {
               _loc6_ -= 360;
            }
            while(_loc6_ > 45 || _loc6_ < -45)
            {
               if(_loc6_ > 45)
               {
                  _loc6_ -= 90;
               }
               else if(_loc6_ < -45)
               {
                  _loc6_ += 90;
               }
            }
         }
         var _loc4_:Number = Math.tan(_loc6_ * 3.141592653589793 / 180);
         var _loc3_:Number = param2.motion.x - _loc5_.x;
         if(param1.hit.top)
         {
            return _loc5_.y + param1.hit.hitRect.top * 0.9 + _loc3_ * _loc4_;
         }
         return _loc5_.y + param1.hit.hitRect.top + param1.hit.hitRect.height / 2 + _loc3_ * _loc4_;
      }
      
      private function getYBaseFromDisplay(param1:PlatformHitNode, param2:PlatformCollisionNode) : Number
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
      
      private function setPlatform(param1:Number, param2:PlatformCollisionNode, param3:Entity, param4:HitAudioData, param5:Boolean) : Boolean
      {
         var _loc6_:Boolean = false;
         if(param5)
         {
            _loc6_ = true;
         }
         else if(param2.motion.velocity.y >= 0 || param2.motion.parentAcceleration && param2.motion.parentAcceleration.y > 0 || param2.motion.parentVelocity && param2.motion.parentVelocity.y > 0)
         {
            _loc6_ = true;
         }
         if(_loc6_)
         {
            if(param2.collider.ignoreNextHit)
            {
               if(param1 - param2.currentHit.hitY <= 10)
               {
                  return false;
               }
               param2.collider.ignoreNextHit = false;
            }
            param2.currentHit.hit = param3;
            param2.collider.isHit = true;
            param2.motion.y = param1;
            param2.currentHit.hitX = param2.motion.x;
            param2.currentHit.hitY = param2.motion.y;
            if(param5 || param2.motion.velocity.y > 0)
            {
               if(param2.motion.acceleration.y > 0)
               {
                  EntityUtils.playAudioAction(param2.hitAudio,param4);
                  EntityUtils.playEmitterAction(param2.emitterHit,param3.get(EmitterHitData));
               }
               if(param2.collider.adjustMotion)
               {
                  param2.motion.acceleration.y = 0;
                  param2.motion.velocity.y = 0;
               }
            }
            return true;
         }
         return false;
      }
   }
}

