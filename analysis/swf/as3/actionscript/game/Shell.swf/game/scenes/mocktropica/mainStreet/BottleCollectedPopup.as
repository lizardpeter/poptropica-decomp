package game.scenes.mocktropica.mainStreet
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.TimedEvent;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   import game.util.SceneUtil;
   
   public class BottleCollectedPopup extends Popup
   {
      
      public function BottleCollectedPopup(container:DisplayObjectContainer = null)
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
         loadFiles(["bottleCollectedPopup.swf"]);
      }
      
      override public function loaded() : void
      {
         screen = getAsset("bottleCollectedPopup.swf",true) as MovieClip;
         this.centerWithinDimensions(this.screen.content);
         this.layout.centerUI(super.screen.content);
         super.loaded();
         SceneUtil.addTimedEvent(this,new TimedEvent(4,1,timeToClose,true));
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      protected function timeToClose(... args) : void
      {
         shellApi.triggerEvent("bottleAchievement");
         this.close();
      }
   }
}

