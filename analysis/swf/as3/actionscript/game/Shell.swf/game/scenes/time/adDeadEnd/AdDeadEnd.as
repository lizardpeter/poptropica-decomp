package game.scenes.time.adDeadEnd
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   
   public class AdDeadEnd extends PlatformerGameScene
   {
      
      private var timeButton:Entity;
      
      public function AdDeadEnd()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/adDeadEnd/";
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
         var _events:TimeEvents = super.events as TimeEvents;
         placeTimeDeviceButton();
         if(super.shellApi.checkEvent("teleport"))
         {
            Display(player.get(Display)).alpha = 0;
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player);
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

