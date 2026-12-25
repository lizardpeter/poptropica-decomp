package game.scenes.hub.skydive
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.creators.ui.ButtonCreator;
   import game.scenes.hub.arcade.Arcade;
   import game.ui.popup.Popup;
   import org.osflash.signals.Signal;
   
   public class Result extends Popup
   {
      
      public var playAgainClicked:Signal;
      
      private var _result:String;
      
      public function Result(result:String, container:DisplayObjectContainer = null)
      {
         super(container);
         _result = result;
      }
      
      override public function destroy() : void
      {
         playAgainClicked.removeAll();
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         playAgainClicked = new Signal();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/hub/skydive/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(new Array("result.swf"),false,true,loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("result.swf",true) as MovieClip;
         super.screen.center.resultText.text = _result;
         super.centerWithinDimensions(super.screen.center);
         super.fitToDimensions(super.screen.bg,true);
         ButtonCreator.createButtonEntity(super.screen.center.playAgainButton,this,handlePlayAgainClicked);
         ButtonCreator.loadCloseButton(this,super.screen,backToArcade);
         super.loaded();
      }
      
      private function handlePlayAgainClicked(... args) : void
      {
         playAgainClicked.dispatch();
      }
      
      private function backToArcade(... args) : void
      {
         super.shellApi.loadScene(Arcade);
      }
   }
}

