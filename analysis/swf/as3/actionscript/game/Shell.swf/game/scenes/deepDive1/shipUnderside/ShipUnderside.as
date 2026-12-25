package game.scenes.deepDive1.shipUnderside
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.hit.Zone;
   import game.components.motion.FollowTarget;
   import game.components.motion.Proximity;
   import game.components.motion.RotateControl;
   import game.components.motion.TargetSpatial;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.scenes.deepDive1.shared.SubScene;
   import game.scenes.deepDive1.shared.components.Filmable;
   import game.scenes.deepDive1.shared.components.SubCamera;
   import game.systems.motion.ProximitySystem;
   import game.systems.motion.RotateToVelocitySystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import game.util.Utils;
   
   public class ShipUnderside extends SubScene
   {
      
      private var _seaDragon:Entity;
      
      private var _startedTutorial:Boolean = false;
      
      private var _doorReef:Entity;
      
      private var _notReadyToBeFilmable:Boolean;
      
      private var _pupilSeadragon:Entity;
      
      public function ShipUnderside()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/deepDive1/shipUnderside/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var zoneHitEntity:Entity = null;
         var zoneHit:Zone = null;
         super.loaded();
         var subCamera:SubCamera = super.shellApi.player.get(SubCamera);
         subCamera.angle = 120;
         subCamera.distanceMax = 400;
         subCamera.distanceMin = 0;
         var clip:MovieClip = super._hitContainer["seaDragon"];
         if(!PlatformUtils.inBrowser)
         {
            this.convertContainer(clip);
         }
         _seaDragon = EntityUtils.createMovingEntity(this,clip);
         TimelineUtils.convertClip(clip,null,_seaDragon,null,true);
         MotionUtils.addWaveMotion(_seaDragon,new WaveMotionData("y",7,0.1),this);
         addEyes(_seaDragon,EntityUtils.getDisplay(_seaDragon).displayObject["head"]["pupilContainer"]["pupil"]);
         if(!this.shellApi.checkEvent("tutorial_complete"))
         {
            zoneHitEntity = super.getEntityById("zoneSeaDragon");
            zoneHit = zoneHitEntity.get(Zone);
            zoneHit.entered.add(startSeaHorse);
            zoneHit.shapeHit = false;
            zoneHit.pointHit = true;
            _notReadyToBeFilmable = true;
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,sayIntro));
         }
         else
         {
            removeEntity(_seaDragon);
            _notReadyToBeFilmable = false;
         }
         setupBgFish();
         super.addSystem(new RotateToVelocitySystem(),10);
         super.addSystem(new ProximitySystem());
         super.addSystem(new BackgroundFishSystem());
      }
      
      private function setupBgFish() : void
      {
         var c:BackgroundFishDir = null;
         var i:uint = 0;
         var clip:MovieClip = null;
         var e:Entity = null;
         var spatial:Spatial = null;
         for(i = 1; i <= 19; )
         {
            clip = _hitContainer["sil" + i];
            e = new Entity();
            e = TimelineUtils.convertClip(clip,this,e);
            spatial = new Spatial();
            spatial.x = clip.x;
            spatial.y = clip.y;
            spatial.scale = Utils.randNumInRange(0.75,1.25);
            e.add(spatial);
            e.add(new Display(clip));
            e.add(new Id("j" + i));
            e.add(new SpatialOffset());
            c = new BackgroundFishDir();
            c.direction = Math.random() < 0.5 ? -1 : 1;
            if(c.direction < 1)
            {
               spatial.scaleX *= -1;
            }
            c.speed = Utils.randNumInRange(0.7,2);
            c.min = -100;
            c.max = 3300;
            e.add(c);
            e.add(new Sleep(false,true));
            MotionUtils.addWaveMotion(e,new WaveMotionData("y",100,0.01,"sin",i * 3.141592653589793 / 4),this);
            MotionUtils.addWaveMotion(e,new WaveMotionData("rotation",10,0.01,"sin",i * 3.141592653589793 / 4),this);
            super.addEntity(e);
            e.get(SpatialOffset).y = spatial.y;
            i++;
         }
      }
      
      public function sayIntro() : void
      {
         super.playerSay("subOperation");
      }
      
      private function startSeaHorse(zoneId:String, characterId:String) : void
      {
         var sp:Spatial = null;
         var fishSp:Spatial = null;
         var followTarget:FollowTarget = null;
         var proximity:Proximity = null;
         trace("[ShipUnderside] startSeaHorse");
         if(_startedTutorial)
         {
            return;
         }
         _startedTutorial = true;
         CharUtils.lockControls(this.shellApi.player,true,true);
         SceneUtil.lockInput(this,true);
         sp = shellApi.player.get(Spatial);
         fishSp = _seaDragon.get(Spatial);
         _seaDragon.add(new Sleep(false,true));
         followTarget = new FollowTarget();
         followTarget.target = sp;
         followTarget.rate = 0.02;
         followTarget.offset = new Point(-100,0);
         _seaDragon.add(followTarget);
         Timeline(_seaDragon.get(Timeline)).gotoAndPlay("swim");
         proximity = new Proximity(500,sp);
         proximity.entered.addOnce(onSeaDragonNearPlayer);
         _seaDragon.add(proximity);
      }
      
      private function onSeaDragonNearPlayer(e:Entity) : void
      {
         trace("[ShipUnderside] onSeahorseNearPlayer");
         super.playMessage("seaHorse");
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,sendSeahorseToYellowCoral));
      }
      
      private function sendSeahorseToYellowCoral() : void
      {
         _seaDragon.remove(FollowTarget);
         _seaDragon.remove(Proximity);
         var speed:Number = (2900 - _seaDragon.get(Spatial).x) / 2900 * 42;
         TweenUtils.entityTo(_seaDragon,Spatial,speed,{
            "x":2900,
            "y":1600,
            "onComplete":onSeaDragonReachedYellowCoral
         });
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,returnCameraToPlayer));
      }
      
      private function returnCameraToPlayer() : void
      {
         trace("[ShipUnderside] onSeaDragonReachedYellowCoral");
         CharUtils.lockControls(this.shellApi.player,false,false);
         SceneUtil.lockInput(this,false);
         var interaction:Interaction = InteractionCreator.addToEntity(_seaDragon,["up"]);
         interaction.up.add(onSeaDragonClick);
      }
      
      private function onSeaDragonClick(... p) : void
      {
         sendSeahorseToRedCoral();
      }
      
      private function onSeaDragonReachedYellowCoral() : void
      {
      }
      
      private function sendSeahorseToRedCoral(e:Entity = null) : void
      {
         trace("[ShipUnderside] onSeahorseNearPlayer2");
         Spatial(_seaDragon.get(Spatial)).scaleX = Spatial(_seaDragon.get(Spatial)).scaleX * -1;
         Spatial(_pupilSeadragon.get(Spatial)).scaleX = Spatial(_pupilSeadragon.get(Spatial)).scaleX * -1;
         EntityUtils.getDisplay(_seaDragon).displayObject["head"]["pupilContainer"].rotation = EntityUtils.getDisplay(_seaDragon).displayObject["head"]["pupilContainer"].rotation + 180;
         _seaDragon.remove(Tween);
         var sp:Spatial = _seaDragon.get(Spatial);
         var d:Number = Point.distance(new Point(sp.x,sp.y),new Point(450,1750));
         var t:Number = d / 1000 * 16;
         TweenUtils.entityTo(_seaDragon,Spatial,t,{
            "x":450,
            "y":1750
         });
         super.makeFilmable(_seaDragon,onFishFilmEvent,230,4,true);
      }
      
      private function onSeaDragonReachedRedCoral() : void
      {
         trace("[ShipUnderside] onSeaDragonReachedRedCoral");
      }
      
      private function onFishFilmEvent(entity:Entity) : void
      {
         var filmable:Filmable = entity.get(Filmable);
         trace("[ShipUnderside] onFishFilmedEvent.  filmable.state: " + filmable.state);
         switch(filmable.state)
         {
            case "film_range":
               super.playMessage("tooFar");
               break;
            case "film_block":
               super.playMessage("filmBlockSeaHorse");
               break;
            case "film_start":
               super.playMessage("filmStart");
               break;
            case "film_stop":
               super.playMessage("filmStop");
               break;
            case "film_complete":
               super.playMessage("filmCompleteSeaHorse",onFishCaptured);
               shellApi.triggerEvent("seadragon_captured",true);
               super.removeFilmable(_seaDragon);
               break;
            default:
               trace("invalid state: " + filmable.state);
         }
      }
      
      private function onFishCaptured() : void
      {
         trace("[ShipUnderside] setTutorialComplete");
         shellApi.completeEvent("tutorial_complete");
         shellApi.triggerEvent("tutorial_complete");
         TweenUtils.entityTo(_seaDragon,Spatial,37,{
            "x":100,
            "y":100
         });
         super.logFish("seadragon");
      }
      
      private function addEyes(fish:Entity, pupilMC:MovieClip) : void
      {
         _pupilSeadragon = new Entity();
         _pupilSeadragon.add(new Spatial(pupilMC.x,pupilMC.y));
         _pupilSeadragon.add(new Display(pupilMC));
         _pupilSeadragon.add(new Id("playerEye"));
         _pupilSeadragon.add(new TargetSpatial(this.shellApi.inputEntity.get(Spatial)));
         var rotateControl:RotateControl = new RotateControl();
         rotateControl.origin = fish.get(Spatial);
         rotateControl.targetInLocal = true;
         rotateControl.ease = 0.3;
         _pupilSeadragon.add(rotateControl);
         EntityUtils.addParentChild(_pupilSeadragon,fish);
         this.addEntity(_pupilSeadragon);
      }
   }
}

