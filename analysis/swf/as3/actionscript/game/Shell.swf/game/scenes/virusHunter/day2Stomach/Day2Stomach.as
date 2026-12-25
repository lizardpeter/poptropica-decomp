package game.scenes.virusHunter.day2Stomach
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.systems.CameraSystem;
   import engine.systems.CameraZoomSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.day2Stomach.systems.Day2StomachTargetSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.KillCount;
   import game.scenes.virusHunter.shared.components.SceneWeaponTarget;
   import game.scenes.virusHunter.shared.components.Tentacle;
   import game.scenes.virusHunter.shared.systems.TentacleSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class Day2Stomach extends ShipScene
   {
      
      private var _shipGroup:ShipGroup;
      
      private var _events:VirusHunterEvents;
      
      public var numChunks:uint = 3;
      
      public function Day2Stomach()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/day2Stomach/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function allShipsLoaded() : void
      {
         super.allShipsLoaded();
         var killCount:KillCount = new KillCount();
         killCount.count["virus"] = 0;
         killCount.count["redBloodCell"] = 0;
         this.shellApi.player.add(killCount);
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = this.events as VirusHunterEvents;
         this.addSystem(new ThresholdSystem());
         setupScene();
         setupFat();
         setupTreats();
         setupTentacles();
      }
      
      private function setupScene() : void
      {
         _shipGroup = this.getGroupById("shipGroup") as ShipGroup;
         _shipGroup.createSceneWeaponTargets(this._hitContainer);
         _shipGroup.createOffscreenSpawn("redBloodCell",6,0.5,40,140,5);
         this.addSystem(new Day2StomachTargetSystem(_shipGroup.enemyCreator,this._events),14);
         var camera:CameraSystem = this.getSystem(CameraSystem) as CameraSystem;
         camera.scale = 0.65;
         var zoom:CameraZoomSystem = this.getSystem(CameraZoomSystem) as CameraZoomSystem;
         zoom.scaleTarget = 0.65;
      }
      
      private function setupFat() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var fat:Entity = null;
         var display:Display = null;
         var timeline:Timeline = null;
         var j:uint = 0;
         this.addSystem(new BitmapSequenceSystem(),6);
         for(i = 1; i <= 8; )
         {
            clip = this._hitContainer["fat" + i + "Art"];
            fat = BitmapTimelineCreator.createBitmapTimeline(clip);
            display = fat.get(Display);
            display.displayObject.mouseChildren = false;
            display.displayObject.mouseEnabled = false;
            this.addEntity(fat);
            fat.add(new Id("fat" + i + "Art"));
            timeline = fat.get(Timeline);
            if(this.shellApi.checkEvent("stomach_fat_cleared_" + i))
            {
               this.removeEntity(this.getEntityById("fat" + i));
               this.removeEntity(this.getEntityById("fat" + i + "Target"));
               timeline.gotoAndStop("end");
            }
            else
            {
               timeline.labelReached.add(handleReachedFatLabel);
            }
            i++;
         }
         if(this.shellApi.checkEvent("stomach_fat_cleared_" + 3))
         {
            for(j = 1; j <= 4; )
            {
               this._hitContainer.removeChild(this._hitContainer["chunk" + j]);
               j++;
            }
         }
         if(this.shellApi.checkEvent("stomach_fat_cleared_" + 4) && this.shellApi.checkEvent("stomach_fat_cleared_" + 5))
         {
            clip = this._hitContainer["bone"];
            clip.x = 2000;
            clip.y = 2000;
            clip.rotation = -60;
         }
      }
      
      private function handleReachedFatLabel(label:String) : void
      {
         if(label == "start")
         {
            super.shellApi.triggerEvent("fatOpen");
         }
         else if(label == "break")
         {
            super.shellApi.triggerEvent("fatTear");
         }
      }
      
      private function setupTreats() : void
      {
         var i:uint = 0;
         var sprite:Sprite = null;
         var j:uint = 0;
         for(i = 1; i <= 6; )
         {
            sprite = this.convertToBitmapSprite(this._hitContainer["treat" + i + "Art"]).sprite;
            DisplayUtils.moveToTop(sprite);
            if(this.shellApi.checkEvent("dog_treat_cleared_" + i))
            {
               this._hitContainer.removeChild(sprite);
               this.removeEntity(this.getEntityById("treat" + i));
               this.removeEntity(this.getEntityById("treat" + i + "Target"));
            }
            i++;
         }
         for(j = 1; j <= this.numChunks; )
         {
            this.loadFile("chunk.swf",onFileLoaded,j);
            j++;
         }
      }
      
      private function onFileLoaded(clip:MovieClip, i:uint) : void
      {
         var chunk:Entity = EntityUtils.createMovingEntity(this,clip,this._hitContainer);
         chunk.add(new Id("chunk" + i));
         chunk.add(new Sleep(false,true));
         TimelineUtils.convertClip(clip,this,chunk);
         Timeline(chunk.get(Timeline)).gotoAndStop(i - 1);
         chunk.get(Spatial).scale = 0.6;
         chunk.get(Display).alpha = 0;
         var motion:Motion = chunk.get(Motion);
         motion.acceleration.y = 600;
         motion.pause = true;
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
         for(i = 8; i <= 10; )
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
               switch(int(i) - 8)
               {
                  case 0:
                     spatial = new Spatial(2260,310);
                     spatial.rotation = 90;
                     break;
                  case 1:
                     spatial = new Spatial(3800,1650);
                     spatial.rotation = 180;
                     break;
                  case 2:
                     spatial = new Spatial(2250,2000);
                     spatial.rotation = -90;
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
               tent = new Tentacle();
               tent.target = this.shellApi.player.get(Spatial);
               tent.minSpeed = 1;
               tent.minMagnitude = 0.02;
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
               hazard.coolDown = 0.75;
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

