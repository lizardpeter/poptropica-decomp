package game.scenes.virusHunter.day2Lungs
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.systems.CameraSystem;
   import engine.systems.CameraZoomSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.day2Lungs.components.HoleTentacle;
   import game.scenes.virusHunter.day2Lungs.data.HoleData;
   import game.scenes.virusHunter.day2Lungs.systems.HoleTentacleSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.Tentacle;
   import game.scenes.virusHunter.shared.systems.TentacleSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   
   public class Day2Lungs extends ShipScene
   {
      
      private var _events:VirusHunterEvents;
      
      private var _shipGroup:ShipGroup;
      
      public function Day2Lungs()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/day2Lungs/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this._events = this.events as VirusHunterEvents;
         setupScene();
         setupAlveoli();
         setupTentacles();
      }
      
      private function setupScene() : void
      {
         _shipGroup = this.getGroupById("shipGroup") as ShipGroup;
         _shipGroup.createOffscreenSpawn("redBloodCell",6,0.5,40,140,5);
         var camera:CameraSystem = this.getSystem(CameraSystem) as CameraSystem;
         camera.scale = 0.4;
         var zoom:CameraZoomSystem = this.getSystem(CameraZoomSystem) as CameraZoomSystem;
         zoom.scaleTarget = 0.4;
         zoom.scaleRate = 1;
      }
      
      private function setupAlveoli() : void
      {
         var i:uint = 0;
         var alveolus:Entity = null;
         this.addSystem(new BitmapSequenceSystem());
         for(i = 1; i <= 34; )
         {
            alveolus = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["alveoli" + i]);
            alveolus.get(Timeline).gotoAndPlay(0);
            this.addEntity(alveolus);
            i++;
         }
      }
      
      private function setupTentacles() : void
      {
         var i:uint = 0;
         var tentacle:Entity = null;
         var data:HoleData = null;
         var sprite:Sprite = null;
         var clipHit:MovieClipHit = null;
         var audio:Audio = null;
         var spatial:Spatial = null;
         var target:DamageTarget = null;
         var tent:Tentacle = null;
         var hazard:Hazard = null;
         if(this.shellApi.checkEvent("lung_worms_defeated"))
         {
            this.shellApi.triggerEvent("boss_battle_ended");
            return;
         }
         this.shellApi.triggerEvent("boss_battle_started");
         var numTentacles:uint = 7;
         this.addSystem(new TentacleSystem(),114);
         this.addSystem(new HoleTentacleSystem(_shipGroup.enemyCreator,this._events,this.shellApi.player,numTentacles),114);
         for(i = 1; i <= numTentacles; )
         {
            tentacle = new Entity();
            this.addEntity(tentacle);
            data = new HoleData(i);
            tentacle.add(new HoleTentacle(data));
            sprite = new Sprite();
            sprite.mouseChildren = false;
            sprite.mouseEnabled = false;
            tentacle.add(new Display(sprite,this._hitContainer["tentacles"]["container"]));
            tentacle.add(new Id("tentacle" + i + "Target"));
            tentacle.add(new Sleep(false,true));
            clipHit = new MovieClipHit("enemyHit","ship");
            clipHit.shapeHit = true;
            clipHit.pointHit = true;
            tentacle.add(clipHit);
            tentacle.add(new Tween());
            audio = new Audio();
            tentacle.add(audio);
            audio.play("effects/tendrils_idle_01_L.mp3",true,["effects","position"]);
            tentacle.add(new AudioRange(3000));
            spatial = new Spatial();
            tentacle.add(spatial);
            switch(int(i) - 1)
            {
               case 0:
                  data.x = 1570;
                  data.y = 230;
                  data.rotation = 85;
                  break;
               case 1:
                  data.x = 3060;
                  data.y = 190;
                  data.rotation = 90;
                  break;
               case 2:
                  data.x = 4270;
                  data.y = 570;
                  data.rotation = 155;
                  break;
               case 3:
                  data.x = 4270;
                  data.y = 1560;
                  data.rotation = -170;
                  break;
               case 4:
                  data.x = 3580;
                  data.y = 2435;
                  data.rotation = -115;
                  break;
               case 5:
                  data.x = 2475;
                  data.y = 2360;
                  data.rotation = -90;
                  break;
               case 6:
                  data.x = 1335;
                  data.y = 2265;
                  data.rotation = -80;
            }
            spatial.x = data.x;
            spatial.y = data.y;
            spatial.rotation = data.rotation;
            target = new DamageTarget();
            target.damageFactor = new Dictionary();
            target.damageFactor["basicGun"] = 1;
            target.damageFactor["scalpel"] = 1;
            target.hitParticleColor1 = 3158805;
            target.hitParticleColor2 = 10924104;
            target.maxDamage = 10;
            tentacle.add(target);
            switch(int(i) - 4)
            {
               case 0:
               case 1:
                  data.numSegments = 30;
                  data.minDistance = 600;
                  data.maxDistance = 1000;
                  data.minSpeed = 2;
                  data.maxSpeed = 5;
                  data.minMagnitude = 0.05;
                  data.maxMagnitude = 0.1;
                  break;
               default:
                  data.numSegments = 40;
                  data.minDistance = 600;
                  data.maxDistance = 1000;
                  data.minSpeed = 2;
                  data.maxSpeed = 5;
                  data.minMagnitude = 0.05;
                  data.maxMagnitude = 0.1;
            }
            tent = new Tentacle(data.numSegments);
            tent.target = this.shellApi.player.get(Spatial);
            tent.minDistance = data.minDistance;
            tent.maxDistance = data.maxDistance;
            tent.minSpeed = data.minSpeed;
            tent.maxSpeed = data.maxSpeed;
            tent.minMagnitude = data.minMagnitude;
            tent.maxMagnitude = data.maxMagnitude;
            tentacle.add(tent);
            hazard = new Hazard();
            hazard.damage = 0.05;
            hazard.coolDown = 2;
            tentacle.add(hazard);
            i++;
         }
      }
   }
}

