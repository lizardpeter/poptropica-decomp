package game.scenes.virusHunter.joesCondo.classes
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.VariableTimeline;
   import game.data.ui.TransitionData;
   import game.scenes.mocktropica.cheeseInterior.systems.VariableTimelineSystem;
   import game.ui.popup.Popup;
   
   public class CutScenePopup extends Popup
   {
      
      public var cutSceneFileName:String;
      
      public var useCloseButton:Boolean = false;
      
      public var autoPlay:Boolean = true;
      
      public var autoClose:Boolean = true;
      
      private var control:Entity;
      
      public function CutScenePopup(fileName:String, groupPrefix:String, container:DisplayObjectContainer = null, callback:Function = null)
      {
         super(container);
         if(callback != null)
         {
            this.popupRemoved.addOnce(callback);
         }
         this.cutSceneFileName = fileName;
         this.groupPrefix = groupPrefix;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.init(container);
         this.load();
      }
      
      override public function load() : void
      {
         super.shellApi.loadFile(this.shellApi.assetPrefix + this.groupPrefix + this.cutSceneFileName,this.cutSceneLoaded);
      }
      
      private function cutSceneLoaded(clip:MovieClip) : void
      {
         if(this.getSystem(VariableTimelineSystem) == null)
         {
            this.addSystem(new VariableTimelineSystem(),4);
         }
         super.screen = clip;
         if(this.useCloseButton)
         {
            super.loadCloseButton();
         }
         var tl:VariableTimeline = new VariableTimeline(false);
         tl.onTimelineEnd.add(this.timelineEnded);
         this.control = new Entity().add(new Display(clip),Display).add(tl,VariableTimeline);
         this.addEntity(this.control);
         if(this.autoPlay)
         {
            this.play();
         }
         else
         {
            this.stop();
         }
         super.loaded();
      }
      
      public function play() : void
      {
         var tl:VariableTimeline = this.control.get(VariableTimeline) as VariableTimeline;
         tl.playing = true;
      }
      
      public function stop() : void
      {
         var tl:VariableTimeline = this.control.get(VariableTimeline) as VariableTimeline;
         tl.playing = false;
      }
      
      private function timelineEnded(controlEntity:Entity, tl:VariableTimeline) : void
      {
         tl.playing = false;
         if(this.autoClose)
         {
            this.close();
         }
      }
      
      override public function destroy() : void
      {
         var tl:VariableTimeline = null;
         if(this.control)
         {
            tl = this.control.get(VariableTimeline) as VariableTimeline;
            tl.onTimelineEnd.removeAll();
            this.removeEntity(this.control);
            this.control = null;
         }
         super.destroy();
      }
      
      public function getTimelineline() : VariableTimeline
      {
         return this.control.get(VariableTimeline) as VariableTimeline;
      }
   }
}

