package game.scenes.poptropolis.diving.ui
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.UIView;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class DivingRoutine extends UIView
   {
      
      public var routineDisplayComplete:Signal = new Signal();
      
      public var arrowComplete:Signal = new Signal();
      
      private var _routine:Entity;
      
      private var _routineClip:MovieClip;
      
      private var _arrowsClip:MovieClip;
      
      private var _arrows:Vector.<Entity>;
      
      private var _currentArrow:Entity;
      
      private const MAX_ARROWS:int = 4;
      
      public function DivingRoutine(container:DisplayObjectContainer = null)
      {
         super(container);
         super.id = "divingRoutine";
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/poptropolis/diving/";
         super.screenAsset = "routine_hud.swf";
         super.init(container);
         super.load();
      }
      
      override public function loaded() : void
      {
         var arrowClip:MovieClip = null;
         var i:int = 0;
         super.loaded();
         _routineClip = super.screen.content;
         _arrowsClip = _routineClip.arrows;
         _routine = EntityUtils.createMovingEntity(this,_routineClip);
         _routine.add(new Tween());
         Display(_routine.get(Display)).visible = false;
         _arrows = new Vector.<Entity>();
         for(i = 0; i < 4; )
         {
            arrowClip = _arrowsClip["a" + i];
            _arrows.push(EntityUtils.createSpatialEntity(this,arrowClip));
            TimelineUtils.convertClip(arrowClip,this,_arrows[i],null,false);
            i++;
         }
      }
      
      public function resetRoutine(difficultyLevel:int, currentRoutine:Vector.<int>) : void
      {
         var arrow:Entity = null;
         var spatial:Spatial = null;
         var routineDirection:int = 0;
         var j:int = 0;
         var display:Display = _routine.get(Display);
         display.visible = false;
         difficultyLevel += 2;
         for(j = 0; j < 4; )
         {
            arrow = _arrows[j];
            if(j < difficultyLevel)
            {
               Display(arrow.get(Display)).visible = true;
               spatial = arrow.get(Spatial);
               routineDirection = currentRoutine[j];
               if(routineDirection > 0 && spatial.scaleX > 0 || routineDirection < 0 && spatial.scaleX < 0)
               {
                  spatial.scaleX *= -1;
               }
               Timeline(arrow.get(Timeline)).reset(false);
            }
            else
            {
               Display(arrow.get(Display)).visible = false;
            }
            j++;
         }
         _arrowsClip.x = _arrowsClip.width * (difficultyLevel / 4) * -0.5;
         spatial = _routine.get(Spatial);
         spatial.x = super.shellApi.viewportWidth / 2;
         spatial.y = super.shellApi.viewportHeight / 2;
         spatial.scale = 3;
      }
      
      public function fadeIn() : void
      {
         var display:Display = _routine.get(Display);
         display.visible = true;
         display.alpha = 0;
         var tween:Tween = _routine.get(Tween);
         tween.to(display,0.5,{"alpha":1});
         SceneUtil.addTimedEvent(super.parent,new TimedEvent(3,1,animateOutRoutine));
      }
      
      private function animateOutRoutine() : void
      {
         var spatial:Spatial = _routine.get(Spatial);
         var tween:Tween = _routine.get(Tween);
         var smallerScale:Number = 1.5;
         var buffer:int = 10;
         var xPos:int = spatial.width * smallerScale / spatial.scale / 2 + buffer;
         var yPos:int = super.shellApi.viewportHeight - spatial.height * smallerScale / spatial.scale / 2 - buffer;
         tween.to(spatial,0.5,{
            "x":xPos,
            "y":yPos,
            "scale":smallerScale,
            "onComplete":onRoutineDisplayComplete
         });
      }
      
      public function setCurrentArrow(arrowIndex:int) : void
      {
         _currentArrow = _arrows[arrowIndex];
         var timeline:Timeline = _currentArrow.get(Timeline);
         timeline.handleLabel("end",onArrowComplete);
      }
      
      public function fillCurrentArrow(isFilling:Boolean) : void
      {
         var timeline:Timeline = _currentArrow.get(Timeline);
         timeline.playing = isFilling;
      }
      
      private function onArrowComplete() : void
      {
         arrowComplete.dispatch();
      }
      
      private function onRoutineDisplayComplete() : void
      {
         routineDisplayComplete.dispatch();
      }
      
      public function fadeOut() : void
      {
         var display:Display = _routine.get(Display);
         var tween:Tween = _routine.get(Tween);
         tween.to(display,0.5,{"alpha":0});
      }
   }
}

