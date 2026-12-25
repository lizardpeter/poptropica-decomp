package game.scenes.carnival.midwayEmpty
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import game.data.animation.entity.character.Grief;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carnival.CarnivalEvents;
   import game.util.CharUtils;
   
   public class MidwayEmpty extends PlatformerGameScene
   {
      
      private var _events:CarnivalEvents;
      
      private var sissy:Entity;
      
      private var bubby:Entity;
      
      public function MidwayEmpty()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carnival/midwayEmpty/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         _events = CarnivalEvents(events);
         shellApi.eventTriggered.add(handleEvents);
         sissy = getEntityById("sissy");
         bubby = getEntityById("bubby");
         super.loaded();
      }
      
      private function handleEvents(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "bubbyPose")
         {
            CharUtils.setAnim(bubby,Grief);
         }
         else if(event == "sissyPose")
         {
            CharUtils.setAnim(sissy,Grief);
         }
      }
   }
}

