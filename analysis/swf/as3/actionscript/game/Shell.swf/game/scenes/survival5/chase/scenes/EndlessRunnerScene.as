package game.scenes.survival5.chase.scenes
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import game.components.motion.TargetSpatial;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.GameScene;
   import game.scene.template.SceneUIGroup;
   import game.ui.hud.Hud;
   import game.util.MotionUtils;
   import game.utils.LoopingSceneUtils;
   
   public class EndlessRunnerScene extends GameScene
   {
      
      protected var cameraStationary:Boolean = true;
      
      protected var player:Entity;
      
      protected var _audioGroup:AudioGroup;
      
      protected var _characterGroup:CharacterGroup;
      
      protected var referenceMotionEntity:Entity;
      
      public function EndlessRunnerScene()
      {
         super();
      }
      
      override protected function addGroups() : void
      {
         super.addGroups();
         super.addChildGroup(new SceneUIGroup(super.overlayContainer,this.uiLayer));
      }
      
      override protected function addCollisions(audioGroup:AudioGroup) : void
      {
         super.addCollisions(audioGroup);
         _audioGroup = audioGroup;
      }
      
      override public function loaded() : void
      {
         super.shellApi.defaultCursor = "target";
         var hud:Hud = super.getGroupById("hud") as Hud;
         hud.disableButton("Costumizer");
         hud.disableButton("Inventory");
         player = shellApi.player;
         MotionUtils.followInputEntity(super.shellApi.player,super.shellApi.inputEntity,true);
         super.shellApi.inputEntity.add(new TargetSpatial(super.shellApi.player.get(Spatial)));
         var display:Display = player.get(Display);
         display.displayObject.mouseEnabled = false;
         super.loaded();
      }
      
      protected function setupPlayer(fileName:String = "motionMaster.xml") : void
      {
         LoopingSceneUtils.setupPlayer(this,fileName);
      }
      
      protected function triggerLayers() : void
      {
         LoopingSceneUtils.triggerLayers(this);
      }
      
      protected function triggerObstacles() : void
      {
         LoopingSceneUtils.triggerObstacles(this);
      }
      
      protected function toggleLooperEvent(event:String) : void
      {
         LoopingSceneUtils.toggleLooperEvent(this,event);
      }
      
      protected function stopSceneMotion(includeLoopers:Boolean = true) : void
      {
         LoopingSceneUtils.stopSceneMotion(this,includeLoopers);
      }
      
      protected function restartSceneMotion() : void
      {
         LoopingSceneUtils.restartSceneMotion(this);
      }
      
      protected function addStates() : void
      {
      }
      
      protected function finishedRace(... args) : void
      {
      }
   }
}

