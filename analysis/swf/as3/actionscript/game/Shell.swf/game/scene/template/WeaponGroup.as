package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.creators.motion.ProjectileCreator;
   import game.creators.motion.WeaponCreator;
   import game.managers.EntityPool;
   import game.systems.hit.HazardHitSystem;
   import game.systems.hit.ProjectileAgeSystem;
   import game.systems.hit.ProjectileHitSystem;
   import game.systems.hit.WeaponControlSystem;
   import game.systems.hit.WeaponInputMapSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.RotateToTargetSystem;
   import game.systems.motion.TargetEntitySystem;
   import game.util.EntityUtils;
   import org.osflash.signals.Signal;
   
   public class WeaponGroup extends Group
   {
      
      public static const GROUP_ID:String = "weaponGroup";
      
      public var allWeaponsLoaded:Signal;
      
      public var weaponLoaded:Signal;
      
      private var _loading:int;
      
      private var _weaponCreator:WeaponCreator;
      
      private var _projectileCreator:ProjectileCreator;
      
      private var _entityPool:EntityPool;
      
      private var _container:DisplayObjectContainer;
      
      private var _scene:Scene;
      
      public function WeaponGroup()
      {
         super();
         super.id = "weaponGroup";
      }
      
      public function setupScene(param1:Scene, param2:DisplayObjectContainer) : void
      {
         _scene = param1;
         _container = param2;
         _entityPool = new EntityPool();
         _projectileCreator = new ProjectileCreator(_entityPool,this);
         _weaponCreator = new WeaponCreator(_projectileCreator);
         this.weaponLoaded = new Signal();
         this.allWeaponsLoaded = new Signal();
         super.addSystem(new RotateToTargetSystem(),10);
         super.addSystem(new ProjectileAgeSystem(_projectileCreator),2);
         super.addSystem(new WeaponControlSystem(_projectileCreator,param2),2);
         super.addSystem(new WeaponInputMapSystem(),2);
         super.addSystem(new MotionTargetSystem(),10);
         super.addSystem(new TargetEntitySystem(),2);
         super.addSystem(new HazardHitSystem(),12);
         super.addSystem(new ProjectileHitSystem(_projectileCreator),12);
      }
      
      public function loadGun(param1:GunData, param2:DisplayObjectContainer = null) : Entity
      {
         var _loc3_:Entity = new Entity();
         _loc3_.add(new Spatial(param1.x,param1.y));
         super.addEntity(_loc3_);
         if(param2 == null)
         {
            param2 = _container;
         }
         _loading = _loading + 1;
         EntityUtils.loadAndSetToDisplay(param2,param1.asset,_loc3_,_scene,Command.create(gunLoaded,param1));
         return _loc3_;
      }
      
      public function makeGun(param1:Entity, param2:GunData) : void
      {
         _weaponCreator.makeGun(param1,param2,_scene.getGroupById("audioGroup") as AudioGroup);
      }
      
      private function gunLoaded(param1:MovieClip, param2:Entity, param3:GunData) : void
      {
         makeGun(param2,param3);
         this.weaponLoaded.dispatch(param2);
         _loading = _loading - 1;
         if(_loading == 0)
         {
            allLoaded();
         }
      }
      
      private function allLoaded() : void
      {
         this.allWeaponsLoaded.dispatch();
      }
   }
}

