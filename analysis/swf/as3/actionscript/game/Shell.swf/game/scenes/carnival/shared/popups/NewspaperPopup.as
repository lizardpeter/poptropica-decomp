package game.scenes.carnival.shared.popups
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.ui.popup.Popup;
   import game.util.SceneUtil;
   
   public class NewspaperPopup extends Popup
   {
      
      public function NewspaperPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         SceneUtil.lockInput(this,false);
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "scenes/carnival/shared/popups/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array("newspaperPop.swf"));
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("newspaperPop.swf",true) as MovieClip;
         super.loadCloseButton();
         super.loaded();
      }
   }
}

