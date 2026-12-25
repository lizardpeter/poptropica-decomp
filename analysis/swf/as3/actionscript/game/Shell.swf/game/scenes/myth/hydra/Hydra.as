package game.scenes.myth.hydra
{
   import ash.core.Entity;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.scene.HitCreator;
   import game.creators.ui.ToolTipCreator;
   import game.scenes.myth.hydra.components.HydraControlComponent;
   import game.scenes.myth.hydra.components.HydraHeadComponent;
   import game.scenes.myth.hydra.components.HydraNeckComponent;
   import game.scenes.myth.hydra.systems.HydraHeadSystem;
   import game.scenes.myth.shared.MythScene;
   import game.systems.ParticleSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.TimelineUtils;
   
   public class Hydra extends MythScene
   {
      
      private const WATER_DENSITY:Number = 1;
      
      private const PLAYER_WEIGHT:Number = 0.1;
      
      private const HYDRA_SCALE:String = "hydraScale";
      
      public var _hydraControlComponent:HydraControlComponent;
      
      public function Hydra()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/hydra/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
         _hydraControlComponent = new HydraControlComponent();
      }
      
      override public function loaded() : void
      {
         var entity:* = null;
         super.loaded();
         CharUtils.setScale(super.player,0.33);
         shellApi.eventTriggered.add(eventTriggers);
         if(!super.shellApi.checkEvent("hasItem_" + "hydraScale"))
         {
            setupHydraHeads();
         }
         else
         {
            _hydraControlComponent.defeated = true;
            setupHydraHeads(true);
         }
         var hydraSystem:HydraHeadSystem = new HydraHeadSystem(_hydraControlComponent);
         addSystem(new HydraHeadSystem(_hydraControlComponent),2);
         addSystem(new ParticleSystem(),2);
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var number:int = 0;
         var entity:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var _loc8_:String = event;
         if("hydra_defeated" === _loc8_)
         {
            if(!super.shellApi.checkEvent("hasItem_" + "hydraScale"))
            {
               entity = EntityUtils.createSpatialEntity(this,_hitContainer["scale"]);
               ToolTipCreator.addToEntity(entity);
               InteractionCreator.addToEntity(entity,["click"]);
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.removeAll();
               sceneInteraction.reached.add(getScale);
               entity.add(sceneInteraction).add(new Id("scale"));
            }
         }
      }
      
      private function getScale(char:Entity, scale:Entity) : void
      {
         super.shellApi.getItem("hydraScale",null,true);
         super.removeEntity(scale);
      }
      
      private function setupHydraHeads(dead:Boolean = false) : void
      {
         var display:Display = null;
         var entity:Entity = null;
         var hit:Entity = null;
         var headComponent:HydraHeadComponent = null;
         var number:int = 0;
         var timeline:Timeline = null;
         var timelineClip:* = null;
         var followTarget:* = null;
         var clip:MovieClip = null;
         var neckComponent:HydraNeckComponent = null;
         var hitCreator:HitCreator = new HitCreator();
         var angle:Number = -1.5707963267948966;
         var sequence:BitmapSequence = BitmapTimelineCreator.createSequence(_hitContainer["h0"]);
         for(number = 0; number < 5; )
         {
            hit = getEntityById("hit" + number);
            Sleep(hit.get(Sleep)).ignoreOffscreenSleep = true;
            headComponent = new HydraHeadComponent(hit,number);
            clip = MovieClip(super._hitContainer["t" + number]);
            angle += 3.141592653589793 / 10;
            if(number == 0 || number == 2)
            {
               neckComponent = new HydraNeckComponent(6,55,angle,3.141592653589793 * Math.random(),Math.random() * 10);
            }
            else
            {
               neckComponent = new HydraNeckComponent(5,35,angle,3.141592653589793 * Math.random(),Math.random());
            }
            neckComponent.anchor = super._hitContainer["t" + number];
            entity = EntityUtils.createSpatialEntity(this,super._hitContainer["b" + number]);
            entity.add(new FollowTarget(hit.get(Spatial)));
            display = entity.get(Display);
            display.alpha = 0;
            headComponent.hitDisplay = display;
            entity = super.getEntityById("h" + number);
            if(!PlatformUtils.inBrowser)
            {
               BitmapTimelineCreator.convertToBitmapTimeline(entity,_hitContainer["h" + number],true,sequence,1);
            }
            else
            {
               entity = TimelineUtils.convertClip(_hitContainer["h" + number],this,entity,null,false);
            }
            entity.remove(Sleep);
            timeline = entity.get(Timeline);
            timeline.reset(false);
            if(dead)
            {
               headComponent.state = "kill";
               timeline.gotoAndStop("dead");
            }
            headComponent.headTimeline = timeline;
            headComponent.headSpatial = entity.get(Spatial);
            headComponent.headNumber = number;
            _audioGroup.addAudioToEntity(hit);
            hit.add(headComponent).add(neckComponent).add(new AudioRange(600,0.1,2));
            hitCreator.addHitSoundsToEntity(hit,_audioGroup.audioData,shellApi);
            number++;
         }
      }
   }
}

