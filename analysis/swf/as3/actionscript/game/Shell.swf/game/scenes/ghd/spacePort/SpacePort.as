package game.scenes.ghd.spacePort
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.character.Character;
   import game.creators.entity.BitmapTimelineCreator;
   import game.scenes.ghd.GalacticHotDogEvents;
   import game.scenes.ghd.GalacticHotDogScene;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   
   public class SpacePort extends GalacticHotDogScene
   {
      
      public function SpacePort()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/ghd/spacePort/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.shellApi.setUserField("current_planet","SpacePort",this.shellApi.island,true);
         var ghdEvents:GalacticHotDogEvents = this.events as GalacticHotDogEvents;
         if(!this.shellApi.checkEvent("started"))
         {
            this.shellApi.completeEvent("started");
            SceneUtil.removeIslandParts(this);
         }
         correctAlienDialogPositioning();
         setupAnimations();
      }
      
      private function setupAnimations() : void
      {
         var bolt:Entity = null;
         var sign:Entity = null;
         var clip:MovieClip = _hitContainer["bolt"];
         bolt = EntityUtils.createMovingTimelineEntity(this,clip,null,true);
         if(PerformanceUtils.qualityLevel < 60)
         {
            bolt = BitmapTimelineCreator.convertToBitmapTimeline(bolt,null,true,null,PerformanceUtils.defaultBitmapQuality);
         }
         clip = _hitContainer["sign"];
         sign = EntityUtils.createMovingTimelineEntity(this,clip,null,true);
         if(PerformanceUtils.qualityLevel < 60)
         {
            sign = BitmapTimelineCreator.convertToBitmapTimeline(sign,null,true,null,PerformanceUtils.defaultBitmapQuality);
         }
      }
      
      private function correctAlienDialogPositioning() : void
      {
         var dialog:Dialog = null;
         var number:int = 0;
         var aliens:Vector.<Entity> = new <Entity>[getEntityById("alien1"),getEntityById("alien2"),getEntityById("alien4")];
         var positions:Vector.<Point> = new <Point>[new Point(0,0.5),new Point(0,1),new Point(0,0.5)];
         for(number = 0; number < aliens.length; )
         {
            dialog = aliens[number].get(Dialog);
            dialog.dialogPositionPercents = positions[number];
            Character(aliens[number].get(Character)).costumizable = false;
            number++;
         }
      }
   }
}

