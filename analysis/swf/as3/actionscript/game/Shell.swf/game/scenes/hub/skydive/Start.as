package game.scenes.hub.skydive
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.creators.ui.ButtonCreator;
   import game.scenes.hub.arcade.Arcade;
   import game.ui.popup.Popup;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class Start extends Popup
   {
      
      public var startClicked:Signal;
      
      private var _playButton:Entity;
      
      private var _title:MovieClip;
      
      public function Start(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         startClicked = new Signal();
         super.groupPrefix = "scenes/hub/skydive/";
         super.init(container);
         load();
      }
      
      override public function destroy() : void
      {
         startClicked.removeAll();
         super.destroy();
      }
      
      override public function load() : void
      {
         super.loadFiles(new Array("start.swf","title.swf"),false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("start.swf",true) as MovieClip;
         _title = super.getAsset("title.swf",true) as MovieClip;
         _playButton = ButtonCreator.createButtonEntity(_title.buttonPlay,this,hideTitle);
         super.pinToEdge(_title.buttonPlay,"bottomCenter",0,40);
         super.fitToDimensions(_title.background,true);
         super.screen.addChild(_title);
         super.centerWithinDimensions(super.screen.center);
         ButtonCreator.createButtonEntity(super.screen.center.startButton,this,handleStartClicked);
         ButtonCreator.loadCloseButton(this,super.screen,backToArcade);
         super.loaded();
      }
      
      private function hideTitle(button:Entity) : void
      {
         TweenUtils.globalTo(this,_title,0.5,{
            "alpha":0,
            "onComplete":removeTitle
         });
      }
      
      private function removeTitle() : void
      {
         super.removeEntity(_playButton);
         _playButton = null;
         super.screen.removeChild(_title);
         _title = null;
      }
      
      private function backToArcade(... args) : void
      {
         super.shellApi.loadScene(Arcade);
      }
      
      private function handleStartClicked(... args) : void
      {
         startClicked.dispatch();
      }
   }
}

