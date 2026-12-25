package game.scenes.myth.cerberus
{
   import ash.core.Entity;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.hit.Door;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.components.timeline.TimelineMaster;
   import game.creators.entity.EmitterCreator;
   import game.creators.scene.HitCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.Push;
   import game.data.scene.characterDialog.DialogData;
   import game.data.scene.hit.HazardHitData;
   import game.scenes.myth.cerberus.components.CerberusControlComponent;
   import game.scenes.myth.cerberus.components.CerberusHeadComponent;
   import game.scenes.myth.cerberus.components.CerberusSnoreComponent;
   import game.scenes.myth.cerberus.systems.CerberusSnoreSystem;
   import game.scenes.myth.cerberus.systems.CerberusSystem;
   import game.scenes.myth.shared.Mirror;
   import game.scenes.myth.shared.MythScene;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.easing.Quadratic;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.EllipseZone;
   import org.flintparticles.twoD.zones.LineZone;
   
   public class Cerberus extends MythScene
   {
      
      private static const WHISKER:String = "cerberusWhisker";
      
      private var _control:CerberusControlComponent;
      
      public function Cerberus()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/cerberus/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var clip:MovieClip = null;
         var entity:Entity = null;
         var transportGroup:TransportGroup = null;
         super.loaded();
         super.shellApi.triggerEvent("saw_cerberus",true);
         super.shellApi.eventTriggered.add(eventTriggers);
         _control = new CerberusControlComponent();
         addSystem(new CerberusSystem(_control),10);
         addSystem(new CerberusSnoreSystem(_control),2);
         if(!super.shellApi.checkEvent("saw_cerberus"))
         {
            super.shellApi.triggerEvent("saw_cerberus",true);
         }
         clip = _hitContainer["boulder"];
         if(!shellApi.checkEvent("hades_throne_open"))
         {
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Id("boulder"));
            _audioGroup.addAudioToEntity(entity);
            entity = super.getEntityById("doorThrone");
            SceneInteraction(entity.get(SceneInteraction)).reached.removeAll();
            SceneInteraction(entity.get(SceneInteraction)).reached.add(doorReached);
         }
         else
         {
            _hitContainer.removeChild(clip);
            super.removeEntity(getEntityById("hercsBoulder"));
         }
         setupHeads();
         if(super.shellApi.checkEvent("teleport"))
         {
            if(PerformanceUtils.qualityLevel >= 50)
            {
               transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            }
            if(transportGroup)
            {
               transportGroup.transportIn(player);
            }
            else
            {
               this.shellApi.removeEvent("teleport");
               this.shellApi.triggerEvent("teleport_finished");
            }
            if(super.shellApi.checkEvent("teleport_herc"))
            {
               if(transportGroup)
               {
                  transportGroup.transportIn(super.getEntityById("herc"),false);
               }
               super.shellApi.removeEvent("teleport_herc");
            }
         }
         else
         {
            _control.playerDisplay = player.get(Display);
         }
      }
      
      private function doorReached(char:Entity, door:Entity) : void
      {
         SceneUtil.lockInput(this);
         if(shellApi.checkEvent("hades_throne_open"))
         {
            Door(door.get(Door)).open = true;
         }
         else
         {
            Dialog(char.get(Dialog)).sayById("rocks_blocking");
            Dialog(char.get(Dialog)).complete.add(unlockInput);
         }
      }
      
      private function unlockInput(dialogData:DialogData = null) : void
      {
         SceneUtil.lockInput(this,false,false);
      }
      
      private function moveBoulder(dialogData:DialogData) : void
      {
         var tween:Tween = new Tween();
         var entity:Entity = super.getEntityById("herc");
         CharUtils.setDirection(entity,true);
         var spatial:Spatial = entity.get(Spatial);
         var animations:Vector.<Class> = new Vector.<Class>();
         animations.push(Push);
         CharUtils.setAnimSequence(entity,animations,true);
         tween.to(spatial,5,{
            "x":spatial.x + 300,
            "onComplete":goAhead
         });
         entity.add(tween);
         entity = super.getEntityById("boulder");
         spatial = entity.get(Spatial);
         startSmoke();
         shellApi.triggerEvent("move_boulder");
         shellApi.triggerEvent("hades_throne_open",true);
         tween = new Tween();
         tween.to(spatial,5,{"x":spatial.x + 300});
         entity.add(tween);
      }
      
      private function startSmoke() : void
      {
         var entity:Entity = super.getEntityById("boulder");
         var emitter:Emitter2D = new Emitter2D();
         emitter.counter = new Random(20,30);
         emitter.addInitializer(new ImageClass(Blob,[10,15658734],true));
         emitter.addInitializer(new AlphaInit(0.3,0.5));
         emitter.addInitializer(new Lifetime(0.5,1));
         emitter.addInitializer(new Velocity(new LineZone(new Point(-75,-10),new Point(75,-15))));
         emitter.addInitializer(new Position(new EllipseZone(new Point(0,0),50,2)));
         emitter.addAction(new Age(Quadratic.easeOut));
         emitter.addAction(new Move());
         emitter.addAction(new RandomDrift(100,0));
         emitter.addAction(new ScaleImage(0.7,1.5));
         emitter.addAction(new Fade(0.7,0));
         emitter.addAction(new Accelerate(0,-10));
         EmitterCreator.create(this,super._hitContainer["smokeContainer"],emitter,20,0,null,"smokeEmitter",entity.get(Spatial));
      }
      
      private function goAhead() : void
      {
         var entity:Entity = super.getEntityById("herc");
         var dialog:Dialog = entity.get(Dialog);
         super.removeEntity(super.getEntityById("smokeEmitter"));
         dialog.sayById("go_ahead");
         dialog.complete.addOnce(returnControl);
      }
      
      private function returnControl(... args) : void
      {
         SceneUtil.setCameraTarget(this,player);
         SceneUtil.lockInput(this,false);
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var spatial:Spatial = null;
         var entity:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var dialog:Dialog = null;
         if(event == "soothing_melody")
         {
            spatial = player.get(Spatial);
            if(spatial.x > 920)
            {
               super.shellApi.triggerEvent("closer_to_the_beast");
            }
            else
            {
               _control.isSoothed = true;
            }
         }
         if(event == "sleeping_cerberus")
         {
            if(!super.shellApi.checkEvent("hasItem_" + "cerberusWhisker"))
            {
               entity = EntityUtils.createSpatialEntity(this,super._hitContainer["whisker"]);
               ToolTipCreator.addToEntity(entity);
               InteractionCreator.addToEntity(entity,["click"]);
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.removeAll();
               sceneInteraction.reached.add(getWhisker);
               entity.add(sceneInteraction).add(new Id("whisker"));
            }
         }
         if(event == "use_mirror")
         {
            _control.teleporting = true;
            showPopup();
         }
         if(event == "not_aphrodite" || event == "not_hades" || event == "not_poseidon" || event == "not_zeus")
         {
            entity = super.getEntityById("herc");
            dialog = entity.get(Dialog);
            dialog.sayById(event + "_text");
         }
         if(event == "teleport_finished")
         {
            if(super.shellApi.checkEvent("hercules_underground"))
            {
               if(!shellApi.checkEvent("hades_throne_open"))
               {
                  _control.playerDisplay = player.get(Display);
                  CharUtils.setDirection(player,true);
                  entity = super.getEntityById("herc");
                  SceneUtil.lockInput(this);
                  SceneUtil.setCameraTarget(this,entity);
                  dialog = entity.get(Dialog);
                  dialog.say("open_path");
                  dialog.complete.addOnce(moveBoulder);
               }
            }
            super.shellApi.removeEvent("teleport_finished");
         }
      }
      
      private function showPopup() : void
      {
         var popup:Mirror = super.addChildGroup(new Mirror(super.overlayContainer,true)) as Mirror;
         popup.id = "mirror";
      }
      
      private function getWhisker(char:Entity, whisker:Entity) : void
      {
         super.shellApi.getItem("cerberusWhisker",null,true);
         super.removeEntity(super.getEntityById("whisker"));
         super.removeEntity(whisker);
      }
      
      private function setupHeads() : void
      {
         var number:int = 0;
         var hit:* = null;
         var entity:Entity = null;
         var headEntity:Entity = null;
         var neckEntity:Entity = null;
         var display:Display = null;
         var zeeDisplay:Display = null;
         var snore:CerberusSnoreComponent = null;
         var cerberus:CerberusHeadComponent = null;
         var spatial:Spatial = null;
         var zeeSpatial:* = null;
         var timeline:Timeline = null;
         var timelineClip:TimelineClip = null;
         var clip:MovieClip = null;
         var zClip:* = null;
         var hazardHitData:HazardHitData = null;
         var zeeNumber:Number = NaN;
         var zee:* = null;
         var creator:HitCreator = new HitCreator();
         for(number = 1; number < 4; )
         {
            cerberus = new CerberusHeadComponent(Math.random() * 40);
            headEntity = EntityUtils.createSpatialEntity(this,super._hitContainer["head" + number]);
            headEntity.add(new Id("head" + number));
            _audioGroup.addAudioToEntity(headEntity);
            headEntity.add(new AudioRange(500,0.1,1));
            timeline = new Timeline();
            headEntity.add(timeline).add(new TimelineMaster());
            timelineClip = new TimelineClip();
            timelineClip.mc = super._hitContainer["head" + number];
            headEntity.add(timelineClip);
            TimelineUtils.parseMovieClip(timeline,timelineClip.mc);
            timelineClip.mc.gotoAndStop(1);
            display = headEntity.get(Display);
            clip = display.displayObject.getChildByName("neck");
            neckEntity = EntityUtils.createSpatialEntity(this,clip);
            cerberus.neckSpatial = neckEntity.get(Spatial);
            display = neckEntity.get(Display);
            clip = display.displayObject.getChildByName("blink");
            entity = EntityUtils.createSpatialEntity(this,clip);
            timeline = new Timeline();
            entity.add(timeline).add(new TimelineMaster());
            timelineClip = new TimelineClip();
            timelineClip.mc = clip;
            entity.add(timelineClip);
            TimelineUtils.parseMovieClip(timeline,timelineClip.mc);
            timelineClip.mc.gotoAndStop(1);
            cerberus.blinkTimeline = timeline;
            cerberus.blinkSpatial = entity.get(Spatial);
            clip = display.displayObject.getChildByName("hit");
            entity = EntityUtils.createSpatialEntity(this,clip);
            hazardHitData = new HazardHitData();
            hazardHitData.knockBackCoolDown = 0.75;
            hazardHitData.knockBackVelocity = new Point(400,400);
            hazardHitData.velocityByHitAngle = true;
            creator.makeHit(entity,"hazard",hazardHitData,this);
            cerberus.hit = entity;
            cerberus.hitDisplay = entity.get(Display);
            cerberus.hitDisplay.visible = false;
            clip = display.displayObject.getChildByName("faces");
            entity = EntityUtils.createSpatialEntity(this,clip);
            timeline = new Timeline();
            entity.add(timeline).add(new TimelineMaster());
            timelineClip = new TimelineClip();
            timelineClip.mc = clip;
            entity.add(timelineClip);
            cerberus.faceSpatial = entity.get(Spatial);
            cerberus.faceTimeline = timeline;
            TimelineUtils.parseMovieClip(timeline,timelineClip.mc);
            timelineClip.mc.gotoAndStop(1);
            for(zeeNumber = 1; zeeNumber < 11; )
            {
               snore = new CerberusSnoreComponent();
               clip = display.displayObject.getChildByName("faces").getChildByName("z" + zeeNumber);
               entity = EntityUtils.createSpatialEntity(this,clip);
               entity.add(new Id("snore" + (zeeNumber - 1) + "." + number)).add(new Tween());
               spatial = entity.get(Spatial);
               zeeDisplay = entity.get(Display);
               zeeDisplay.alpha = 0;
               snore.zeeStarterX = spatial.x;
               snore.zeeStarterY = spatial.y;
               snore.headNumber = number;
               snore.counter = zeeNumber * 20;
               entity.add(snore);
               zeeNumber++;
            }
            cerberus.rotation = Spatial(headEntity.get(Spatial)).rotation;
            headEntity.add(cerberus);
            number++;
         }
      }
   }
}

