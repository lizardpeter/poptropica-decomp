package game.scenes.examples.projectiles
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.hit.Gun;
   import game.components.hit.ProjectileCollider;
   import game.data.scene.hit.HazardHitData;
   import game.scene.template.GunData;
   import game.scene.template.PlatformerGameScene;
   import game.scene.template.WeaponGroup;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PlatformUtils;
   
   public class Projectiles extends PlatformerGameScene
   {
      
      private var _weaponGroup:WeaponGroup;
      
      public function Projectiles()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/projectiles/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         setup();
         super.loaded();
      }
      
      private function setup() : void
      {
         _weaponGroup = new WeaponGroup();
         super.addChildGroup(_weaponGroup);
         _weaponGroup.setupScene(this,super.hitContainer);
         _weaponGroup.allWeaponsLoaded.addOnce(allWeaponsLoaded);
         _weaponGroup.weaponLoaded.add(weaponLoaded);
         createBasicEnemyGun(1900,550);
         createEnemyGun(500,500);
         createPlayerGun();
      }
      
      private function createBasicEnemyGun(x:Number, y:Number) : void
      {
         var hazardHitData:HazardHitData = new HazardHitData();
         hazardHitData.knockBackCoolDown = 0;
         hazardHitData.knockBackVelocity = new Point(400,400);
         hazardHitData.velocityByHitAngle = false;
         var gun:Gun = new Gun();
         gun.projectileColor = 65280;
         gun.projectileLifespan = 1.5;
         gun.velocity = 250;
         gun.offsetX = 77;
         gun.minimumShotInterval = 1;
         gun.hazardHitData = hazardHitData;
         gun.type = "enemy";
         var gunData:GunData = new GunData();
         gunData.gunComponent = gun;
         gunData.x = x;
         gunData.y = y;
         gunData.autoFire = true;
         gunData.asset = super.groupPrefix + "gun.swf";
         var entity:Entity = _weaponGroup.loadGun(gunData);
         Spatial(entity.get(Spatial)).rotation = 140;
      }
      
      private function createEnemyGun(x:Number, y:Number) : void
      {
         var hazardHitData:HazardHitData = new HazardHitData();
         hazardHitData.knockBackCoolDown = 0;
         hazardHitData.knockBackVelocity = new Point(0,400);
         hazardHitData.velocityByHitAngle = false;
         var gun:Gun = new Gun();
         gun.projectileColor = 16711680;
         gun.projectileLifespan = 1.5;
         gun.velocity = 250;
         gun.offsetX = 77;
         gun.minimumShotInterval = 0.1;
         gun.hazardHitData = hazardHitData;
         gun.type = "enemy";
         var gunData:GunData = new GunData();
         gunData.gunComponent = gun;
         gunData.target = super.player.get(Spatial);
         gunData.targetInLocal = false;
         gunData.x = x;
         gunData.y = y;
         gunData.asset = super.groupPrefix + "gun.swf";
         gunData.interactions = ["down","up"];
         _weaponGroup.loadGun(gunData);
      }
      
      private function createPlayerGun() : void
      {
         var gun:Gun = new Gun();
         gun.projectileColor = 102;
         gun.projectileLifespan = 0.75;
         gun.velocity = 800;
         gun.offsetX = 40;
         gun.minimumShotInterval = 0.1;
         var gunData:GunData = new GunData();
         gunData.gunComponent = gun;
         gunData.target = super.shellApi.inputEntity.get(Spatial);
         gunData.targetInLocal = true;
         gunData.x = 500;
         gunData.y = 500;
         gunData.asset = super.groupPrefix + "playerGun.swf";
         gunData.fireKey = 32;
         gunData.interactions = ["keyDown","keyUp"];
         gunData.allowSleep = false;
         if(PlatformUtils.isMobileOS)
         {
            gunData.lockWhenInputInactive = true;
         }
         var gunEntity:Entity = _weaponGroup.loadGun(gunData);
         EntityUtils.addParentChild(gunEntity,super.player);
         EntityUtils.followTarget(gunEntity,super.player);
      }
      
      private function weaponLoaded(entity:Entity) : void
      {
         var display:Display = null;
         var gun:Gun = entity.get(Gun);
         if(gun.type == "enemy")
         {
            entity.add(new ProjectileCollider());
            display = entity.get(Display);
            entity.add(MotionUtils.boundsToEdge(display.displayObject,-20));
         }
      }
      
      private function allWeaponsLoaded() : void
      {
         trace("all weapons loaded.");
      }
   }
}

