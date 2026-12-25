package game.scenes.time.mali2
{
   import ash.core.Entity;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Dialog;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   
   public class Mali2 extends PlatformerGameScene
   {
      
      public var tEvents:TimeEvents;
      
      private var timeButton:Entity;
      
      public function Mali2()
      {
         super();
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/mali2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         tEvents = shellApi.islandEvents as TimeEvents;
         super.shellApi.eventTriggered.add(handleEventTriggered);
         super.loaded();
         placeTimeDeviceButton();
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "maliDocs_openPuzzle")
         {
            showPuzzle();
         }
      }
      
      private function showPuzzle() : void
      {
         var popup:MaliDocs = super.addChildGroup(new MaliDocs(super.overlayContainer)) as MaliDocs;
         popup.id = "maliDocs";
         popup.complete.addOnce(Command.create(handleClosePuzzle,popup));
      }
      
      private function handleClosePuzzle(popup:MaliDocs) : void
      {
         popup.close();
         var char:Entity = super.getEntityById("char1");
         if(shellApi.checkEvent("gotItem_" + "declaration"))
         {
            (char.get(Dialog) as Dialog).sayById("docTalk6");
         }
         else
         {
            (char.get(Dialog) as Dialog).sayById("docTalk7");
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

