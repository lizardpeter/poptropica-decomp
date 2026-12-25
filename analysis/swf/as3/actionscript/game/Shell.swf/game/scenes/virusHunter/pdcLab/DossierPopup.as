package game.scenes.virusHunter.pdcLab
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   
   public class DossierPopup extends Popup
   {
      
      public function DossierPopup(container:DisplayObjectContainer = null)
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
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/virusHunter/pdcLab/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array("dossierPopup.swf"));
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("dossierPopup.swf",true) as MovieClip;
         super.loadCloseButton();
         super.layout.centerUI(super.screen.content);
         this.centerWithinDimensions(this.screen.content);
         super.loaded();
      }
   }
}

