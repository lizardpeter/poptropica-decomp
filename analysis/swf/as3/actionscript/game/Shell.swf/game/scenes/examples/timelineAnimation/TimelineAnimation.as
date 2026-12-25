package game.scenes.examples.timelineAnimation
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.components.timeline.TimelineMaster;
   import game.scene.template.PlatformerGameScene;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.systems.timeline.TimelineVariableSystem;
   import game.util.TimelineUtils;
   
   public class TimelineAnimation extends PlatformerGameScene
   {
      
      public function TimelineAnimation()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/timelineAnimation/";
         super.init(container);
      }
      
      override public function loaded() : void
      {
         super.loaded();
         super.addSystem(new TimelineControlSystem());
         super.addSystem(new TimelineClipSystem());
         super.addSystem(new TimelineVariableSystem());
         timelineAnimationExample();
         variablePlaybackSpeedExample();
      }
      
      private function timelineAnimationExample() : void
      {
         var testClip:MovieClip = super._hitContainer["ball1"] as MovieClip;
         var myEntity:Entity = new Entity();
         this.addEntity(myEntity);
         var timeline:Timeline = new Timeline();
         myEntity.add(timeline);
         var timelineMaster:TimelineMaster = new TimelineMaster();
         myEntity.add(timelineMaster);
         var timelineClip:TimelineClip = new TimelineClip();
         timelineClip.mc = testClip;
         myEntity.add(timelineClip);
         TimelineUtils.parseMovieClip(timeline,timelineClip.mc);
         timelineClip.mc.gotoAndStop(1);
         timeline.reset();
         var testClip2:MovieClip = super._hitContainer["ball2"] as MovieClip;
         var myEasyEntity:Entity = TimelineUtils.convertClip(testClip2,this);
      }
      
      private function variablePlaybackSpeedExample() : void
      {
         var ball:MovieClip = null;
         ball = super._hitContainer["ball3"] as MovieClip;
         var fewerFrames:Entity = TimelineUtils.convertClip(ball,this,null,null,true,64);
         ball = super._hitContainer["ball4"] as MovieClip;
         var standardFrames:Entity = TimelineUtils.convertClip(ball,this,null,null,true,32);
         ball = super._hitContainer["ball5"] as MovieClip;
         var animateOnHalves:Entity = TimelineUtils.convertClip(ball,this,null,null,true,16);
         ball = super._hitContainer["ball6"] as MovieClip;
         var animateOnTwos:Entity = TimelineUtils.convertClip(ball,this,null,null,true,64);
      }
   }
}

