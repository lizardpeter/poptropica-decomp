package game.scenes.ghd.shared
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.hit.EntityIdList;
   import game.components.motion.FollowTarget;
   import game.components.motion.Threshold;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.scene.HitCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.WaveMotionData;
   import game.scene.template.AudioGroup;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class PrehistoricGroup extends Group
   {
      
      private const WASP:String = "wasp";
      
      private const BABY:String = "baby";
      
      private const MOMA:String = "moma";
      
      private const BODY:String = "Body";
      
      private const HEAD:String = "Head";
      
      private const EGG:String = "egg";
      
      private const CRACKED_EGG:String = "crackedEgg";
      
      private const NEST:String = "nest";
      
      private const DACTYL:String = "dactyl";
      
      private const ART:String = "Art";
      
      private const TRIGGER:String = "trigger";
      
      private var player:Entity;
      
      public function PrehistoricGroup()
      {
         super();
      }
      
      public function createDactyls(group:Group, container:DisplayObjectContainer, nestHandler:Function = null) : void
      {
         var dactylHead:Entity = null;
         var dactylBody:Entity = null;
         var headTimeline:Timeline = null;
         var bodyTimeline:Timeline = null;
         var sleep:Sleep = null;
         var audio:Audio = null;
         var clip:MovieClip = null;
         var dactyl:Entity = null;
         var dactylArt:Entity = null;
         var display:Display = null;
         var motion:Motion = null;
         var movingHitData:* = null;
         var number:int = 0;
         var position:Point = null;
         var spatial:Spatial = null;
         var threshold:Threshold = null;
         var timeline:* = null;
         var wasp:Entity = null;
         var waveMotion:WaveMotion = null;
         var waveMotionData:WaveMotionData = null;
         var triggerHit:TriggerHit = null;
         var dactylSequence:BitmapSequence = null;
         var clickHit:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         group.addSystem(new WaveMotionSystem());
         group.addSystem(new ThresholdSystem());
         group.addSystem(new TriggerHitSystem());
         var creator:HitCreator = new HitCreator();
         clip = container["dactyl" + "Head"];
         clip.gotoAndStop(1);
         var headSequence:BitmapSequence = BitmapTimelineCreator.createSequence(clip,true,PerformanceUtils.defaultBitmapQuality);
         clip = container["dactyl" + "Body"];
         clip.gotoAndStop(1);
         var bodySequence:BitmapSequence = BitmapTimelineCreator.createSequence(clip,true,PerformanceUtils.defaultBitmapQuality);
         clip = container["wasp1"];
         clip.gotoAndStop(1);
         var waspSequence:BitmapSequence = BitmapTimelineCreator.createSequence(clip,this,PerformanceUtils.defaultBitmapQuality);
         var audioGroup:AudioGroup = group.getGroupById("audioGroup") as AudioGroup;
         number = 1;
         while(container["dactyl" + number + "Art"])
         {
            dactyl = group.getEntityById("dactyl" + number);
            spatial = dactyl.get(Spatial);
            display = dactyl.get(Display);
            display.alpha = 0;
            motion = dactyl.get(Motion);
            clip = container["dactyl" + number + "Art"];
            dactylHead = BitmapTimelineCreator.createBitmapTimeline(clip.head,true,false,headSequence,PerformanceUtils.defaultBitmapQuality);
            headTimeline = dactylHead.get(Timeline);
            headTimeline.gotoAndStop("closed");
            group.addEntity(dactylHead);
            dactylBody = BitmapTimelineCreator.createBitmapTimeline(clip.body,true,false,bodySequence,PerformanceUtils.defaultBitmapQuality);
            bodyTimeline = dactylBody.get(Timeline);
            bodyTimeline.playing = true;
            bodyTimeline.handleLabel("fly",Command.create(flapWing,dactyl),false);
            group.addEntity(dactylBody);
            clip.head.visible = false;
            clip.body.visible = false;
            dactylArt = EntityUtils.createSpatialEntity(group,clip);
            dactylArt.add(new Id(clip.name));
            TimelineUtils.convertClip(clip,group,dactylArt,null,false);
            sleep = dactylArt.get(Sleep);
            sleep.sleeping = false;
            sleep.ignoreOffscreenSleep = true;
            dactylArt.add(new FollowTarget(spatial));
            display = dactylHead.get(Display);
            display.moveToFront();
            if(group.shellApi.sceneName.indexOf("1") > -1)
            {
               switch(number - 1)
               {
                  case 0:
                     motion.velocity.x = 300;
                     position = new Point(-400,spatial.y);
                     threshold = new Threshold("x",">");
                     threshold.threshold = 3000;
                     spatial.scaleX *= -1;
                     spatial = dactylArt.get(Spatial);
                     spatial.scaleX = spatial.scaleX * -1;
                     break;
                  case 1:
                     motion.velocity.x = -300;
                     position = new Point(3000,spatial.y);
                     threshold = new Threshold("x","<");
                     threshold.threshold = -400;
               }
            }
            else if(number == 5)
            {
               motion.velocity.x = 250;
               motion.velocity.y = -60;
               threshold = new Threshold("x",">");
               threshold.threshold = 2380;
               spatial.scaleX *= -1;
               position = new Point(-220,spatial.y);
               spatial = dactylArt.get(Spatial);
               spatial.scaleX = spatial.scaleX * -1;
            }
            else if(number % 2 == 0)
            {
               motion.velocity.x = 300;
               threshold = new Threshold("x",">");
               threshold.threshold = 2380;
               spatial.scaleX *= -1;
               position = new Point(-220,spatial.y);
               spatial = dactylArt.get(Spatial);
               spatial.scaleX = spatial.scaleX * -1;
            }
            else
            {
               motion.velocity.x = -300;
               threshold = new Threshold("x","<");
               threshold.threshold = -220;
               position = new Point(2380,spatial.y);
               spatial = dactylArt.get(Spatial);
            }
            dactyl.add(threshold);
            threshold.entered.add(Command.create(repositionDactyl,dactyl,position));
            creator.addHitSoundsToEntity(dactyl,audioGroup.audioData,shellApi);
            audioGroup.addAudioToEntity(dactyl);
            dactyl.add(new AudioRange(600));
            audio = dactyl.get(Audio);
            audio.playCurrentAction("trigger");
            triggerHit = new TriggerHit(headTimeline);
            triggerHit.triggered = new Signal();
            dactyl.add(new EntityIdList());
            dactyl.add(triggerHit);
            number++;
         }
         if(Boolean(nestHandler))
         {
            DisplayUtils.convertToBitmapSprite(container["egg"],null,PerformanceUtils.defaultBitmapQuality);
            DisplayUtils.convertToBitmapSprite(container["crackedEgg"],null,PerformanceUtils.defaultBitmapQuality);
            DisplayUtils.convertToBitmapSprite(container["nest"],null,PerformanceUtils.defaultBitmapQuality);
            clip = container["baby"];
            clip.gotoAndStop(1);
            dactyl = EntityUtils.createSpatialEntity(group,clip,container);
            dactylSequence = BitmapTimelineCreator.createSequence(clip,true,PerformanceUtils.defaultBitmapQuality);
            BitmapTimelineCreator.convertToBitmapTimeline(dactyl,clip,true,dactylSequence,PerformanceUtils.defaultBitmapQuality);
            dactyl.add(new Id("baby"));
            Timeline(dactyl.get(Timeline)).playing = true;
            audioGroup.addAudioToEntity(dactyl);
            clip = container["moma"];
            clip.gotoAndStop(1);
            dactyl = EntityUtils.createSpatialEntity(group,clip,container);
            dactylSequence = BitmapTimelineCreator.createSequence(clip,true,PerformanceUtils.defaultBitmapQuality);
            dactyl = BitmapTimelineCreator.convertToBitmapTimeline(dactyl,clip,true,dactylSequence,PerformanceUtils.defaultBitmapQuality);
            dactyl.add(new Id("moma"));
            Timeline(dactyl.get(Timeline)).playing = true;
            clickHit = EntityUtils.createSpatialEntity(group,container["actionClip"]);
            clickHit.add(new Id("actionClip"));
            InteractionCreator.addToEntity(clickHit,["click"]);
            ToolTipCreator.addToEntity(clickHit);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.reached.add(nestHandler);
            clickHit.add(sceneInteraction);
         }
         number = 1;
         while(container["wasp" + number])
         {
            clip = container["wasp" + number];
            wasp = EntityUtils.createSpatialEntity(group,clip,container);
            BitmapTimelineCreator.convertToBitmapTimeline(wasp,clip,true,waspSequence);
            Timeline(wasp.get(Timeline)).playing = true;
            wasp.add(new Id("wasp" + number));
            waveMotion = new WaveMotion();
            waveMotionData = new WaveMotionData("y",18,0.1);
            waveMotion.data.push(waveMotionData);
            waveMotionData = new WaveMotionData("x",15,0.3);
            waveMotion.data.push(waveMotionData);
            wasp.add(waveMotion).add(new SpatialAddition());
            audioGroup.addAudioToEntity(wasp);
            wasp.add(new AudioRange(600));
            audio = wasp.get(Audio);
            audio.playCurrentAction("trigger");
            number++;
         }
      }
      
      private function flapWing(dactyl:Entity) : void
      {
         var audio:Audio = dactyl.get(Audio);
         audio.playCurrentAction("trigger");
      }
      
      private function repositionDactyl(dactyl:Entity, position:Point) : void
      {
         var spatial:Spatial = dactyl.get(Spatial);
         spatial.x = position.x;
         spatial.y = position.y;
      }
   }
}

