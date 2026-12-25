package game.scenes.ghd.common
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.scenes.ghd.GalacticHotDogScene;
   import game.systems.timeline.BitmapSequenceSystem;
   
   public class Common extends GalacticHotDogScene
   {
      
      public function Common()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/ghd/common/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.addSystem(new BitmapSequenceSystem());
         setupDomes();
         setupMonitors();
         setupTVs();
      }
      
      private function setupTVs() : void
      {
         var entity:Entity = null;
         entity = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["tv1"],true,true);
         Timeline(entity.get(Timeline)).play();
         this.addEntity(entity);
         entity = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["tv2"],true,true);
         Timeline(entity.get(Timeline)).play();
         this.addEntity(entity);
      }
      
      private function setupMonitors() : void
      {
         var entity:Entity = null;
         var sequence:BitmapSequence = BitmapTimelineCreator.createSequence(this._hitContainer["monitor1"]);
         entity = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["monitor1"],true,true);
         Timeline(entity.get(Timeline)).play();
         this.addEntity(entity);
         entity = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["monitor2"],true,true);
         Timeline(entity.get(Timeline)).play();
         this.addEntity(entity);
      }
      
      private function setupDomes() : void
      {
         var entity:Entity = null;
         var sequence:BitmapSequence = BitmapTimelineCreator.createSequence(this._hitContainer["dome1"]);
         entity = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["dome1"],true,true);
         Timeline(entity.get(Timeline)).play();
         this.addEntity(entity);
         entity = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["dome2"],true,true);
         Timeline(entity.get(Timeline)).play();
         this.addEntity(entity);
      }
   }
}

