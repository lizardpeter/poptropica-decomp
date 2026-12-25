package game.scenes.deepDive3.shared.groups
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Id;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.scenes.deepDive1.shared.SubScene;
   import game.systems.timeline.TimelineVariableSystem;
   import game.util.PerformanceUtils;
   
   public class LifeSupportGroup extends Group
   {
      
      private var _scene:SubScene;
      
      public function LifeSupportGroup(scene:SubScene)
      {
         super();
         _scene = scene;
      }
      
      override public function destroy() : void
      {
         _scene = null;
         super.destroy();
      }
      
      public function pipesOff(container:DisplayObjectContainer, pipeId:String = "lsPipe", startIndex:int = 1) : void
      {
         var clip:MovieClip = null;
         var i:int = startIndex;
         while(container[pipeId + i] != null)
         {
            clip = container[pipeId + i];
            clip.visible = false;
            clip.gotoAndStop(1);
            i++;
         }
      }
      
      public function pipesRemove(container:DisplayObjectContainer, pipeId:String = "lsPipe", startIndex:int = 1) : void
      {
         var i:int = startIndex;
         while(container[pipeId + i] != null)
         {
            container.removeChild(container[pipeId + i]);
            i++;
         }
      }
      
      public function activatePipes(container:DisplayObjectContainer, foregroundContainer:DisplayObjectContainer = null, pipeId:String = "lsPipe", startIndex:int = 1) : void
      {
         var pipeEntity:Entity = null;
         var clip:MovieClip = null;
         var bitmapSequence:BitmapSequence = null;
         var audio:Audio = null;
         var bitmapQuality:Number = PerformanceUtils.defaultBitmapQuality;
         _scene.addSystem(new TimelineVariableSystem());
         var frameRate:int = 16;
         var i:int = startIndex;
         while(container[pipeId + i] != null)
         {
            clip = container[pipeId + i];
            clip.visible = true;
            if(foregroundContainer != null)
            {
               foregroundContainer.addChild(clip);
            }
            if(bitmapSequence == null)
            {
               clip.gotoAndStop(1);
               pipeEntity = BitmapTimelineCreator.createBitmapTimeline(clip,true,true,null,bitmapQuality,frameRate);
               bitmapSequence = pipeEntity.get(BitmapSequence);
            }
            else
            {
               pipeEntity = BitmapTimelineCreator.createBitmapTimeline(clip,true,true,bitmapSequence,bitmapQuality,frameRate);
            }
            Timeline(pipeEntity.get(Timeline)).gotoAndPlay("on");
            pipeEntity.add(new Id(pipeId + i));
            audio = new Audio();
            audio.play("effects/biopipe_loop.mp3",true,["position","music"]);
            pipeEntity.add(audio);
            pipeEntity.add(new AudioRange(480,0.01,1.3,Quad.easeIn));
            _scene.addEntity(pipeEntity);
            i++;
         }
      }
   }
}

