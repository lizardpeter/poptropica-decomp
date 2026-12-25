package game.scenes.prison.tower.popups
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.scenes.prison.PrisonEvents;
   import game.ui.popup.Popup;
   
   public class PaintingPopup extends Popup
   {
      
      private var _events:PrisonEvents;
      
      public var events:PrisonEvents;
      
      public function PaintingPopup(container:DisplayObjectContainer = null)
      {
         super(container);
         _events = new PrisonEvents();
         this.id = "PaintingPopup";
         this.groupPrefix = "scenes/prison/tower/popups/";
         this.screenAsset = "PaintingPopup.swf";
         this.pauseParent = true;
         this.darkenBackground = true;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         this.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.events = this.shellApi.islandEvents as PrisonEvents;
         this.setupContent();
         super.loadCloseButton();
      }
      
      private function setupContent() : void
      {
         var content:MovieClip = this.screen.content;
         content.x *= this.shellApi.viewportWidth / content.width / 2;
         content.y *= this.shellApi.viewportHeight / content.height / 2;
      }
   }
}

