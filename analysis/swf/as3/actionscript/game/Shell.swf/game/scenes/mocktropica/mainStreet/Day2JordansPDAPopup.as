package game.scenes.mocktropica.mainStreet
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   
   public class Day2JordansPDAPopup extends Popup
   {
      
      public function Day2JordansPDAPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         transitionIn = new TransitionData();
         transitionIn.duration = 0.625;
         transitionIn.startPos = new Point(0,-shellApi.viewportHeight);
         transitionOut = transitionIn.duplicateSwitch();
         darkenBackground = true;
         groupPrefix = "scenes/mocktropica/mainStreet/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         shellApi.fileLoadComplete.addOnce(loaded);
         loadFiles(["Day2JordansPDA.swf"]);
      }
      
      override public function loaded() : void
      {
         screen = getAsset("Day2JordansPDA.swf",true) as MovieClip;
         this.centerWithinDimensions(this.screen.content);
         this.layout.centerUI(super.screen.content);
         this.loadCloseButton();
         this.closeClicked.add(handleClose);
         super.loaded();
      }
      
      private function handleClose(... p) : void
      {
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

