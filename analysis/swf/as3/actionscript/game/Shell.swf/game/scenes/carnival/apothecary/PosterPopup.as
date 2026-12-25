package game.scenes.carnival.apothecary
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   
   public class PosterPopup extends Popup
   {
      
      public function PosterPopup(container:DisplayObjectContainer = null)
      {
         super(container);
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
         super.loadFiles(["posterPopup.swf"],false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("posterPopup.swf",true) as MovieClip;
         super.loadCloseButton();
         super.loaded();
      }
   }
}

