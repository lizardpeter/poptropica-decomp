package game.scenes.examples.bounceMaster
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.systems.MotionSystem;
   import engine.systems.RenderSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import game.components.entity.Sleep;
   import game.creators.ui.ButtonCreator;
   import game.systems.input.InteractionSystem;
   import game.systems.motion.BoundsCheckSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.PositionSmoothingSystem;
   
   public class BounceMasterMini extends Scene
   {
      
      private var _displayContainer:MovieClip;
      
      private var _bounceMasterGroup:BounceMasterGroup;
      
      private var _startButton:Entity;
      
      public function BounceMasterMini()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/bounceMaster/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["minigame.swf"]);
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _displayContainer = super.groupContainer.addChild(super.getAsset("minigame.swf",true)) as MovieClip;
         super.addSystem(new FollowTargetSystem(),10);
         super.addSystem(new RenderSystem(),92);
         super.addSystem(new MotionSystem(),10);
         super.addSystem(new PositionSmoothingSystem(),81);
         super.addSystem(new BoundsCheckSystem(),12);
         super.addSystem(new InteractionSystem(),2);
         _bounceMasterGroup = new BounceMasterGroup();
         super.addChildGroup(_bounceMasterGroup);
         _bounceMasterGroup.setupGroup(this,super.groupContainer,_displayContainer.hud,super.shellApi.viewportWidth,super.shellApi.viewportHeight + 100);
         _bounceMasterGroup.createCatcher(_displayContainer.paddle,super.shellApi.inputEntity.get(Spatial));
         _bounceMasterGroup.gameOver.add(gameOver);
         setupButtons();
         super.shellApi.defaultCursor = "target";
      }
      
      private function setupButtons() : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
         _startButton = ButtonCreator.createButtonEntity(_displayContainer["startGameButton"],this,startGame);
         Sleep(_startButton.get(Sleep)).ignoreOffscreenSleep = true;
         ButtonCreator.addLabel(_displayContainer["startGameButton"],"Start Game",labelFormat,"centered");
      }
      
      private function startGame(... args) : void
      {
         Sleep(_startButton.get(Sleep)).sleeping = true;
         _bounceMasterGroup.startGame();
      }
      
      private function gameOver(... args) : void
      {
         Sleep(_startButton.get(Sleep)).sleeping = false;
      }
   }
}

