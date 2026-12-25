package game.scenes.virusHunter.hand
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.systems.CameraZoomSystem;
   import engine.systems.TweenSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.hit.Zone;
   import game.components.motion.ShakeMotion;
   import game.components.motion.Threshold;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.character.LookData;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.hand.components.HandState;
   import game.scenes.virusHunter.hand.systems.HandManagerSystem;
   import game.scenes.virusHunter.hand.systems.HandTargetSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.KillCount;
   import game.scenes.virusHunter.shared.components.Ship;
   import game.scenes.virusHunter.shared.components.Weapon;
   import game.scenes.virusHunter.shared.components.WeaponSlots;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.motion.ThresholdSystem;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Hand extends ShipScene
   {
      
      private var _events:VirusHunterEvents;
      
      private var _look:LookData;
      
      private var _counter:int = 0;
      
      private var _ship:Entity;
      
      private var _shipGroup:ShipGroup;
      
      private var _handState:HandState;
      
      private var _handStateEntity:Entity;
      
      public function Hand()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.minCameraScale = 0.8;
         super.groupPrefix = "scenes/virusHunter/hand/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var number:int = 0;
         var entity:Entity = null;
         super.loaded();
         _events = this.events as VirusHunterEvents;
         _shipGroup = super.getGroupById("shipGroup") as ShipGroup;
         _shipGroup.createSceneWeaponTargets(super._hitContainer);
         _handState = new HandState();
         _handStateEntity = new Entity();
         _handStateEntity.add(_handState);
         super.addEntity(_handStateEntity);
         var handManagerSystem:HandManagerSystem = new HandManagerSystem(this,_shipGroup.enemyCreator);
         handManagerSystem._removeSplinter.add(removeSplinter);
         handManagerSystem._loseWeapon.add(loseWeapons);
         handManagerSystem._lostWeapons.addOnce(analyzeShip);
         super.addSystem(handManagerSystem,114);
         super.addSystem(new HandTargetSystem(this,_events),14);
         super.addSystem(new TweenSystem(),2);
         super.addSystem(new ThresholdSystem());
         for(number = 1; number < 5; )
         {
            entity = TimelineUtils.convertClip(super._hitContainer["bloodFlow" + number + "Art"],this);
            entity.add(new Id("bloodFlow" + number + "Art"));
            number++;
         }
         sceneSetup();
      }
      
      override protected function allShipsLoaded() : void
      {
         super.allShipsLoaded();
         _ship = super.getEntityById("player");
         var killCount:KillCount = new KillCount();
         killCount.count["whiteBloodCell"] = 0;
         killCount.count["bacteria"] = 0;
         super.shellApi.player.add(killCount);
         var damageTarget:DamageTarget = _ship.get(DamageTarget);
         damageTarget.damage = 0;
      }
      
      private function resetScene() : void
      {
         super.shellApi.completeEvent("got_antiGrav");
         super.shellApi.completeEvent("got_goo");
         super.shellApi.completeEvent("got_scalpel");
         super.shellApi.completeEvent("got_shield");
         super.shellApi.completeEvent("got_shock");
         super.shellApi.removeEvent("splinter_removed");
         super.shellApi.removeEvent("attacked_by_white_blood_cells");
      }
      
      private function resetCuts() : void
      {
         var number:int = 0;
         for(number = 1; number < 5; )
         {
            super.shellApi.removeEvent("clogged_hand_cut_" + number);
            number++;
         }
      }
      
      private function sceneSetup() : void
      {
         var number:int = 0;
         var timeline:Timeline = null;
         var entity:Entity = null;
         var damageTarget:DamageTarget = null;
         var spawnEntity:Entity = null;
         var zone:Entity = null;
         var splinter:Entity = null;
         if(!super.shellApi.checkEvent("attacked_by_white_blood_cells"))
         {
            for(number = 1; number < 5; )
            {
               super.removeEntity(super.getEntityById("bloodFlow" + number + "Target"));
               super.removeEntity(super.getEntityById("bloodFlow" + number));
               MovieClip(super._hitContainer["bloodFlow" + number + "Art"]).visible = false;
               number++;
            }
            spawnEntity = EntityUtils.createSpatialEntity(this,super._hitContainer["bacteriaSpawn"]);
            spawnEntity.add(new Id("bacteria"));
            _shipGroup.addSpawn(spawnEntity,"bacteria",10,new Point(-5,5),new Point(-10,10),new Point(-10,10));
            for(number = 1; number < 6; )
            {
               spawnEntity = EntityUtils.createSpatialEntity(this,super._hitContainer["wBCSpawn" + number]);
               spawnEntity.add(new Id("whiteBloodCell" + number));
               _shipGroup.addSpawn(spawnEntity,"whiteBloodCell",number,new Point(-2,2),new Point(10,0),new Point(20,10));
               number++;
            }
            zone = super.getEntityById("zone");
            Zone(zone.get(Zone)).entered.addOnce(setupBattle);
            splinter = EntityUtils.createMovingEntity(this,super._hitContainer["splinter"]);
            splinter.add(new Id("splinter")).add(new ShakeMotion()).add(new Sleep());
         }
         else
         {
            if(!super.shellApi.checkEvent("hand_hemorrhages_cured"))
            {
               alertSecondary();
            }
            for(number = 1; number < 5; )
            {
               if(!super.shellApi.checkEvent("clogged_hand_cut_" + number))
               {
                  entity = super.getEntityById("bloodFlow" + number + "Target");
                  _shipGroup.addSpawn(entity,"redBloodCell",12,new Point(80,40),new Point(0,40),new Point(0,140),0.5);
                  damageTarget = entity.get(DamageTarget);
                  damageTarget.reactToInvulnerableWeapons = false;
               }
               else
               {
                  _counter++;
                  super.removeEntity(super.getEntityById("bloodFlow" + number + "Target"));
                  super.removeEntity(super.getEntityById("bloodFlow" + number));
                  timeline = super.getEntityById("bloodFlow" + number + "Art").get(Timeline);
                  timeline.gotoAndPlay("end");
               }
               number++;
            }
            super.removeEntity(super.getEntityById("zone"));
            MovieClip(super._hitContainer["splinter"]).visible = false;
            super.shellApi.eventTriggered.add(cureCut);
         }
      }
      
      private function alertSecondary() : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(super.playMessage,"hand_secondary",false,"hand_secondary","drLang")));
      }
      
      private function cureCut(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         trace(event);
         _counter++;
         if(_counter == 4)
         {
            super.playMessage("hand_resolved",false,"hand_resolved","drLang");
            super.shellApi.completeEvent("hand_hemorrhages_cured");
         }
      }
      
      private function setupBattle(zoneId:String, entityId:String) : void
      {
         var weaponEntity:Entity = null;
         var weapon:Weapon = null;
         var slots:WeaponSlots = this.shellApi.player.get(WeaponSlots);
         for(var i:String in slots.slots)
         {
            weaponEntity = slots.slots[i];
            if(weaponEntity)
            {
               weapon = weaponEntity.get(Weapon);
               if(weapon)
               {
                  weapon.damage = 0;
               }
            }
         }
         var target:Entity = EntityUtils.createSpatialEntity(this,super._hitContainer["wBCTarget"]);
         target.add(new Id("wBCTarget"));
         _handState.state = "battle";
         MotionUtils.zeroMotion(shellApi.player);
         super.lockControls(true);
         var cameraZoom:CameraZoomSystem = super.getSystem(CameraZoomSystem) as CameraZoomSystem;
         cameraZoom.scaleTarget = 0.8;
         super.shellApi.triggerEvent("fighting_infection");
      }
      
      private function removeSplinter() : void
      {
         var splinter:Entity = super.getEntityById("splinter");
         shakeSplinter();
         ShakeMotionSystem(super.addSystem(new ShakeMotionSystem())).configEntity(splinter);
      }
      
      private function shakeSplinter() : void
      {
         var shake:ShakeMotion = super.getEntityById("splinter").get(ShakeMotion);
         shake.shakeZone = new RectangleZone(-10,-10,10,10);
         var motion:Motion = shellApi.player.get(Motion);
         motion.pause = true;
         SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,pullSplinter));
         super.shellApi.triggerEvent("splinter_removed",true);
      }
      
      private function pullSplinter() : void
      {
         var splinter:Entity = super.getEntityById("splinter");
         var tween:Tween = new Tween();
         tween.to(Spatial(super.getEntityById("splinter").get(Spatial)),5,{
            "x":3210,
            "y":430,
            "onComplete":killSplinter
         });
         splinter.add(tween).remove(ShakeMotion);
      }
      
      private function killSplinter() : void
      {
         super.getEntityById("splinter").remove(ShakeMotion);
         super.removeEntity(super.getEntityById("splinter"));
      }
      
      private function loseWeapons(weaponType:String) : void
      {
         var url:String = null;
         switch(weaponType)
         {
            case "shield":
               url = "shield.swf";
               super.playMessage("shield_offline",false,"shield_offline","drLang");
               break;
            case "shock":
               url = "shock.swf";
               super.playMessage("shock_offline",false,"shock_offline","drLang");
               break;
            case "scalpel":
               url = "scalpel.swf";
               super.playMessage("scalpel_offline",false,"scalpel_offline","drLang");
               break;
            case "goo":
               url = "goo.swf";
               super.playMessage("goo_offline",false,"goo_offline","drLang");
               break;
            case "antiGrav":
               url = "antiGrav.swf";
               super.playMessage("antiGrav_offline",false,"antiGrav_offline","drLang");
         }
         var number:int = Math.abs(Math.random() + 1);
         super.shellApi.triggerEvent("part_stolen_" + number);
         super.shellApi.loadFile(super.shellApi.assetPrefix + "scenes/" + super.shellApi.island + "/items/" + url,stealWeapon,weaponType);
      }
      
      private function stealWeapon(asset:MovieClip, weaponType:String) : void
      {
         var weapon:Entity = EntityUtils.createSpatialEntity(this,asset,super._hitContainer);
         var offsetX:int = -20;
         var offsetY:int = -10;
         var spatial:Spatial = weapon.get(Spatial);
         if(weaponType == "scalpel")
         {
            spatial.scaleY = -1;
         }
         var threshold:Threshold = new Threshold("x","<");
         threshold.threshold = 2000;
         threshold.entered.addOnce(Command.create(killWeapon,weapon,weaponType));
         weapon.add(threshold);
         weapon.add(_handState.motion);
         EntityUtils.positionByEntity(weapon,super.shellApi.player);
         spatial.x = _handState.spatial.x + offsetX;
         spatial.y = _handState.spatial.y + offsetY;
         super.shellApi.removeEvent("got_" + weaponType);
         _shipGroup.removeWeapon(super.shellApi.player,weaponType);
      }
      
      private function killWeapon(weapon:Entity, weaponType:String) : void
      {
         if(weapon)
         {
            switch(weaponType)
            {
               case "shield":
                  _handState.state = "steal_shock";
                  break;
               case "shock":
                  _handState.state = "steal_scalpel";
                  break;
               case "scalpel":
                  _handState.state = "steal_goo";
                  break;
               case "goo":
                  _handState.state = "steal_antiGrav";
                  break;
               case "antiGrav":
                  _handState.state = "robbed";
            }
            super.removeEntity(weapon);
         }
      }
      
      private function analyzeShip() : void
      {
         var number:int = 0;
         super.playMessage("wbc_theft",true,"wbc_theft","player");
         SceneUtil.addTimedEvent(this,new TimedEvent(6,1,shipResponse));
         for(number = 1; number < 6; )
         {
            super.removeEntity(super.getEntityById("whiteBloodCell" + number));
            number++;
         }
         super.shellApi.completeEvent("attacked_by_white_blood_cells");
         super.removeEntity(super.getEntityById("zone"));
      }
      
      private function shipResponse() : void
      {
         super.playMessage("wbc_theft_2",false,"wbc_theft_2","drLang");
         super._bodyMap.get(Timeline).paused = false;
         SceneUtil.addTimedEvent(this,new TimedEvent(18,1,regainControl));
      }
      
      private function regainControl() : void
      {
         super._bodyMap.get(Timeline).gotoAndStop("open");
         super.playMessage("wbc_theft_3",true,"wbc_theft_3","player");
         super.lockControls(false);
         var motion:Motion = shellApi.player.get(Motion);
         motion.pause = false;
         var damageTarget:DamageTarget = _ship.get(DamageTarget);
         damageTarget.damage = 0;
         var weaponEntity:Entity = getEntityById("basicGun",shellApi.player);
         var sleep:Sleep = weaponEntity.get(Sleep);
         var weapon:Weapon = weaponEntity.get(Weapon);
         var ship:Ship = shellApi.player.get(Ship);
         var weaponSlots:WeaponSlots = shellApi.player.get(WeaponSlots);
         weaponSlots.active = weaponEntity;
         shellApi.setUserField("damage",0,shellApi.island);
         shellApi.setUserField("activeWeapon",weapon.type,shellApi.island);
         shellApi.profileManager.save();
         weapon.state = "expand";
         sleep.sleeping = false;
         ship.unlock = true;
      }
   }
}

