package game.scenes.deepDive3.shared
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.systems.TweenSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Children;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.scenes.deepDive1.shared.SubScene;
   import game.scenes.deepDive3.shared.components.Drone;
   import game.scenes.deepDive3.shared.creators.DroneCreator;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class DroneGroup extends Group
   {
      
      public var drones:Vector.<Entity> = new Vector.<Entity>();
      
      public var dronesCreated:Signal = new Signal(int);
      
      public var scanEffect:Entity;
      
      private var _container:DisplayObjectContainer;
      
      private var _scene:SubScene;
      
      private var _dronesToMake:int = 0;
      
      public function DroneGroup(scene:SubScene, container:DisplayObjectContainer)
      {
         super();
         _container = container;
         _scene = scene;
      }
      
      override public function added() : void
      {
         super.addSystem(new WaveMotionSystem(),10);
         super.addSystem(new FollowTargetSystem(),10);
         super.addSystem(new WaveMotionSystem(),10);
         super.addSystem(new TweenSystem(),10);
      }
      
      public function makeDrone(clip:DisplayObjectContainer, initialState:String = "idle", spawnAt:Spatial = null) : Entity
      {
         var drone:Entity = DroneCreator.create(clip,_container,this,initialState,spawnAt);
         drones.push(drone);
         if(PerformanceUtils.qualityLevel > 60)
         {
            if(scanEffect == null)
            {
               this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/deepDive3/shared/drone_scan.swf",makeScanEffect);
            }
            Drone(drone.get(Drone)).scanPlayer.add(scanPlayerEffect);
         }
         if(drones.length == _dronesToMake)
         {
            dronesCreated.dispatch(_dronesToMake);
         }
         return drone;
      }
      
      private function scanPlayerEffect() : void
      {
         var timelineEntity:Entity = null;
         if(scanEffect)
         {
            timelineEntity = Children(scanEffect.get(Children)).children[0];
            Timeline(timelineEntity.get(Timeline)).gotoAndPlay("scan");
            _scene.shellApi.triggerEvent("alienScan");
         }
      }
      
      private function makeScanEffect(clip:DisplayObjectContainer) : void
      {
         scanEffect = EntityUtils.createSpatialEntity(this,clip,_container);
         TimelineUtils.convertClip(clip as MovieClip,this,null,scanEffect,true);
         scanEffect.add(new Id("scanEffect"));
         scanEffect.add(new FollowTarget(_scene.shellApi.player.get(Spatial)));
      }
      
      public function createSceneDrones(number:int = 1, spawnSpatials:Vector.<Spatial> = null, initialState:String = "neander") : void
      {
         var c:int = 0;
         for(c = 1; c <= number; )
         {
            _dronesToMake++;
            if(spawnSpatials != null)
            {
               this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/deepDive3/shared/drone.swf",Command.create(makeDrone,initialState,spawnSpatials[c - 1]));
            }
            else
            {
               this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/deepDive3/shared/drone.swf",Command.create(makeDrone,initialState));
            }
            c++;
         }
         if(PerformanceUtils.qualityLevel > 60)
         {
            this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/deepDive3/shared/drone_scan.swf",makeScanEffect);
         }
      }
      
      public function setNeanderSpatials(spatials:Vector.<Spatial>) : void
      {
         var c:int = 0;
         for(c = 0; c < drones.length; )
         {
            Drone(drones[c].get(Drone)).neanderSpatials = spatials;
            c++;
         }
      }
   }
}

