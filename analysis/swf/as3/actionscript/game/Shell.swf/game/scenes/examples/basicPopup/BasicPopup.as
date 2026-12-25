package game.scenes.examples.basicPopup
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   
   public class BasicPopup extends PlatformerGameScene
   {
      
      public function BasicPopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/basicPopup/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         super.shellApi.eventTriggered.add(handleEventTriggered);
         var counter:Entity = new Entity();
         counter.add(new Display(super._hitContainer["counter"]));
         counter.add(new Id("counter"));
         super.addEntity(counter);
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "showPopup")
         {
            showPopup();
         }
      }
      
      private function showPopup() : void
      {
         var popup:ExamplePopup = super.addChildGroup(new ExamplePopup(super.overlayContainer)) as ExamplePopup;
         popup.id = "examplePopup";
         popup.ballReachedTarget.add(handleBallReachedTarget);
         popup.ready.addOnce(tracePopupEntity);
         popup.removed.addOnce(tracePopupEntity);
      }
      
      private function tracePopupEntity(popup:ExamplePopup) : void
      {
         var entity:Entity = popup.getEntityById("popupEntity");
         if(entity != null)
         {
            trace("Popup entity found : " + entity.get(Id).id);
         }
         else
         {
            trace("Popup entity null.");
         }
      }
      
      private function handleBallReachedTarget(totalTargetsReached:uint) : void
      {
         var counter:Entity = super.getEntityById("counter");
         var displayObject:DisplayObjectContainer = counter.get(Display).displayObject;
         displayObject["label"].text = totalTargetsReached;
      }
   }
}

