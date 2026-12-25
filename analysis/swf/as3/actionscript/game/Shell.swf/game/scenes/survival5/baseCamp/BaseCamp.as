package game.scenes.survival5.baseCamp
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.DepthChecker;
   import game.components.entity.Dialog;
   import game.components.entity.Hide;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.EntityIdList;
   import game.components.input.Input;
   import game.components.motion.Edge;
   import game.components.motion.Threshold;
   import game.components.motion.WaveMotion;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.scene.template.AudioGroup;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival2.shared.components.Hookable;
   import game.scenes.survival5.shared.Survival5Scene;
   import game.scenes.survival5.shared.whistle.ListenerData;
   import game.scenes.survival5.shared.whistle.WhistleListener;
   import game.scenes.survival5.underground.Underground;
   import game.systems.motion.WaveMotionSystem;
   import game.ui.elements.DialogPicturePopup;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class BaseCamp extends Survival5Scene
   {
      
      private static const SPARKLE:String = "Sparkle";
      
      private static const RANDOM:String = "random";
      
      private var _birdX:Number;
      
      private var _birdY:Number;
      
      public function BaseCamp()
      {
         super();
         whistleListeners.push(new ListenerData("dog",caughtByDog,375,new Rectangle(1450,500,1300,1100),4,1,new Point(1800,1230),new Point(2680,1150)),new ListenerData("buren",caughtByDog,375,new Rectangle(0,500,1150,1100),4,1,new Point(-100,1120),new Point(740,1180)));
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival5/baseCamp/";
         super.init(container);
      }
      
      override protected function addBaseSystems() : void
      {
         super.addSystem(new WaveMotionSystem());
         super.addBaseSystems();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addWoodPeckers();
         var threshold:Threshold = new Threshold("y",">");
         threshold.threshold = 1700;
         threshold.entered.addOnce(loadUnderground);
         player.add(threshold);
         player.add(new Hide());
         setUpWhistle();
      }
      
      private function addWoodPeckers() : void
      {
         var animatedHit:TriggerHit = null;
         var clip:MovieClip = null;
         var entity:Entity = null;
         var number:int = 0;
         var platformEntity:Entity = null;
         player.remove(DepthChecker);
         var audioGroup:AudioGroup = getGroupById("audioGroup") as AudioGroup;
         for(number = 1; number < 3; )
         {
            clip = _hitContainer["woody" + number];
            entity = EntityUtils.createSpatialEntity(this,clip);
            TimelineUtils.convertClip(_hitContainer["woody" + number],this,entity);
            audioGroup.addAudioToEntity(entity);
            number++;
         }
         _birdX = clip.x;
         _birdY = clip.y;
         for(number = 1; number < 3; )
         {
            platformEntity = getEntityById("woodyHit" + number);
            animatedHit = new TriggerHit(null);
            animatedHit.triggered = new Signal();
            switch(number - 1)
            {
               case 0:
                  entity = getEntityById("woody1");
                  break;
               default:
                  entity = getEntityById("woody2");
            }
            animatedHit.triggered.add(Command.create(disturbedWoodpecker,platformEntity,entity));
            platformEntity.add(animatedHit);
            number++;
         }
      }
      
      private function disturbedWoodpecker(platformEntity:Entity, bird:Entity) : void
      {
         var spatialAddition:SpatialAddition = null;
         var wave:WaveMotion = null;
         var waveData:WaveMotionData = null;
         var hunter:Entity = null;
         var destination:* = null;
         var input:Input = null;
         var audio:Audio = bird.get(Audio);
         var id:Id = platformEntity.get(Id);
         var timeline:Timeline = bird.get(Timeline);
         var spatial:Spatial = bird.get(Spatial);
         var targetX:Number = 350;
         var targetY:Number = 1075;
         if(timeline.currentIndex < timeline.getLabelIndex("noticed") || timeline.currentIndex > timeline.getLabelIndex("resetTrigger"))
         {
            wave = new WaveMotion();
            waveData = new WaveMotionData("y",8,0.2);
            spatial.y -= 10;
            wave.data.push(waveData);
            bird.add(wave);
            spatialAddition = bird.get(SpatialAddition);
            if(!spatialAddition)
            {
               spatialAddition = new SpatialAddition();
               bird.add(spatialAddition);
            }
            audio.playCurrentAction("random");
            timeline.gotoAndPlay("noticed");
            timeline.handleLabel("land",Command.create(bufferFrame,bird,platformEntity),false);
            if(id.id == "woodyHit1")
            {
               hunter = getEntityById("buren");
            }
            else
            {
               hunter = getEntityById("dog");
               targetX = 1940;
               targetY = 1160;
            }
            input = shellApi.inputEntity.get(Input);
            if(shellApi.checkEvent("island_incomplete") && !input.lockInput)
            {
               setPlayerCaught(false);
               SceneUtil.addTimedEvent(this,new TimedEvent(1,1,Command.create(moveInHunter,hunter,targetX,targetY)));
            }
         }
      }
      
      private function moveInHunter(hunter:Entity, targetX:Number, targetY:Number) : void
      {
         var whistleListener:WhistleListener = null;
         var motionControl:CharacterMotionControl = null;
         SceneUtil.setCameraTarget(this,hunter);
         whistleListener = hunter.get(WhistleListener);
         whistleListener.inspecting = true;
         motionControl = hunter.get(CharacterMotionControl);
         motionControl.maxVelocityX = 400;
         setSpotState(hunter);
         CharUtils.moveToTarget(hunter,targetX,targetY,false,caughtInTree);
      }
      
      private function caughtInTree(hunter:Entity) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,caughtByBirds));
      }
      
      private function caughtByBirds() : void
      {
         SceneUtil.lockInput(this,false);
         var failPopup:DialogPicturePopup = new DialogPicturePopup(overlayContainer);
         failPopup.updateText("You were caught! You\'ll need to be more careful.","Try Again");
         failPopup.configData("dogPopup.swf","scenes/survival5/shared/");
         failPopup.popupRemoved.addOnce(reloadScene);
         addChildGroup(failPopup);
      }
      
      private function bufferFrame(bird:Entity, platformEntity:Entity) : void
      {
         var spatialAddition:SpatialAddition = null;
         var spatial:Spatial = null;
         var audio:Audio = null;
         var timeline:Timeline = bird.get(Timeline);
         var id:Id = bird.get(Id);
         var entityList:EntityIdList = platformEntity.get(EntityIdList);
         if(entityList.entities.length > 0)
         {
            timeline.handleLabel("land",Command.create(resetBirdAnimation,bird,platformEntity));
         }
         else
         {
            spatialAddition = bird.get(SpatialAddition);
            spatialAddition.y = 0;
            spatial = bird.get(Spatial);
            if(id.id == "woody1")
            {
               spatial.y = 854.75;
            }
            else
            {
               spatial.y = 763.7;
            }
            audio = bird.get(Audio);
            audio.stopAll("effects");
            bird.remove(WaveMotion);
         }
      }
      
      private function resetBirdAnimation(bird:Entity, platformEntity:Entity) : void
      {
         var timeline:Timeline = bird.get(Timeline);
         timeline.gotoAndPlay("triggerLoop");
         timeline.handleLabel("checkLand",Command.create(bufferFrame,bird,platformEntity));
      }
      
      private function setUpWhistle() : void
      {
         var whistle:Entity = null;
         var spatial:Spatial = null;
         var hookable:Hookable = null;
         var interaction:Interaction = null;
         var glint:Entity = null;
         var clip:MovieClip = _hitContainer["whistle"];
         if(!shellApi.checkEvent("gotItem_" + "whistle"))
         {
            whistle = EntityUtils.createSpatialEntity(this,clip);
            whistle.add(new Id("whistle"));
            whistle.add(new Edge(clip.x,clip.y,clip.width,clip.height));
            spatial = whistle.get(Spatial);
            hookable = new Hookable();
            InteractionCreator.addToEntity(whistle,["click"]);
            interaction = whistle.get(Interaction);
            interaction.click.add(tooRisky);
            hookable.bait = "any";
            hookable.remove = true;
            hookable.reeled.add(getWhistle);
            hookable.reeling.add(hookedWhistle);
            whistle.add(hookable).add(new Motion());
            ToolTipCreator.addToEntity(whistle);
            clip = _hitContainer["whistle" + "Sparkle"];
            glint = EntityUtils.createSpatialEntity(this,clip);
            TimelineUtils.convertClip(clip,this,glint);
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["whistle"]);
            _hitContainer.removeChild(_hitContainer["whistle" + "Sparkle"]);
         }
      }
      
      private function tooRisky(whistle:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("too_risky");
      }
      
      private function hookedWhistle(hookableEntity:Entity, hookEntity:Entity) : void
      {
         var spatial:Spatial = hookableEntity.get(Spatial);
         var hookSpatial:Spatial = hookEntity.get(Spatial);
         var edge:Edge = hookableEntity.get(Edge);
         spatial.x = hookSpatial.x + edge.rectangle.width * 0.5;
         SceneUtil.lockInput(this);
         removeEntity(getEntityById("whistle" + "Sparkle"));
      }
      
      private function getWhistle(hookableEntity:Entity, hookEntity:Entity) : void
      {
         SceneUtil.lockInput(this,false);
         shellApi.getItem("whistle",null,true);
      }
      
      private function loadUnderground() : void
      {
         shellApi.loadScene(Underground);
      }
   }
}

