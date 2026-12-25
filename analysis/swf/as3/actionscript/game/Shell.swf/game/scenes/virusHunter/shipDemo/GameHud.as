package game.scenes.virusHunter.shipDemo
{
   import engine.group.UIView;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   public class GameHud extends UIView
   {
      
      public var scoreDisplay:TextField;
      
      public var waveDisplay:TextField;
      
      public var shipLevelDisplay:TextField;
      
      public function GameHud(container:DisplayObjectContainer = null)
      {
         super(container);
         super.id = "gameHud";
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/shipDemo/popups/hud/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array("hud.swf"));
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("hud.swf",true) as MovieClip;
         super.groupContainer.addChild(super.screen);
         this.scoreDisplay = super.screen.scoreDisplay;
         this.waveDisplay = super.screen.waveDisplay;
         this.shipLevelDisplay = super.screen.shipLevelDisplay;
         super.loaded();
      }
   }
}

