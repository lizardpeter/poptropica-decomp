package game.scenes.custom
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.scene.template.SFSceneGroup;
   import game.ui.popup.Popup;
   import game.util.TimelineUtils;
   
   public class AdAnimPopup extends Popup
   {
      
      private var _swfPath:String;
      
      public function AdAnimPopup(container:DisplayObjectContainer = null, swfPath:String = null)
      {
         _swfPath = swfPath;
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array(_swfPath));
      }
      
      override public function loaded() : void
      {
         var vTimeline:Entity = null;
         var sfSceneGroup:SFSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
         if(sfSceneGroup != null)
         {
            sfSceneGroup.emotes.getButton().get(Display).visible = false;
         }
         super.screen = MovieClip(super.getAsset(_swfPath,true));
         if(super.screen == null)
         {
            trace("Can\'t find popup: " + _swfPath);
         }
         else
         {
            vTimeline = TimelineUtils.convertClip(super.screen.content,this);
            TimelineUtils.onLabel(vTimeline,"ending",endpopup);
            super.screen.content.x = super.shellApi.viewportWidth / 2;
            super.screen.content.y = super.shellApi.viewportHeight / 2;
         }
         super.loaded();
      }
      
      private function endpopup() : void
      {
         var sfSceneGroup:SFSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
         if(sfSceneGroup != null)
         {
            sfSceneGroup.emotes.getButton().get(Display).visible = true;
         }
         super.endPopupAnim();
      }
   }
}

