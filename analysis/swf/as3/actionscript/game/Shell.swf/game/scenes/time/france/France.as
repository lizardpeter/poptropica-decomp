package game.scenes.time.france
{
   import ash.core.Entity;
   import engine.components.Interaction;
   import engine.creators.InteractionCreator;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.util.EntityUtils;
   
   public class France extends PlatformerGameScene
   {
      
      private static const NUM_SIGNS:Number = 2;
      
      private var timeButton:Entity;
      
      private var _events:TimeEvents;
      
      public function France()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/france/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var _transportGroup:TransportGroup = null;
         super.loaded();
         placeTimeDeviceButton();
         setupFrenchTranslations();
         _events = TimeEvents(events);
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player,true,0.1);
         }
      }
      
      private function setupFrenchTranslations() : void
      {
         var i:int = 0;
         var sign:Entity = null;
         var interaction:Interaction = null;
         for(i = 1; i <= 2; )
         {
            sign = EntityUtils.createSpatialEntity(this,super._hitContainer["sign" + i]);
            BitmapTimelineCreator.convertToBitmapTimeline(sign);
            sign.get(Timeline).gotoAndStop("french");
            interaction = InteractionCreator.addToEntity(sign,["click"],super._hitContainer["sign" + i]);
            interaction.click.add(toggleSignTrans);
            ToolTipCreator.addUIRollover(sign,"click");
            i++;
         }
      }
      
      private function toggleSignTrans(sign:Entity) : void
      {
         var timeline:Timeline = sign.get(Timeline);
         if(timeline.currentIndex == 0)
         {
            timeline.gotoAndStop("english");
         }
         else
         {
            timeline.gotoAndStop("french");
         }
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

