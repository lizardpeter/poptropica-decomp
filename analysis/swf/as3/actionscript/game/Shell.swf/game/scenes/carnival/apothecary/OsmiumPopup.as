package game.scenes.carnival.apothecary
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   import org.osflash.signals.Signal;
   
   public class OsmiumPopup extends Popup
   {
      
      private var _content:Entity;
      
      public var gotOsmium:Signal;
      
      public function OsmiumPopup(container:DisplayObjectContainer = null)
      {
         super(container);
         gotOsmium = new Signal();
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight - 150);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/carnival/apothecary/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["osmiumPopup.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("osmiumPopup.swf",true) as MovieClip;
         super.loadCloseButton();
         super.loaded();
         super.shellApi.triggerEvent("box");
         initEntities();
      }
      
      private function initEntities() : void
      {
         _content = ButtonCreator.createButtonEntity(super.screen.content,this,onContent);
         Timeline(_content.get(Timeline)).handleLabel("getOsmium",getOsmium,true);
         Timeline(_content.get(Timeline)).handleLabel("showOsmium",showOsmium,true);
         Timeline(_content.get(Timeline)).handleLabel("showCard",showCard,true);
      }
      
      private function showOsmium() : void
      {
         super.shellApi.triggerEvent("vial");
      }
      
      private function showCard() : void
      {
         super.shellApi.triggerEvent("card");
      }
      
      private function getOsmium() : void
      {
         gotOsmium.dispatch();
         this.close();
      }
      
      private function onContent($entity:*) : void
      {
         Timeline(_content.get(Timeline)).play();
      }
   }
}

