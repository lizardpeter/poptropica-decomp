package game.scenes.virusHunter.shipTutorial
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.systems.TweenSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.hit.Zone;
   import game.components.motion.Edge;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.scenes.virusHunter.shared.components.KillCount;
   import game.scenes.virusHunter.shared.components.Virus;
   import game.scenes.virusHunter.shipTutorial.components.SceneState;
   import game.scenes.virusHunter.shipTutorial.systems.SceneManagerSystem;
   import game.scenes.virusHunter.shipTutorial.systems.SceneWeaponTargetSystem;
   import game.ui.popup.CharacterDialogWindow;
   import game.util.TimelineUtils;
   
   public class ShipTutorial extends ShipScene
   {
      
      private var _sceneState:SceneState;
      
      private var _sceneStateEntity:Entity;
      
      private var _shipGroup:ShipGroup;
      
      public function ShipTutorial()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/shipTutorial/";
         super.init(container);
         super.shellApi.completeEvent("got_goo");
         super.shellApi.completeEvent("got_shock");
         super.shellApi.completeEvent("got_scalpel");
         super.shellApi.completeEvent("got_shield");
         super.shellApi.completeEvent("got_antiGrav");
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setupAnimations();
      }
      
      private function setupAnimations() : void
      {
         var entity:Entity = null;
         var sleep:Sleep = null;
         var clipName:String = null;
         var timeline:Timeline = null;
         var n:int = 0;
         var nextClip:Sprite = null;
         var clips:Array = ["fat1Art","fat2Art","fat3Art","bloodFlow1Art","bloodFlow2Art","fan"];
         var abovePlayer:Array = ["fat1Art","fat2Art","fat3Art","nerve1","nerve2","nerve3","nerve4"];
         for(n = 0; n < clips.length; )
         {
            clipName = clips[n];
            entity = TimelineUtils.convertClip(super._hitContainer[clipName]["animation"],this);
            entity.add(new Id(clipName));
            entity.add(new Spatial(super._hitContainer[clipName].x,super._hitContainer[clipName].y));
            sleep = entity.get(Sleep);
            sleep.useEdgeForBounds = true;
            if(clipName.indexOf("fat") > -1)
            {
               timeline = entity.get(Timeline);
               timeline.labelReached.add(handleReachedFatLabel);
            }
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
         entity.add(new Edge(300,100,100,100));
         var dust:FanParticles = new FanParticles();
         dust.init();
         sleep.ignoreOffscreenSleep = true;
         var emitterEntity:Entity = EmitterCreator.create(this,super._hitContainer,dust,0,0,entity);
         emitterEntity.get(Spatial).x = super._hitContainer["fan"].x - 30;
         emitterEntity.get(Spatial).y = super._hitContainer["fan"].y;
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
      
      private function begin() : void
      {
         _sceneState = new SceneState();
         _sceneStateEntity = new Entity();
         _sceneStateEntity.add(_sceneState);
         super.addEntity(_sceneStateEntity);
         _shipGroup = super.getGroupById("shipGroup") as ShipGroup;
         _shipGroup.createSceneWeaponTargets(super._hitContainer);
         _shipGroup.addSpawn(super.getEntityById("bloodFlow1Target"),"redBloodCell",12,new Point(80,40),new Point(0,40),new Point(0,140),0.5);
         _shipGroup.addSpawn(super.getEntityById("bloodFlow2Target"),"redBloodCell",12,new Point(80,40),new Point(0,40),new Point(0,140),0.5);
         var enemySpawn:EnemySpawn = _shipGroup.createOffscreenSpawn("redBloodCell",6,0.5,40,140,5);
         super.addSystem(new SceneWeaponTargetSystem(this),14);
         super.addSystem(new SceneManagerSystem(this,_shipGroup.enemyCreator),114);
         super.addSystem(new TweenSystem(),2);
         setupZones();
      }
      
      private function setupZones() : void
      {
         var zone:Entity = null;
         var n:uint = 0;
         var zones:Array = ["fatZone","muscleZone","nerveZone","bloodZone","fanZone","virusZone"];
         for(n = 0; n < zones.length; )
         {
            zone = super.getEntityById(zones[n]);
            Zone(zone.get(Zone)).entered.addOnce(zoneEntered);
            n++;
         }
      }
      
      override protected function allShipsLoaded() : void
      {
         super.allShipsLoaded();
         var killCount:KillCount = new KillCount();
         killCount.count["virus"] = 0;
         killCount.count["redBloodCell"] = 0;
         super.shellApi.player.add(killCount);
      }
      
      private function zoneEntered(zoneId:String, entityId:String) : void
      {
         super.playMessage(zoneId,true,null,"drLang");
         if(zoneId == "virusZone")
         {
            super._dialogWindow.messageComplete.add(startVirusSpawn);
         }
         var zone:Entity = super.getEntityById(zoneId);
         super.removeEntity(zone,true);
      }
      
      private function startVirusSpawn() : void
      {
         var virus:Virus = null;
         if(super._dialogWindow.currentDialogEvent == "virusZone3")
         {
            super._dialogWindow.messageComplete.remove(startVirusSpawn);
            virus = new Virus();
            _shipGroup.createOffscreenSpawn("virus",5,0.5,virus.seekVelocity,virus.seekVelocity + 25);
            _sceneState.state = "spawnVirus";
         }
      }
      
      override protected function characterDialogWindowReady(charDialog:CharacterDialogWindow) : void
      {
         super.characterDialogWindowReady(charDialog);
         begin();
         super.playMessage("intro",true,null,"drLang");
      }
      
      override protected function messageCompleteHandler() : void
      {
         if(_sceneState.state == "finalDialog")
         {
            _sceneState.state = "leaveTutorial";
         }
      }
   }
}

