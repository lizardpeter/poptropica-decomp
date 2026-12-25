package game.scenes.survival1.cave
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.Emitter;
   import game.components.entity.character.part.SkinPart;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.Item;
   import game.components.hit.Zone;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.WaveMotionData;
   import game.scenes.survival1.Survival1Events;
   import game.scenes.survival1.cave.particles.CaveDrip;
   import game.scenes.survival1.cave.particles.CaveSnow;
   import game.scenes.survival1.cave.particles.CaveSplash;
   import game.scenes.survival1.cave.turnToTarget.TurnToTarget;
   import game.scenes.survival1.cave.turnToTarget.TurnToTargetSystem;
   import game.scenes.survival1.shared.SurvivalScene;
   import game.systems.motion.WaveMotionSystem;
   import game.ui.elements.DialogPicturePopup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import game.util.Utils;
   
   public class Cave extends SurvivalScene
   {
      
      private var hiddenParts:Array = ["bodySkin","pants","shirt","overpants","overshirt","headSkin","marks","mouth","facial","pack","hair","arm2","arm1","leg2","leg1","foot2","foot1","item","hand2","hand1"];
      
      private var bear:Entity;
      
      private var bearMouth:Entity;
      
      private var bat:Entity;
      
      private var _events:Survival1Events;
      
      private var grizzillaBringerOfDeathAwakened:Boolean = false;
      
      public function Cave()
      {
         super();
      }
      
      override public function destroy() : void
      {
         var i:int = 0;
         var entity:Entity = null;
         for(i = 0; i < 7; )
         {
            entity = this.getEntityById("caveDrip" + i);
            CaveDrip(Emitter(entity.get(Emitter)).emitter).destroy();
            i++;
         }
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival1/cave/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this._events = this.events as Survival1Events;
         this.shellApi.eventTriggered.add(this.onEventTriggered);
         this.addSystem(new WaveMotionSystem());
         this.addSystem(new TurnToTargetSystem());
         this.setupHillsideDoor();
         this.setupDrips();
         this.setupSnow();
         this.setupBear();
         this.setupBat();
         this.setupEyeZones();
         this.setupBearZone();
         this.setupKindling();
      }
      
      private function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "fire_awakened_bear")
         {
            this.onGrizzillaBringerOfDeathAwakened();
         }
      }
      
      private function setupHillsideDoor() : void
      {
         var entity:Entity = this.getEntityById("doorHillside");
         entity.get(SceneInteraction).reached.addOnce(playGrowlAudio);
      }
      
      private function playGrowlAudio(player:Entity, door:Entity) : void
      {
         AudioUtils.play(this,"effects/bear_growl_02.mp3");
      }
      
      private function setupDrips() : void
      {
         var i:int = 0;
         var zone:Rectangle = null;
         var particles:CaveDrip = null;
         var entity:Entity = null;
         var splash:CaveSplash = null;
         var splashWidth:int = 200;
         var zones:Array = [new Rectangle(110,500,splashWidth,350),new Rectangle(470,300,splashWidth,560),new Rectangle(933,110,splashWidth,432),new Rectangle(1140,110,splashWidth,432),new Rectangle(1270,90,splashWidth,715),new Rectangle(1470,80,splashWidth,465),new Rectangle(1940,110,splashWidth,680),new Rectangle(2280,45,splashWidth,740)];
         var rates:Array = [0.1,0.1,0.2,0.2,0.2,0.2,0.1,0.1];
         for(i = 0; i < zones.length; )
         {
            zone = zones[i];
            particles = new CaveDrip(zone,rates[i],i);
            particles.deadParticle.add(playDripAudio);
            entity = EmitterCreator.create(this,this._hitContainer,particles,zone.x,zone.y,null,"caveDrip" + i);
            if(i > 1 && i < 6)
            {
               splash = new CaveSplash(new Point(zone.x,zone.bottom));
               entity = EmitterCreator.create(this,this._hitContainer,splash,zone.x,zone.bottom,null,null,null,false);
               entity.add(new Id("caveSplash" + i));
            }
            i++;
         }
      }
      
      private function playDripAudio(caveDrip:CaveDrip) : void
      {
         var entity:Entity = null;
         var emitter:Emitter = null;
         var index:uint = uint(caveDrip.index);
         if(index > 1 && index < 6)
         {
            entity = this.getEntityById("caveSplash" + index);
            emitter = entity.get(Emitter);
            emitter.start = true;
            emitter.emitter.start();
         }
         AudioUtils.play(this,"effects/drip_0" + Utils.randInRange(1,3) + ".mp3",1,false,"effects");
      }
      
      private function setupSnow() : void
      {
         var entity:Entity = EmitterCreator.create(this,this._hitContainer,new CaveSnow());
         var spatial:Spatial = entity.get(Spatial);
         spatial.x = 2150;
         spatial.y = 40;
      }
      
      private function setupBear() : void
      {
         this.bear = EntityUtils.createDisplayEntity(this,this._hitContainer["bear"]);
         TimelineUtils.convertClip(this._hitContainer["bear"],this,this.bear,null,false);
         var timeline:Timeline = this.bear.get(Timeline);
         timeline.handleLabel("startMouth",this.startMouth);
         timeline.handleLabel("roarEnd",this.openBearPopup);
         this.bearMouth = EntityUtils.createDisplayEntity(this,this._hitContainer["bear"]["mouth"]);
         TimelineUtils.convertClip(this._hitContainer["bear"]["mouth"],this,this.bearMouth,null,false);
         AudioUtils.play(this,"effects/large_animal_snore_03.mp3",1,true);
      }
      
      private function startMouth() : void
      {
         AudioUtils.play(this,"effects/bear_roar_01.mp3");
         this.bearMouth.get(Timeline).play();
      }
      
      private function openBearPopup() : void
      {
         SceneUtil.lockInput(this,false);
         var bearPopup:DialogPicturePopup = new DialogPicturePopup(overlayContainer);
         bearPopup.updateText("you woke a hibernating bear!","try again");
         bearPopup.configData("bearPopup.swf","scenes/survival1/cave/bearPopup/");
         bearPopup.removed.add(restart);
         addChildGroup(bearPopup);
      }
      
      private function restart(group:Group) : void
      {
         shellApi.loadScene(Cave);
      }
      
      private function setupBat() : void
      {
         this.bat = EntityUtils.createMovingEntity(this,this._hitContainer["bat"]);
         this.bat.add(new SpatialAddition());
         this.bat.add(new Id("bat"));
         this.bat.add(new ZoneCollider());
         this.bat.add(new TurnToTarget(this.player.get(Spatial),"x",-100));
         EntityUtils.followTarget(this.bat,this.player,0.025,new Point(100,0),false,new <String>["x"]);
         var wings:Entity = TimelineUtils.convertClip(this._hitContainer["bat"]["wings"],this,null,this.bat);
         var wave:WaveMotion = new WaveMotion();
         wave.data.push(new WaveMotionData("y",4,0.2));
         this.bat.add(wave);
      }
      
      private function setupEyeZones() : void
      {
         var i:int = 0;
         var eyeZone:Entity = null;
         var zone:Zone = null;
         for(i = 1; i <= 2; )
         {
            eyeZone = this.getEntityById("eyeZone" + i);
            zone = eyeZone.get(Zone);
            zone.entered.add(Command.create(this.setParts,true));
            zone.exitted.add(Command.create(this.setParts,false));
            i++;
         }
      }
      
      private function setParts(zoneID:String, colliderID:String, visible:Boolean) : void
      {
         var display:Display = null;
         var partEntity:Entity = null;
         var skinPart:SkinPart = null;
         var mouthPart:SkinPart = null;
         if(colliderID == "player")
         {
            for each(var partName:String in this.hiddenParts)
            {
               partEntity = CharUtils.getPart(this.player,partName);
               display = partEntity.get(Display);
               if(visible)
               {
                  skinPart = SkinUtils.getSkinPart(this.player,partName);
                  if(skinPart)
                  {
                     if(!skinPart.hidden)
                     {
                        display.visible = visible;
                     }
                  }
                  else
                  {
                     display.visible = visible;
                  }
               }
               else
               {
                  display.visible = visible;
               }
            }
            mouthPart = SkinUtils.getSkinPart(this.player,"mouth");
            mouthPart.lock = !visible;
         }
         else if(colliderID == "bat")
         {
            display = this.bat.get(Display);
            display.displayObject["body"].visible = visible;
            display.displayObject["wings"].visible = visible;
         }
      }
      
      private function setupKindling() : void
      {
         var dryKindling:Entity = this.getEntityById("dryKindling");
         if(dryKindling)
         {
            DisplayUtils.moveToOverUnder(EntityUtils.getDisplayObject(dryKindling),EntityUtils.getDisplayObject(super.player),false);
         }
      }
      
      private function setupBearZone() : void
      {
         var bearZone:Entity = this.getEntityById("bearZone");
         bearZone.get(Zone).entered.addOnce(onGrizzillaBringerOfDeathAwakened);
      }
      
      private function onGrizzillaBringerOfDeathAwakened(zoneID:String = null, colliderID:String = null) : void
      {
         if(this.grizzillaBringerOfDeathAwakened)
         {
            return;
         }
         this.grizzillaBringerOfDeathAwakened = true;
         SceneUtil.lockInput(this);
         this.shellApi.camera.target = new Spatial(1325,660);
         this.shellApi.camera.jumpToTarget = false;
         this.shellApi.camera.rate = 0.05;
         var dryKindling:Entity = this.getEntityById("dryKindling");
         if(dryKindling)
         {
            dryKindling.remove(Item);
         }
         AudioUtils.stop(this,"effects/large_animal_snore_03.mp3");
         AudioUtils.play(this,"music/danger.mp3");
         this.bear.get(Timeline).play();
      }
   }
}

