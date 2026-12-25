package game.scenes.virusHunter.intestineBattle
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
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.hit.Zone;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.intestine.components.AcidDrip;
   import game.scenes.virusHunter.intestine.particles.AcidSplash;
   import game.scenes.virusHunter.intestine.systems.AcidDripSystem;
   import game.scenes.virusHunter.intestineBattle.components.IntestineBoss;
   import game.scenes.virusHunter.intestineBattle.systems.IntestineBossSystem;
   import game.scenes.virusHunter.intestineBattle.systems.SceneWeaponTargetSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class IntestineBattle extends ShipScene
   {
      
      private var _events:VirusHunterEvents;
      
      private var _cameraTarget:Spatial;
      
      private var _boss:Entity;
      
      public function IntestineBattle()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/intestineBattle/";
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
         setupBoss();
         setupAcid();
         setupAnimations();
         var shipGroup:ShipGroup = super.getGroupById("shipGroup") as ShipGroup;
         shipGroup.createSceneWeaponTargets(super._hitContainer);
         super.addSystem(new SceneWeaponTargetSystem(this),14);
      }
      
      private function removeStuff() : void
      {
         super.lockControls(true);
      }
      
      private function setupAnimations() : void
      {
         var entity:Entity = null;
         var sleep:Sleep = null;
         var timeline:Timeline = null;
         var n:int = 0;
         var nextClip:Sprite = null;
         var clips:Array = ["fat1Art"];
         var abovePlayer:Array = ["fat1Art"];
         for(n = 0; n < clips.length; )
         {
            entity = TimelineUtils.convertClip(super._hitContainer[clips[n]]["animation"],this);
            entity.add(new Id(clips[n]));
            entity.add(new Spatial(super._hitContainer[clips[n]].x,super._hitContainer[clips[n]].y));
            entity.add(new Id(clips[n]));
            sleep = entity.get(Sleep);
            sleep.useEdgeForBounds = true;
            timeline = entity.get(Timeline);
            timeline.labelReached.add(handleReachedFatLabel);
            n++;
         }
         var playerDisplay:Display = super.shellApi.player.get(Display);
         var playerDepth:int = playerDisplay.container.getChildIndex(playerDisplay.displayObject);
         for(n = 0; n < abovePlayer.length; )
         {
            nextClip = super._hitContainer[abovePlayer[n]];
            super._hitContainer.setChildIndex(nextClip,playerDepth);
            n++;
         }
      }
      
      private function handleReachedFatLabel(label:String) : void
      {
         if(label == "fatOpen")
         {
            super.shellApi.triggerEvent("fatOpen");
         }
         else if(label == "fatTear")
         {
            super.shellApi.triggerEvent("fatTear");
         }
      }
      
      private function removeWBC() : void
      {
         var shipGroup:ShipGroup = super.getGroupById("shipGroup") as ShipGroup;
         shipGroup.whiteBloodCellExit();
      }
      
      private function startIntro(... args) : void
      {
         this.shellApi.triggerEvent("boss_battle_started");
         var smallScene:Rectangle = super.shellApi.camera.camera.area.clone();
         smallScene.x = smallScene.x + 500;
         smallScene.width -= 500;
         super.shellApi.camera.camera.area = smallScene;
         super.lockControls(true);
         _cameraTarget = new Spatial(1500,600);
         var cameraSystem:CameraSystem = super.getSystem(CameraSystem) as CameraSystem;
         cameraSystem.target = _cameraTarget;
         cameraSystem.rate = 0.04;
         var cameraZoom:CameraZoomSystem = super.getSystem(CameraZoomSystem) as CameraZoomSystem;
         cameraZoom.scaleTarget = 1.5;
         var timelineEntity:Entity = super.getEntityById("boss_intro",_boss);
         Sleep(timelineEntity.get(Sleep)).sleeping = false;
      }
      
      private function setupBoss() : void
      {
         var state:String = null;
         var clip:MovieClip = null;
         var sleep:Sleep = null;
         var spatial:Spatial = null;
         var n:int = 0;
         var timelineEntity:Entity = null;
         if(this.shellApi.checkEvent("intestine_boss_defeated"))
         {
            if(!super.shellApi.checkEvent("got_scalpel"))
            {
               super.addSceneItem("scalpel",1500,580);
            }
            return;
         }
         var bossTriggerZone:Entity = super.getEntityById("bossTriggerZone");
         Zone(bossTriggerZone.get(Zone)).entered.addOnce(startIntro);
         var sceneExit:Entity = super.getEntityById("doorBloodStream");
         Sleep(sceneExit.get(Sleep)).sleeping = true;
         Sleep(sceneExit.get(Sleep)).ignoreOffscreenSleep = true;
         super.addSystem(new IntestineBossSystem(this,this._events),114);
         var boss:IntestineBoss = new IntestineBoss();
         var bossStates:Array = ["boss_die","boss_hurt","boss_idle","boss_idleWeakened","boss_intro","boss_revive","boss_weakened"];
         var display:Display = new Display();
         display.displayObject = new Sprite();
         super._hitContainer.addChild(display.displayObject);
         spatial = new Spatial(1507,420);
         spatial.rotation = 180;
         _boss = new Entity();
         _boss.add(boss);
         _boss.add(spatial);
         _boss.add(display);
         boss.state = "boss_intro";
         boss.target = super.shellApi.player.get(Spatial);
         for(n = 0; n < bossStates.length; )
         {
            state = bossStates[n];
            clip = super.getAsset(state + ".swf");
            sleep = new Sleep(true,true);
            display.displayObject.addChild(clip);
            timelineEntity = TimelineUtils.convertAllClips(clip,_boss,this);
            timelineEntity.add(new Id(state));
            timelineEntity.add(sleep);
            timelineEntity.add(new Display(clip));
            timelineEntity.add(new Spatial(0,0));
            n++;
         }
         super.addEntity(_boss);
         var tentacle:Entity = new Entity();
         var tentacleDisplay:MovieClip = super._hitContainer.addChild(super.getAsset("boss_tentacle.swf")) as MovieClip;
         tentacle.add(new Display(tentacleDisplay,super._hitContainer));
         tentacle.add(new Spatial());
         tentacle.add(new Sleep(true,true));
         tentacle.add(new Id("tentacle"));
         tentacle.add(new Tween());
         tentacle.add(new MovieClipHit("enemyHit","ship"));
         tentacle.add(new Audio());
         var damageTarget:DamageTarget = new DamageTarget();
         damageTarget.damageFactor = new Dictionary();
         damageTarget.maxDamage = 15;
         damageTarget.damageFactor["basicGun"] = 1;
         tentacle.add(damageTarget);
         var hazard:Hazard = new Hazard();
         hazard.damage = 0.4;
         hazard.coolDown = 1;
         tentacle.add(hazard);
         tentacle.add(new Tween());
         TimelineUtils.convertClip(tentacleDisplay.glob,this,tentacle,_boss);
         super.addEntity(tentacle);
      }
      
      private function setupAcid() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var sack:Entity = null;
         var acid:Entity = null;
         var splash:AcidSplash = null;
         var emitter:Entity = null;
         var target:Hazard = null;
         this.addSystem(new AcidDripSystem(this),114);
         var endYs:Array = [950,975];
         for(i = 1; i <= 2; )
         {
            clip = this._hitContainer["sack" + i];
            sack = EntityUtils.createSpatialEntity(this,clip);
            sack.add(new Id("sack" + i));
            sack.add(new Sleep());
            sack.add(new Audio());
            sack.add(new AudioRange(600,0.01,1));
            TimelineUtils.convertClip(clip,this,sack);
            Timeline(sack.get(Timeline)).gotoAndStop("begin");
            clip = this._hitContainer["acid" + i];
            acid = EntityUtils.createSpatialEntity(this,clip);
            acid.get(Display).visible = false;
            acid.add(new Id("acid" + i));
            splash = new AcidSplash();
            splash.init(acid.get(Spatial).x,endYs[i - 1]);
            emitter = EmitterCreator.create(this,this._hitContainer,splash,0,0,null,"acidSplash" + i,null,false);
            sack.add(new AcidDrip(acid,emitter,endYs[i - 1]));
            target = new Hazard();
            target.damage = 0.1;
            target.coolDown = 1;
            acid.add(target);
            acid.add(new MovieClipHit("enemyHit","ship"));
            i++;
         }
      }
   }
}

