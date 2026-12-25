package game.scenes.survival5.ending
{
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.systems.MotionSystem;
   import engine.util.Command;
   import flash.display.MovieClip;
   import game.components.animation.FSMControl;
   import game.components.motion.MotionTarget;
   import game.components.motion.Threshold;
   import game.components.timeline.Timeline;
   import game.data.animation.entity.character.Jump;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Wave;
   import game.data.comm.PopResponse;
   import game.scene.template.CharacterGroup;
   import game.scene.template.CutScene;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.motion.ThresholdSystem;
   import game.ui.popup.IslandEndingPopup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   
   public class Ending extends CutScene
   {
      
      private var _sceneTimeline:Timeline;
      
      private var _charGroup:CharacterGroup;
      
      private var JUMP_GRAVITY:Number = MotionUtils.GRAVITY - 600;
      
      public function Ending()
      {
         super();
         configData("scenes/survival5/ending/",null);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         if(PerformanceUtils.qualityLevel < 50)
         {
            JUMP_GRAVITY -= 100;
         }
         _sceneTimeline = this.sceneEntity.get(Timeline);
         _sceneTimeline.gotoAndStop("helicopterFlyIn");
         _charGroup = getGroupById("characterGroup") as CharacterGroup;
         addSystem(new MotionSystem());
         addSystem(new PositionSmoothingSystem());
         addSystem(new ThresholdSystem());
         var jump1:MovieClip = screen.jump1;
         EntityUtils.turnOffSleep(player);
         _charGroup.addFSM(player);
         var threshold:Threshold = new Threshold("y",">=");
         threshold.threshold = jump1.y;
         threshold.entered.add(playerAtFirstPlatform);
         player.add(threshold);
         player.get(MotionTarget).targetX = jump1.x;
         player.get(MotionTarget).targetY = jump1.y;
         CharUtils.setState(player,"jump");
         player.get(Motion).acceleration.y = JUMP_GRAVITY;
      }
      
      private function playerAtFirstPlatform() : void
      {
         var threshold:Threshold = null;
         if(player.get(Motion).velocity.y > 0)
         {
            player.get(Motion).zeroMotion("y");
            player.get(FSMControl).setState("walk");
            threshold = player.get(Threshold);
            threshold.entered.removeAll();
            threshold.property = "x";
            threshold.operator = "<";
            threshold.threshold = screen.walk1.x;
            threshold.entered.addOnce(stopPlayerWalk);
         }
      }
      
      private function stopPlayerWalk() : void
      {
         player.get(Motion).zeroMotion("x");
         CharUtils.setDirection(player,true);
         var jump2:MovieClip = screen.jump2;
         var threshold:Threshold = player.get(Threshold);
         threshold.property = "y";
         threshold.operator = ">=";
         threshold.threshold = jump2.y;
         threshold.entered.add(playerAtTop);
         player.get(MotionTarget).targetX = jump2.x;
         player.get(MotionTarget).targetY = jump2.y;
         CharUtils.setState(player,"jump");
         player.get(Motion).acceleration.y = JUMP_GRAVITY;
      }
      
      private function playerAtTop() : void
      {
         var threshold:Threshold = null;
         if(player.get(Motion).velocity.y > 0)
         {
            player.get(FSMControl).setState("stand");
            player.get(Motion).zeroMotion();
            CharUtils.setDirection(player,false);
            CharUtils.setAnim(player,Wave);
            threshold = player.get(Threshold);
            threshold.entered.removeAll();
            AudioUtils.play(this,"effects/helicopter_01_loop.mp3",1,true,["fade"]);
            _sceneTimeline.gotoAndPlay("helicopterFlyIn");
            _sceneTimeline.handleLabel("openDoor",Command.create(shellApi.triggerEvent,"open_door"));
            _sceneTimeline.handleLabel("hover",readyToJumpIn);
         }
      }
      
      private function readyToJumpIn() : void
      {
         var copterLoc:MovieClip = screen.copterJump;
         CharUtils.setAnim(player,Jump);
         TweenUtils.globalTo(this,player.get(Spatial),0.5,{
            "x":copterLoc.x,
            "y":copterLoc.y,
            "onComplete":playerInCopter
         });
      }
      
      private function playerInCopter() : void
      {
         CharUtils.setAnim(player,Stand);
         setEntityContainer(player,screen.copterJump);
         var spatial:Spatial = player.get(Spatial);
         spatial.x = 0;
         spatial.y = 0;
         shellApi.triggerEvent("close_door");
         _sceneTimeline.gotoAndPlay("closeDoor");
         _sceneTimeline.handleLabel("doorClosed",copterClosed);
         _sceneTimeline.handleLabel("waterfall",secondHalf);
         _sceneTimeline.handleLabel("end",showVictoryPopup);
      }
      
      private function secondHalf() : void
      {
         shellApi.triggerEvent("play_waterfall");
         AudioUtils.getAudio(this).fade("effects/helicopter_01_loop.mp3",0,0.0016,1);
      }
      
      private function showVictoryPopup() : void
      {
         AudioUtils.stop(this,"effects/helicopter_01_loop.mp3");
         shellApi.completedIsland("",onCompletions);
      }
      
      private function onCompletions(response:PopResponse) : void
      {
         SceneUtil.lockInput(this,false);
         this.addChildGroup(new IslandEndingPopup(this.overlayContainer));
      }
      
      private function copterClosed() : void
      {
         this.removeEntity(player);
      }
   }
}

