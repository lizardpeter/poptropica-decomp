package game.util
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.SpatialOffset;
   import engine.components.Tween;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.TweenSystem;
   import flash.display.DisplayObject;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Sleep;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.entity.collider.WaterCollider;
   import game.components.hit.CurrentHit;
   import game.components.motion.Destination;
   import game.components.motion.Edge;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.components.motion.Navigation;
   import game.components.motion.StretchSquash;
   import game.components.motion.TargetEntity;
   import game.components.motion.WaveMotion;
   import game.data.WaveMotionData;
   import game.systems.motion.StretchSquashSystem;
   import game.systems.motion.WaveMotionSystem;
   
   public class MotionUtils
   {
      
      public static var GRAVITY:Number = 1700;
      
      public function MotionUtils()
      {
         super();
      }
      
      public static function addWaveMotion(param1:Entity, param2:WaveMotionData, param3:Group = null) : void
      {
         var _loc4_:WaveMotion = param1.get(WaveMotion);
         if(_loc4_ == null)
         {
            _loc4_ = new WaveMotion();
            param1.add(_loc4_);
         }
         _loc4_.add(param2);
         if(!param1.get(SpatialAddition))
         {
            param1.add(new SpatialAddition());
         }
         if(param3)
         {
            param3.addSystem(new WaveMotionSystem(),10);
         }
      }
      
      public static function addStretchSquash(param1:Entity, param2:Group = null) : StretchSquash
      {
         if(!param1.get(Tween))
         {
            param1.add(new Tween());
         }
         if(!param1.get(SpatialOffset))
         {
            param1.add(new SpatialOffset());
         }
         var _loc4_:Spatial = param1.get(Spatial);
         if(_loc4_ == null)
         {
            _loc4_ = new Spatial();
            param1.add(_loc4_);
         }
         var _loc3_:Edge = param1.get(Edge);
         if(_loc3_ == null)
         {
            _loc3_ = new Edge();
            param1.add(_loc3_);
         }
         var _loc5_:StretchSquash = param1.get(StretchSquash);
         if(_loc5_ == null)
         {
            _loc5_ = new StretchSquash();
            param1.add(_loc5_);
         }
         if(param2)
         {
            param2.addSystem(new StretchSquashSystem());
            param2.addSystem(new TweenSystem());
         }
         return _loc5_;
      }
      
      public static function zeroMotion(param1:Entity, param2:String = null) : void
      {
         var _loc3_:Motion = param1.get(Motion);
         if(param2 == null || param2 == "x")
         {
            _loc3_.acceleration.x = _loc3_.velocity.x = _loc3_.previousAcceleration.x = _loc3_.totalVelocity.x = 0;
         }
         if(param2 == null || param2 == "y")
         {
            _loc3_.acceleration.y = _loc3_.velocity.y = _loc3_.previousAcceleration.y = _loc3_.totalVelocity.y = 0;
         }
         if(param2 == "rotation")
         {
            _loc3_.rotationAcceleration = _loc3_.rotationVelocity = _loc3_.previousRotation = 0;
         }
      }
      
      public static function moveToTarget(param1:Entity, param2:Number, param3:Number, param4:Boolean = false, param5:Function = null, param6:Point = null) : Destination
      {
         return MotionUtils.followPath(param1,new <Point>[new Point(param2,param3)],param5,param4,false,param6);
      }
      
      public static function followPath(param1:Entity, param2:Vector.<Point>, param3:Function = null, param4:Boolean = true, param5:Boolean = false, param6:Point = null, param7:Boolean = false) : Destination
      {
         if(!param1.get(MotionControl))
         {
            param1.add(new MotionControl());
         }
         var _loc14_:MotionTarget = param1.get(MotionTarget);
         if(!_loc14_)
         {
            _loc14_ = new MotionTarget();
            param1.add(_loc14_);
         }
         var _loc8_:Motion = param1.get(Motion);
         if(!_loc8_)
         {
            _loc8_ = new Motion();
            param1.add(_loc8_);
         }
         var _loc13_:Spatial = param1.get(Spatial);
         _loc14_.targetDeltaX = 0;
         _loc14_.targetDeltaY = 0;
         _loc14_.targetX = _loc13_.x;
         _loc14_.targetY = _loc13_.y;
         var _loc10_:TargetEntity = param1.get(TargetEntity);
         if(_loc10_ != null)
         {
            _loc10_.active = false;
         }
         if(param4)
         {
         }
         var _loc9_:Destination = param1.get(Destination);
         if(!_loc9_)
         {
            _loc9_ = new Destination();
            param1.add(_loc9_);
         }
         if(_loc9_.active)
         {
            _loc9_.onInterrupted.dispatch(param1);
            _loc9_.onInterrupted.removeAll();
            _loc9_.onFinalReached.removeAll();
         }
         _loc9_.active = true;
         _loc9_.useType = "path";
         _loc9_.lockControl = param4;
         if(param3 != null)
         {
            _loc9_.onFinalReached.addOnce(param3);
         }
         var _loc12_:Navigation = param1.get(Navigation);
         if(!_loc12_)
         {
            _loc12_ = new Navigation();
            param1.add(_loc12_);
         }
         _loc12_.index = NaN;
         _loc12_.path = param2;
         _loc12_.loop = param5;
         if(param6)
         {
            _loc12_.minTargetDelta = param6;
         }
         var _loc11_:Sleep = param1.get(Sleep);
         if(_loc11_ != null)
         {
            _loc11_.ignoreOffscreenSleep = true;
            _loc11_.sleeping = false;
         }
         return _loc9_;
      }
      
      public static function followEntity(param1:Entity, param2:Entity, param3:Point = null, param4:Boolean = false, param5:Boolean = true) : Destination
      {
         if(!param1.get(Motion))
         {
            param1.add(new Motion());
         }
         if(!param1.get(MotionControl))
         {
            param1.add(new MotionControl());
         }
         if(!param1.get(MotionTarget))
         {
            param1.add(new MotionTarget());
         }
         var _loc8_:Destination = param1.get(Destination);
         if(!_loc8_)
         {
            _loc8_ = new Destination();
            param1.add(_loc8_);
         }
         if(_loc8_.active)
         {
            _loc8_.onFinalReached.removeAll();
            _loc8_.onInterrupted.dispatch(param1);
            _loc8_.onInterrupted.removeAll();
         }
         _loc8_.active = true;
         _loc8_.useType = "target";
         _loc8_.lockControl = param5;
         var _loc7_:TargetEntity = param1.get(TargetEntity);
         if(!_loc7_)
         {
            _loc7_ = new TargetEntity();
            param1.add(_loc7_);
         }
         _loc7_.applyCameraOffset = param4;
         _loc7_.target = param2.get(Spatial);
         if(param3)
         {
            _loc7_.minTargetDelta = new Point(param3.x,param3.y);
         }
         var _loc6_:Sleep = param1.get(Sleep);
         if(_loc6_ != null)
         {
            _loc6_.ignoreOffscreenSleep = true;
            _loc6_.sleeping = false;
         }
         return _loc8_;
      }
      
      public static function followInputEntity(param1:Entity, param2:Entity, param3:Boolean = true) : void
      {
         var _loc4_:TargetEntity = param1.get(TargetEntity);
         if(!_loc4_)
         {
            _loc4_ = new TargetEntity();
            param1.add(_loc4_);
         }
         _loc4_.target = param2.get(Spatial);
         _loc4_.applyCameraOffset = param3;
         _loc4_.minTargetDelta = null;
      }
      
      public static function getPositionComponent(param1:Object) : Object
      {
         var _loc2_:Object = null;
         if(param1.motion != null)
         {
            _loc2_ = param1.motion;
         }
         else if(param1.spatial != null)
         {
            _loc2_ = param1.spatial;
         }
         return _loc2_;
      }
      
      public static function addColliders(param1:Entity, param2:Vector.<Class> = null, param3:Group = null) : void
      {
         var _loc6_:Class = null;
         var _loc4_:* = undefined;
         var _loc7_:int = 0;
         var _loc5_:MotionBounds = null;
         if(param2 == null)
         {
            param2 = new <Class>[CurrentHit,SceneCollider,PlatformCollider,BitmapCollider,WaterCollider,WallCollider];
         }
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            _loc6_ = param2[_loc7_];
            _loc4_ = param1.get(_loc6_);
            if(!_loc4_)
            {
               _loc4_ = new _loc6_();
               param1.add(_loc4_);
            }
            _loc7_++;
         }
         if(param3 == null)
         {
            param3 = param1.group;
         }
         if(param3 != null && param3 is Scene)
         {
            if(Scene(param3).sceneData)
            {
               _loc5_ = param1.get(MotionBounds);
               if(!_loc5_)
               {
                  _loc5_ = new MotionBounds();
                  param1.add(_loc5_);
               }
               _loc5_.box = Scene(param3).sceneData.bounds;
            }
         }
      }
      
      public static function boundsToEdge(param1:DisplayObject, param2:Number = 0) : Edge
      {
         var _loc4_:Rectangle = param1.getBounds(param1);
         var _loc3_:Edge = new Edge();
         _loc3_.unscaled.top = -(_loc4_.height * 0.5 + param2);
         _loc3_.unscaled.bottom = _loc4_.height * 0.5 + param2;
         _loc3_.unscaled.left = -(_loc4_.width * 0.5 + param2);
         _loc3_.unscaled.right = _loc4_.width * 0.5 + param2;
         return _loc3_;
      }
      
      public static function checkOverlap(param1:Object, param2:Object, param3:Boolean = false) : Boolean
      {
         var _loc9_:Display = null;
         var _loc6_:Graphics = null;
         var _loc4_:Object = getPositionComponent(param1);
         var _loc8_:Object = getPositionComponent(param2);
         var _loc12_:Number = 0;
         var _loc10_:Number = 0;
         var _loc5_:Number = 0;
         var _loc11_:Number = 0;
         var _loc7_:Boolean = false;
         if(param1.hasOwnProperty("edge") && param1.edge != null)
         {
            _loc12_ = Number(param1.edge.rectangle.right);
            _loc10_ = -param1.edge.rectangle.left;
            _loc5_ = -param1.edge.rectangle.top;
            _loc11_ = Number(param1.edge.rectangle.bottom);
         }
         if(param2.hasOwnProperty("edge") && param2.edge != null)
         {
            _loc12_ -= param2.edge.rectangle.left;
            _loc10_ += param2.edge.rectangle.right;
            _loc5_ -= param2.edge.rectangle.top;
            _loc11_ += param2.edge.rectangle.bottom;
         }
         if(_loc4_.x > _loc8_.x - _loc10_ && _loc4_.x < _loc8_.x + _loc12_ && _loc4_.y > _loc8_.y - _loc5_ && _loc4_.y < _loc8_.y + _loc11_)
         {
            _loc7_ = true;
         }
         if(param3)
         {
            _loc9_ = param1.entity.get(Display);
            _loc6_ = Sprite(_loc9_.container).graphics;
            _loc6_.clear();
            _loc6_.beginFill(65280,0.5);
            _loc6_.drawRect(_loc4_.x - _loc10_,_loc4_.y - _loc5_,_loc10_ + _loc12_,_loc5_ + _loc11_);
            _loc6_.beginFill(16711680,0.5);
            _loc6_.drawRect(_loc8_.x,_loc8_.y,_loc10_ + _loc12_,_loc5_ + _loc11_);
            _loc6_.endFill();
         }
         return _loc7_;
      }
      
      public static function impulseToTarget(param1:Motion, param2:Number, param3:Number) : void
      {
         var _loc10_:Number = Number(MotionUtils.GRAVITY);
         var _loc5_:Number = param2 - param1.x;
         var _loc6_:Number = param3 - param1.y;
         var _loc8_:Number = Math.abs(_loc5_);
         var _loc9_:Number = -_loc6_;
         var _loc12_:Number = 1;
         var _loc13_:Number = createImpulse(_loc8_,_loc9_) * _loc12_;
         var _loc4_:Number = _loc13_ * _loc13_;
         var _loc11_:Number = Math.sqrt(Math.abs(_loc4_ * _loc4_ - _loc10_ * (_loc10_ * _loc8_ * _loc8_ + 2 * _loc9_ * _loc4_)));
         var _loc7_:Number = Math.atan((_loc4_ + _loc11_) / (_loc10_ * _loc8_));
         param1.velocity.x = Math.cos(_loc7_) * _loc13_;
         param1.velocity.y = -Math.sin(_loc7_) * _loc13_;
         if(_loc5_ < 0)
         {
            param1.velocity.x *= -1;
         }
      }
      
      private static function createImpulse(param1:Number, param2:Number) : int
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = param2 / param1;
         var _loc4_:Number = Math.sqrt(param1 * param1 + param2 * param2) / 300;
         var _loc3_:Number = 950;
         if(_loc6_ < 0)
         {
            if(_loc6_ < -1)
            {
               _loc5_ = 0.65;
            }
            else
            {
               _loc5_ = 0.3 + (1 + _loc6_) * 0.3 + _loc4_ * 0.2;
            }
         }
         else
         {
            _loc5_ = 0.6 + Math.min(1,_loc6_) * 0.2 + _loc4_ * 0.2;
         }
         return _loc3_ * Math.min(1,_loc5_);
      }
   }
}

