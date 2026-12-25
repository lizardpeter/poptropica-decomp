package game.scenes.virusHunter.mouthShip
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.systems.CameraZoomSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.hit.Zone;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.mouthShip.systems.MouthTargetSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.Virus;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class MouthShip extends ShipScene
   {
      
      public var currentChip:int = 1;
      
      public var numChips:int = 4;
      
      private var _events:VirusHunterEvents;
      
      private var _shipGroup:ShipGroup;
      
      public function MouthShip()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.minCameraScale = 0.8;
         super.groupPrefix = "scenes/virusHunter/mouthShip/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = super.events as VirusHunterEvents;
         _shipGroup = super.getGroupById("shipGroup") as ShipGroup;
         _shipGroup.createSceneWeaponTargets(super._hitContainer);
         var mouthSystem:MouthTargetSystem = new MouthTargetSystem(this,_events);
         super.addSystem(mouthSystem,14);
         setupTooth();
         var cameraZoom:CameraZoomSystem = super.getSystem(CameraZoomSystem) as CameraZoomSystem;
         cameraZoom.scaleTarget = 0.8;
      }
      
      private function setupTooth() : void
      {
         var hazard:Hazard = null;
         var mCHit:MovieClipHit = null;
         var timeline:Timeline = null;
         var number:int = 0;
         var tooth:Entity = EntityUtils.createSpatialEntity(this,super._hitContainer["toothArt"]);
         var damageTarget:DamageTarget = super.getEntityById("toothTarget").get(DamageTarget);
         tooth.add(new Id("toothArt"));
         if(super.shellApi.checkEvent("tooth_removed"))
         {
            super.removeEntity(super.getEntityById("toothHazard"));
            super.removeEntity(super.getEntityById("toothArt"));
            super.removeEntity(super.getEntityById("tooth"));
            super.removeEntity(super.getEntityById("toothTarget"));
         }
         else
         {
            alertSecondary();
            setupChips();
            TimelineUtils.convertClip(MovieClip(EntityUtils.getDisplayObject(tooth)),this,tooth);
            timeline = tooth.get(Timeline);
            tooth = super.getEntityById("toothHazard");
            if(super.shellApi.checkEvent("tooth_chipped_4"))
            {
               timeline.gotoAndStop(4);
               damageTarget.damage = 8.2;
            }
            else if(super.shellApi.checkEvent("tooth_chipped_3"))
            {
               timeline.gotoAndStop(3);
               damageTarget.damage = 6.2;
            }
            else if(super.shellApi.checkEvent("tooth_chipped_2"))
            {
               timeline.gotoAndStop(2);
               damageTarget.damage = 4.2;
            }
            else if(super.shellApi.checkEvent("tooth_chipped_1"))
            {
               timeline.gotoAndStop(1);
               damageTarget.damage = 2.2;
            }
            else
            {
               timeline.gotoAndStop(0);
            }
            hazard = tooth.get(Hazard);
            hazard.velocity = new Point(4,4);
            hazard.damage = 0.5;
            hazard.coolDown = 0.75;
            mCHit = new MovieClipHit("enemyHit","ship");
            mCHit.shapeHit = true;
            mCHit.hitDisplay = MovieClip(EntityUtils.getDisplayObject(tooth));
            tooth.add(mCHit);
         }
         number = 1;
         while(number < 3)
         {
            tooth = super.getEntityById("tooth" + number + "Hazard");
            hazard = tooth.get(Hazard);
            hazard.velocity = new Point(4,4);
            hazard.damage = 0.5;
            hazard.coolDown = 0.75;
            mCHit = new MovieClipHit("enemyHit","ship");
            mCHit.shapeHit = true;
            mCHit.hitDisplay = MovieClip(EntityUtils.getDisplayObject(tooth));
            tooth.add(mCHit);
            number++;
         }
         var zone:Entity = super.getEntityById("zone");
         Zone(zone.get(Zone)).entered.addOnce(createVirusSpawn);
      }
      
      private function createVirusSpawn(zoneId:String, entityId:String) : void
      {
         super.removeEntity(super.getEntityById("zone"),true);
         var virus:Virus = new Virus();
         _shipGroup.createOffscreenSpawn("virus",5,0.5,virus.seekVelocity,virus.seekVelocity + 25);
      }
      
      private function alertSecondary() : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(super.playMessage,"mouth_secondary",false,"mouth_secondary","drLang")));
      }
      
      private function setupChips() : void
      {
         var i:int = 0;
         for(i = 0; i < numChips * 4; )
         {
            super.loadFile("chip.swf",onChipLoad,i);
            i++;
         }
      }
      
      private function onChipLoad(clip:MovieClip, i:int) : void
      {
         var chip:Entity = EntityUtils.createMovingEntity(this,clip,super._hitContainer);
         chip.add(new Id("chip" + i));
         chip.add(new Sleep(false,true));
         TimelineUtils.convertClip(clip,null,chip);
         Timeline(chip.get(Timeline)).gotoAndStop(0);
         chip.get(Display).alpha = 0;
         var motion:Motion = chip.get(Motion);
         motion.acceleration.y = 600;
         motion.pause = true;
      }
   }
}

