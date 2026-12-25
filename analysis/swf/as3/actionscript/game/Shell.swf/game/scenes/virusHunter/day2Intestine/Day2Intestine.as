package game.scenes.virusHunter.day2Intestine
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.day2Intestine.components.NerveMove;
   import game.scenes.virusHunter.day2Intestine.systems.Day2IntestineTargetSystem;
   import game.scenes.virusHunter.day2Intestine.systems.NerveMoveSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.SceneWeaponTarget;
   import game.scenes.virusHunter.shared.components.Tentacle;
   import game.scenes.virusHunter.shared.systems.TentacleSystem;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   
   public class Day2Intestine extends ShipScene
   {
      
      private var _shipGroup:ShipGroup;
      
      private var _events:VirusHunterEvents;
      
      public function Day2Intestine()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/day2Intestine/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = this.events as VirusHunterEvents;
         setupScene();
         setupMuscles();
         setupNerves();
         setupTentacles();
      }
      
      private function setupScene() : void
      {
         _shipGroup = this.getGroupById("shipGroup") as ShipGroup;
         _shipGroup.createSceneWeaponTargets(this._hitContainer);
         _shipGroup.createOffscreenSpawn("redBloodCell",6,0.5,40,140,5);
         this.addSystem(new Day2IntestineTargetSystem(_shipGroup.enemyCreator,this._events),14);
      }
      
      private function setupMuscles() : void
      {
         var i:uint = 0;
         var j:uint = 0;
         var clip:MovieClip = null;
         var sprite:Sprite = null;
         var letter:Array = ["A","B"];
         for(i = 1; i <= 6; )
         {
            for(j = 0; j <= 1; )
            {
               clip = this._hitContainer["muscle" + i + letter[j]];
               sprite = this.convertToBitmapSprite(clip).sprite;
               DisplayUtils.moveToTop(sprite);
               j++;
            }
            i++;
         }
      }
      
      private function setupNerves() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var sprite:Sprite = null;
         var entity:Entity = null;
         this.addSystem(new NerveMoveSystem());
         for(i = 1; i <= 7; )
         {
            clip = this._hitContainer["nerve" + i];
            sprite = this.convertToBitmapSprite(clip).sprite;
            DisplayUtils.moveToTop(sprite);
            entity = EntityUtils.createSpatialEntity(this,sprite);
            entity.add(new Sleep());
            entity.add(new Id("nerve" + i));
            entity.add(new Audio());
            entity.add(new NerveMove());
            i++;
         }
      }
      
      private function setupTentacles() : void
      {
         var i:uint = 0;
         var tentacle:Entity = null;
         var sprite:Sprite = null;
         var spatial:Spatial = null;
         var audio:Audio = null;
         var tent:Tentacle = null;
         var target:DamageTarget = null;
         var hazard:Hazard = null;
         var hasTentacles:Boolean = false;
         for(i = 3; i <= 7; )
         {
            if(!this.shellApi.checkEvent("worm_cleared_" + i))
            {
               if(!hasTentacles)
               {
                  hasTentacles = true;
               }
               tentacle = new Entity();
               this.addEntity(tentacle);
               sprite = new Sprite();
               sprite.mouseChildren = false;
               sprite.mouseEnabled = false;
               tentacle.add(new Display(sprite,this._hitContainer));
               switch(int(i) - 3)
               {
                  case 0:
                     spatial = new Spatial(710,1360);
                     spatial.rotation = 90;
                     break;
                  case 1:
                     spatial = new Spatial(490,550);
                     spatial.rotation = 0;
                     break;
                  case 2:
                     spatial = new Spatial(1800,50);
                     spatial.rotation = 90;
                     break;
                  case 3:
                     spatial = new Spatial(1430,925);
                     spatial.rotation = 0;
                     break;
                  case 4:
                     spatial = new Spatial(2600,1900);
                     spatial.rotation = 90;
               }
               tentacle.add(spatial);
               tentacle.add(new Id("tentacle" + i + "Target"));
               tentacle.add(new Sleep(false,true));
               tentacle.add(new MovieClipHit("enemyHit","ship"));
               tentacle.add(new SceneWeaponTarget());
               audio = new Audio();
               tentacle.add(audio);
               audio.play("effects/tendrils_idle_01_L.mp3",true,["effects","position"]);
               tentacle.add(new AudioRange(3000));
               tent = new Tentacle(12);
               tent.target = this.shellApi.player.get(Spatial);
               tent.minDistance = 200;
               tent.maxDistance = 800;
               tent.minMagnitude = 0.05;
               tent.maxMagnitude = 0.2;
               tent.minSpeed = 1;
               tentacle.add(tent);
               target = new DamageTarget();
               target.maxDamage = 10;
               target.damageFactor = new Dictionary();
               target.damageFactor["basicGun"] = 1;
               target.damageFactor["scalpel"] = 1;
               target.hitParticleColor1 = 3158805;
               target.hitParticleColor2 = 10924104;
               tentacle.add(target);
               hazard = new Hazard();
               hazard.damage = 0.2;
               hazard.coolDown = 1;
               tentacle.add(hazard);
            }
            i++;
         }
         if(hasTentacles)
         {
            this.addSystem(new TentacleSystem(),114);
         }
      }
   }
}

