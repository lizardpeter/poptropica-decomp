package game.systems.hit
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import game.components.Emitter;
   import game.components.entity.Sleep;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.WaterCollider;
   import game.components.hit.Water;
   import game.components.motion.Edge;
   import game.creators.entity.EmitterCreator;
   import game.data.motion.time.FixedTimestep;
   import game.data.scene.hit.HitAudioData;
   import game.nodes.entity.collider.BitmapCollisionNode;
   import game.nodes.entity.collider.WaterCollisionNode;
   import game.nodes.hit.BitmapHitAreaNode;
   import game.nodes.hit.WaterBitmapHitNode;
   import game.nodes.hit.WaterHitNode;
   import game.particles.emitter.WaterSplash;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   
   public class WaterHitSystem extends GameSystem
   {
      
      private var _hits:NodeList;
      
      private var _bitmapHits:NodeList;
      
      private var _nodes:NodeList;
      
      private var _hitAreaNode:BitmapHitAreaNode;
      
      private var _hitAreaNodes:NodeList;
      
      public var playerWeight:Number = 0.2;
      
      private const SURFACE_PERCENT:Number = 1;
      
      private const WATER_SURFACE_OFFSET:Number = 0;
      
      private const DENSITY_OFFSET:Number = 0.3;
      
      public function WaterHitSystem()
      {
         super(WaterCollisionNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 15;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _hits = param1.getNodeList(WaterHitNode);
         _bitmapHits = param1.getNodeList(WaterBitmapHitNode);
         _hitAreaNodes = param1.getNodeList(BitmapHitAreaNode);
         _hitAreaNode = _hitAreaNodes.head;
         super.addToEngine(param1);
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         _hitAreaNode = null;
         _hitAreaNodes = null;
         _hits = null;
         _bitmapHits = null;
         param1.releaseNodeList(WaterCollisionNode);
         param1.releaseNodeList(WaterHitNode);
         param1.releaseNodeList(WaterBitmapHitNode);
         param1.releaseNodeList(BitmapCollisionNode);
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
      
      private function updateNode(param1:WaterCollisionNode, param2:Number) : void
      {
         var _loc6_:WaterHitNode = null;
         var _loc4_:WaterBitmapHitNode = null;
         var _loc3_:DisplayObjectContainer = null;
         var _loc5_:WaterCollider = param1.collider;
         var _loc7_:BitmapCollider = param1.bitmapCollider;
         if(_loc7_)
         {
            if(_loc7_.centerColor == 0)
            {
               _loc4_ = _bitmapHits.head;
               while(_loc4_)
               {
                  if(_loc4_.hit.sceneWide)
                  {
                     _loc5_.entered = true;
                     hitWater(param1.motion.x,param1.motion.y,-100,param1,_loc4_.entity,_loc4_.hit,_loc4_.hitAudioData);
                     return;
                  }
                  _loc4_ = _loc4_.next;
               }
            }
            else
            {
               _loc4_ = _bitmapHits.head;
               while(_loc4_)
               {
                  if(_loc7_.centerColor == _loc4_.bitmapHit.color)
                  {
                     hitWater(param1.motion.x,param1.motion.y,getSurface(_loc7_),param1,_loc4_.entity,_loc4_.hit,_loc4_.hitAudioData);
                     return;
                  }
                  _loc4_ = _loc4_.next;
               }
            }
         }
         _loc6_ = _hits.head;
         while(_loc6_)
         {
            if(EntityUtils.sleeping(_loc6_.entity))
            {
               return;
            }
            if(_loc6_.hit.sceneWide)
            {
               _loc5_.entered = true;
               hitWater(param1.motion.x,param1.motion.y,-100,param1,_loc6_.entity,_loc6_.hit,_loc6_.hitAudioData);
               return;
            }
            _loc3_ = _loc6_.display.displayObject;
            if(_loc3_.hitTestObject(param1.display.displayObject))
            {
               hitWater(param1.motion.x,param1.motion.y,int(_loc3_.y),param1,_loc6_.entity,_loc6_.hit,_loc6_.hitAudioData);
               return;
            }
            _loc6_ = _loc6_.next;
         }
         if(param1.collider.hitTimer > 0)
         {
            param1.collider.hitTimer--;
         }
         else
         {
            _loc5_.entered = false;
            _loc5_.isHit = false;
            _loc5_.surface = false;
         }
      }
      
      private function hitWater(param1:Number, param2:Number, param3:int, param4:WaterCollisionNode, param5:Entity, param6:Water, param7:HitAudioData) : void
      {
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc10_:uint = 0;
         param4.collider.hitTimer = 1;
         param4.collider.float = param4.collider.density < param6.density;
         param4.collider.densityHit = param6.density;
         var _loc8_:WaterCollider = param4.collider;
         var _loc13_:Edge = param4.edge;
         var _loc9_:Motion = param4.motion;
         _loc8_.depth = param2 + _loc13_.rectangle.bottom - (param3 + _loc8_.surfaceOffset);
         if(_loc8_.depth > 0)
         {
            _loc8_.isHit = true;
            _loc11_ = Math.min(_loc8_.depth,-_loc13_.rectangle.top + _loc13_.rectangle.bottom);
            _loc8_.percentSubmerged = _loc11_ / _loc13_.rectangle.height;
            _loc8_.surface = _loc8_.percentSubmerged < 1;
            if(checkOnPlatform(param4.platformCollider,_loc8_))
            {
               return;
            }
            _loc12_ = _loc8_.density;
            if(_loc8_.floatAtSurface)
            {
               if(_loc8_.densityHit != 1)
               {
                  if(_loc8_.surface)
                  {
                     _loc12_ = Math.max(0.1,_loc8_.densityHit - (1 - _loc8_.density));
                  }
               }
            }
            if(!_loc8_.entered)
            {
               _loc9_.velocity.y *= _loc8_.surfaceResistance;
            }
            if(param4.platformHit != null)
            {
               if(param4.entityIdList.hasEntities)
               {
                  if(!param4.collider.ignoreSplash)
                  {
                     if(PerformanceUtils.qualityLevel > 50)
                     {
                        if(_loc8_.percentSubmerged < 0.45)
                        {
                           createSplash(param4,param1 + (Math.random() * -param4.display.displayObject.width + param4.display.displayObject.width * 0.5),param3,param6.splashColor1,param6.splashColor2,param7);
                        }
                     }
                  }
                  _loc10_ = 0;
                  while(_loc10_ < param4.entityIdList.entities.length)
                  {
                     _loc12_ += playerWeight;
                     _loc10_++;
                  }
               }
            }
            _loc9_.acceleration.y = getBuoyancy(_loc13_,param6.density,_loc12_,_loc11_) * _loc8_.dampener;
            _loc9_.velocity.y *= param6.viscosity;
            _loc9_.velocity.x *= param6.viscosity;
         }
         if(!_loc8_.entered)
         {
            _loc8_.entered = true;
            if(param4.currentHit)
            {
               param4.currentHit.hit = param5;
            }
            if(!param4.collider.ignoreSplash)
            {
               createSplash(param4,param1,param3,param6.splashColor1,param6.splashColor2,param7);
            }
         }
      }
      
      private function getSurface(param1:BitmapCollider) : int
      {
         var _loc3_:int = param1.centerHitY;
         var _loc2_:BitmapData = _hitAreaNode.bitmapHitArea.bitmapData;
         var _loc4_:Spatial = _hitAreaNode.spatial;
         while(_loc2_.getPixel(param1.centerHitX * _loc4_.scale + _loc4_.x,_loc3_ * _loc4_.scale + _loc4_.y) == param1.centerColor)
         {
            _loc3_--;
         }
         return _loc3_;
      }
      
      private function checkOnPlatform(param1:PlatformCollider, param2:WaterCollider) : Boolean
      {
         if(param1 != null && param1.isHit)
         {
            if(param2.surface)
            {
               return true;
            }
            if(!param2.float)
            {
               return true;
            }
         }
         return false;
      }
      
      private function getBuoyancy(param1:Edge, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc8_:Number = param1.rectangle.width * param4 / 1000;
         var _loc5_:Number = param1.rectangle.width * param1.rectangle.height / 1000;
         var _loc7_:Number = _loc8_ * param2 * MotionUtils.GRAVITY;
         var _loc6_:Number = _loc5_ * param3 * MotionUtils.GRAVITY;
         return _loc6_ - _loc7_;
      }
      
      private function createSplash(param1:WaterCollisionNode, param2:Number, param3:Number, param4:uint, param5:uint, param6:HitAudioData) : void
      {
         var _loc7_:DisplayObjectContainer = param1.display.container;
         var _loc9_:Motion = param1.motion;
         var _loc11_:Number = 1;
         if(_loc9_.maxVelocity != null)
         {
            _loc11_ = Math.abs(_loc9_.velocity.y / _loc9_.maxVelocity.y);
            _loc11_ = _loc11_ + 0.5;
            _loc11_ = Math.min(_loc11_,1);
         }
         var _loc8_:WaterSplash = new WaterSplash();
         _loc8_.init(_loc11_,param4,param5);
         var _loc10_:Entity = EmitterCreator.create(super.group,_loc7_,_loc8_);
         _loc10_.get(Spatial).x = param2;
         _loc10_.get(Spatial).y = param3;
         _loc10_.add(new Sleep());
         Emitter(_loc10_.get(Emitter)).remove = true;
         Emitter(_loc10_.get(Emitter)).removeOnSleep = true;
         EntityUtils.playAudioAction(param1.hitAudio,param6);
      }
   }
}

