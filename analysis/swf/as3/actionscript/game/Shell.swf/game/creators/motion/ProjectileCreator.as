package game.creators.motion
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.hit.Gun;
   import game.components.hit.Hazard;
   import game.components.hit.Projectile;
   import game.creators.scene.HitCreator;
   import game.data.scene.hit.HazardHitData;
   import game.managers.EntityPool;
   import game.scene.template.BulletView;
   import game.util.GeomUtils;
   
   public class ProjectileCreator
   {
      
      private var _pool:EntityPool;
      
      private var _group:Group;
      
      private var _hitCreator:HitCreator;
      
      public function ProjectileCreator(param1:EntityPool, param2:Group)
      {
         super();
         _pool = param1;
         _group = param2;
         _hitCreator = new HitCreator();
      }
      
      public function create(param1:Gun, param2:Spatial, param3:Number, param4:DisplayObjectContainer, param5:Motion = null, param6:Number = 0) : Entity
      {
         var _loc8_:Motion = null;
         var _loc13_:Sleep = null;
         var _loc17_:Spatial = null;
         var _loc10_:Display = null;
         var _loc7_:Projectile = null;
         var _loc16_:Id = null;
         var _loc18_:DisplayObjectContainer = null;
         var _loc19_:Entity = _pool.request("projectile");
         param3 *= 3.141592653589793 / 180;
         var _loc9_:Number = Math.cos(param3);
         var _loc15_:Number = Math.sin(param3);
         if(_loc19_ != null)
         {
            _loc10_ = _loc19_.get(Display);
            _loc8_ = _loc19_.get(Motion);
            _loc13_ = _loc19_.get(Sleep);
            _loc13_.sleeping = false;
            _loc19_.ignoreGroupPause = false;
            _loc17_ = _loc19_.get(Spatial);
            _loc7_ = _loc19_.get(Projectile);
            _loc16_ = _loc19_.get(Id);
            if(param1.projectileColor != _loc7_.color || param1.projectileSize != _loc7_.size || param1.type != _loc7_.type)
            {
               param4.removeChild(_loc10_.displayObject);
               _loc10_.displayObject = new BulletView(param1.projectileColor,param1.projectileSize) as DisplayObjectContainer;
               param4.addChild(_loc10_.displayObject);
            }
         }
         else
         {
            _loc18_ = new BulletView(param1.projectileColor,param1.projectileSize) as DisplayObjectContainer;
            param4.addChild(_loc18_);
            _loc7_ = new Projectile();
            _loc8_ = new Motion();
            _loc13_ = new Sleep();
            _loc13_.ignoreOffscreenSleep = true;
            _loc17_ = new Spatial();
            _loc10_ = new Display(_loc18_);
            _loc16_ = new Id();
            _loc19_ = new Entity().add(_loc7_).add(_loc17_).add(_loc10_).add(_loc13_).add(_loc16_).add(_loc8_);
            _group.addEntity(_loc19_);
         }
         if(param1.projectileSpinRateMin || param1.projectileSpinRateMax)
         {
            if(param1.projectileSpinRateMin == param1.projectileSpinRateMax)
            {
               _loc7_.spin = param1.projectileSpinRateMax;
            }
            else
            {
               _loc7_.spin = GeomUtils.randomInRange(param1.projectileSpinRateMin,param1.projectileSpinRateMax);
            }
         }
         else
         {
            _loc7_.spin = 0;
         }
         _loc16_.id = param1.type;
         _loc7_.lifespan = param1.projectileLifespan;
         _loc7_.type = param1.type;
         _loc7_.level = param1.level;
         _loc7_.color = param1.projectileColor;
         _loc7_.size = param1.projectileSize;
         _loc17_.x = _loc9_ * param1.offsetX - _loc15_ * (param1.offsetY + param6) + param2.x;
         _loc17_.y = _loc15_ * param1.offsetX + _loc9_ * (param1.offsetY + param6) + param2.y;
         _loc17_.scale = 1;
         _loc10_.displayObject.x = _loc8_.x = _loc8_.previousX = _loc17_.x;
         _loc10_.displayObject.y = _loc8_.y = _loc8_.previousY = _loc17_.y;
         _loc8_.rotation = 0;
         var _loc11_:Number = _loc9_ * param1.velocity;
         var _loc12_:Number = _loc15_ * param1.velocity;
         if(param5 != null)
         {
            if(param5.velocity.x * _loc11_ > 0)
            {
               _loc11_ += param5.velocity.x;
            }
            if(param5.velocity.y * _loc12_ > 0)
            {
               _loc12_ += param5.velocity.y;
            }
         }
         var _loc14_:Boolean = _loc19_.has(Hazard);
         if(!_loc14_ && param1.hazardHitData != null)
         {
            makeHazard(_loc19_,param1.hazardHitData);
         }
         else if(_loc14_ && param1.hazardHitData == null)
         {
            _loc19_.remove(Hazard);
         }
         _loc8_.velocity = new Point(_loc11_,_loc12_);
         return _loc19_;
      }
      
      private function makeHazard(param1:Entity, param2:HazardHitData) : void
      {
         var _loc3_:Hazard = new Hazard();
         _loc3_.velocity = param2.knockBackVelocity;
         _loc3_.coolDown = param2.knockBackCoolDown;
         _loc3_.interval = param2.knockBackInterval;
         _loc3_.velocityByHitAngle = param2.velocityByHitAngle;
         _loc3_.boundingBoxOverlapHitTest = true;
         param1.add(_loc3_);
      }
      
      public function releaseEntity(param1:Entity) : void
      {
         var _loc2_:Sleep = param1.get(Sleep);
         _loc2_.sleeping = true;
         param1.ignoreGroupPause = true;
         _pool.release(param1,"projectile");
      }
   }
}

