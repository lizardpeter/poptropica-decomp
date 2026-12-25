package game.scenes.virusHunter.intestine
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.hit.Zone;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.intestine.components.AcidDrip;
   import game.scenes.virusHunter.intestine.components.IntestineState;
   import game.scenes.virusHunter.intestine.particles.AcidSplash;
   import game.scenes.virusHunter.intestine.systems.AcidDripSystem;
   import game.scenes.virusHunter.intestine.systems.IntestineStateSystem;
   import game.scenes.virusHunter.intestine.systems.IntestineTargetSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.scenes.virusHunter.shared.components.KillCount;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class Intestine extends ShipScene
   {
      
      private var _state:IntestineState;
      
      private var _stateEntity:Entity;
      
      private var _shipGroup:ShipGroup;
      
      private var _events:VirusHunterEvents;
      
      public var virusSpawn:EnemySpawn;
      
      public var numChunks:uint = 10;
      
      public var currentChunk:uint = 1;
      
      public function Intestine()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/intestine/";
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
         this.addSystem(new BitmapSequenceSystem());
         setupScene();
         setupVirusZones();
         setupAcid();
         setupFoodChunks();
         setupBlockages();
         setupCramp();
      }
      
      private function setupScene() : void
      {
         _state = new IntestineState();
         _stateEntity = new Entity();
         _stateEntity.add(_state);
         this.addEntity(_stateEntity);
         _shipGroup = this.getGroupById("shipGroup") as ShipGroup;
         _shipGroup.createSceneWeaponTargets(this._hitContainer);
         this.addSystem(new IntestineStateSystem(this),114);
         this.addSystem(new IntestineTargetSystem(this,this._events),14);
      }
      
      private function setupVirusZones() : void
      {
         var i:uint = 0;
         var virusZone:Entity = null;
         var zone:Zone = null;
         this.virusSpawn = _shipGroup.createOffscreenSpawn("virus",0);
         for(i = 1; i <= 3; )
         {
            virusZone = this.getEntityById("virus" + i + "Zone");
            zone = virusZone.get(Zone);
            zone.pointHit = true;
            zone.entered.addOnce(handleZoneEntered);
            i++;
         }
      }
      
      private function handleZoneEntered(zone:String, ship:String) : void
      {
         switch(zone)
         {
            case "virus1Zone":
               _state.state = "spawn_virus_1";
               this.virusSpawn.max = 2;
               break;
            case "virus2Zone":
               _state.state = "spawn_virus_2";
               this.virusSpawn.max = 4;
               break;
            case "virus3Zone":
               _state.state = "spawn_virus_3";
               this.virusSpawn.max = 6;
         }
      }
      
      private function setupAcid() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var sack:Entity = null;
         var sprite:Sprite = null;
         var acid:Entity = null;
         var splash:AcidSplash = null;
         var emitter:Entity = null;
         var target:Hazard = null;
         this.addSystem(new AcidDripSystem(this),114);
         var endYs:Array = [500,575,1050,1400,1450,1850,1875,2300,2300,2075,2200,2725,2725,2725];
         for(i = 1; i <= 14; )
         {
            clip = this._hitContainer["sack" + i];
            sack = BitmapTimelineCreator.createBitmapTimeline(clip);
            sack.add(new Id("sack" + i));
            sack.add(new Sleep());
            sack.add(new Audio());
            sack.add(new AudioRange(600,0.01,1));
            clip = this._hitContainer["acid" + i];
            sprite = this.convertToBitmapSprite(clip).sprite;
            acid = EntityUtils.createSpatialEntity(this,sprite);
            acid.get(Display).visible = false;
            acid.add(new Id("acid" + i));
            acid.add(new Audio());
            acid.add(new AudioRange(600,0.01,1));
            splash = new AcidSplash();
            splash.init(acid.get(Spatial).x,endYs[i - 1]);
            emitter = EmitterCreator.create(this,this._hitContainer,splash,0,0,null,"acidSplash" + i,null,false);
            sack.add(new AcidDrip(acid,emitter,endYs[i - 1]));
            target = new Hazard();
            target.damage = 0.1;
            target.coolDown = 0.75;
            acid.add(target);
            acid.add(new MovieClipHit("enemyHit","ship"));
            this.addEntity(sack);
            i++;
         }
      }
      
      private function setupFoodChunks() : void
      {
         var i:uint = 0;
         for(i = 1; i <= this.numChunks * 2; )
         {
            this.loadFile("chunk.swf",onFileLoaded,i);
            i++;
         }
      }
      
      private function onFileLoaded(clip:MovieClip, i:uint) : void
      {
         this._hitContainer.addChild(clip);
         var chunk:Entity = BitmapTimelineCreator.createBitmapTimeline(clip);
         chunk.add(new Id("chunk" + i));
         chunk.add(new Sleep(false,true));
         chunk.add(new Tween());
         chunk.get(Display).alpha = 0;
         var motion:Motion = new Motion();
         motion.acceleration.y = 600;
         motion.pause = true;
         chunk.add(motion);
         this.addEntity(chunk);
      }
      
      private function setupBlockages() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var target:DamageTarget = null;
         for(i = 1; i <= 8; )
         {
            clip = this._hitContainer["blockage" + i + "Clip"];
            if(this.shellApi.checkEvent("blockage_cleared_" + i))
            {
               clip.visible = false;
               this.removeEntity(this.getEntityById("blockage" + i));
               this.removeEntity(this.getEntityById("blockage" + i + "Target"));
            }
            else
            {
               target = this.getEntityById("blockage" + i + "Target").get(DamageTarget);
               target.hitParticleColor1 = 11571039;
               target.hitParticleColor2 = 5620331;
               clip.gotoAndStop(1);
            }
            i++;
         }
      }
      
      private function setupCramp() : void
      {
         var i:uint = 0;
         if(this.shellApi.checkEvent("cramp_cured"))
         {
            this._hitContainer["coinClip"].visible = false;
            this.removeEntity(this.getEntityById("coin"));
            this.removeEntity(this.getEntityById("nerve"));
            this.removeEntity(this.getEntityById("nerveTarget"));
            for(i = 1; i <= 2; )
            {
               this._hitContainer["muscle" + i + "Clip"].scaleX = 0.8;
               this._hitContainer["muscle" + i + "Clip"].scaleY = 0.6;
               i++;
            }
         }
         else
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(3,1,handleCramp));
         }
      }
      
      private function handleCramp() : void
      {
         this.playMessage("intestine_secondary",false,"intestine_secondary");
      }
   }
}

