package game.scenes.poptropolis.common
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.systems.MotionSystem;
   import engine.systems.RenderSystem;
   import engine.systems.TweenSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Stand;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.profile.TribeData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.poptropolis.coliseum.Coliseum;
   import game.systems.TimerSystem;
   import game.systems.audio.HitAudioSystem;
   import game.systems.input.InteractionSystem;
   import game.systems.input.MotionControlInputMapSystem;
   import game.systems.motion.DestinationSystem;
   import game.systems.motion.EdgeSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.NavigationSystem;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.motion.TargetEntitySystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayPositionUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   import game.util.TribeUtils;
   import game.util.Utils;
   
   public class PoptropolisScene extends PlatformerGameScene
   {
      
      private const EXIT_PRACTICE:String = "EXIT PRACTICE";
      
      private const STOP_GAME:String = "STOP GAME";
      
      protected var _instructionsPopup:PoptropolisInstructions;
      
      protected var _practice:Boolean;
      
      protected var _exitBtn:Entity;
      
      private var _debugClip:DisplayObjectContainer;
      
      private var _debugDotIndex:int = 0;
      
      protected var _playerDummy:Entity;
      
      protected var _lastMouseDownTime:uint;
      
      public function PoptropolisScene()
      {
         super();
      }
      
      public function get lastMouseDownTime() : uint
      {
         return _lastMouseDownTime;
      }
      
      protected function openInstructionsPopup() : void
      {
         _instructionsPopup = super.addChildGroup(new PoptropolisInstructions(super.overlayContainer)) as PoptropolisInstructions;
         _instructionsPopup.startClicked.addOnce(onStartClicked);
         _instructionsPopup.practiceClicked.addOnce(onPracticeClicked);
         _instructionsPopup.debugClicked.addOnce(onDebugClicked);
         if(_exitBtn)
         {
            showExitBtn(false);
         }
      }
      
      protected function onStartClicked() : void
      {
      }
      
      protected function onPracticeClicked() : void
      {
      }
      
      protected function onDebugClicked() : void
      {
      }
      
      protected function exitPractice() : void
      {
      }
      
      protected function exitGame() : void
      {
      }
      
      protected function createExitBtn(isVisible:Boolean = true, displayPositions:String = "bottomRight", padding:int = 10) : void
      {
         super.shellApi.loadFile(super.shellApi.assetPrefix + "scenes/poptropolis/shared/poptropolis_btn.swf",onExitBtnLoaded,isVisible,displayPositions,padding);
      }
      
      public function showExitBtn(isVisible:Boolean = true) : void
      {
         var display:Display = _exitBtn.get(Display);
         display.visible = isVisible;
         MovieClip(display.displayObject).text_mc.tf.text = _practice ? "EXIT PRACTICE" : "STOP GAME";
      }
      
      private function onExitBtnLoaded(displayObject:DisplayObjectContainer, isVisible:Boolean = true, displayPositions:String = "bottomRight", padding:int = 20) : void
      {
         var btnClip:MovieClip = MovieClip(displayObject).content as MovieClip;
         btnClip.text_mc.tf = TextUtils.refreshText(btnClip.text_mc.tf,"Diogenes");
         btnClip.mouseChildren = false;
         DisplayPositionUtils.position(btnClip,displayPositions,shellApi.viewportWidth,shellApi.viewportHeight,padding,padding);
         _exitBtn = ButtonCreator.createButtonEntity(btnClip,this,this.exitButtonClicked,this.overlayContainer,null,"click",false);
         Display(_exitBtn.get(Display)).visible = isVisible;
      }
      
      private function exitButtonClicked(btnEntity:Entity = null) : void
      {
         if(_practice)
         {
            this.exitPractice();
         }
         else
         {
            this.exitGame();
         }
      }
      
      protected function addMotion(entity:Entity) : void
      {
         var motion:Motion = entity.get(Motion);
         if(!motion)
         {
            motion = new Motion();
            entity.add(motion);
         }
         motion.friction = new Point(0,0);
         motion.maxVelocity = new Point(1000,1000);
         motion.minVelocity = new Point(0,0);
         entity.add(motion);
      }
      
      protected function playSoundEffect(str:String, baseVolume:Number = 1, loop:Boolean = false) : void
      {
         AudioUtils.play(this,"effects/" + str + ".mp3",baseVolume,loop);
      }
      
      protected function stopEntityMotion(e:Entity) : void
      {
         var motion:Motion = Motion(e.get(Motion));
         motion.acceleration.x = 0;
         motion.acceleration.y = 0;
         motion.velocity.x = 0;
         motion.velocity.y = 0;
      }
      
      protected function setupSpectators() : void
      {
         var clip:MovieClip = null;
         var skin:int = 0;
         var integer:int = 0;
         var emotion:String = null;
         var spectator:Entity = null;
         var emotions:Array = ["cheer","ooh","angry","sad","clap"];
         var i:int = 1;
         while(this._hitContainer["crowd" + i])
         {
            clip = this._hitContainer["crowd" + i];
            clip.gotoAndStop(1);
            skin = Utils.randInRange(1,3);
            integer = Utils.randInRange(0,emotions.length - 1);
            emotion = emotions[integer];
            clip["head"]["expression"].gotoAndStop(integer + 1);
            clip["body"]["shirt"].gotoAndStop(Utils.randInRange(1,5));
            clip["hair"].gotoAndStop(Utils.randInRange(1,5));
            clip["feet"].gotoAndStop(skin);
            clip["hand1"].gotoAndStop(skin);
            clip["hand2"].gotoAndStop(skin);
            clip["head"]["head"].gotoAndStop(skin);
            clip["head"]["expression"]["eyeLids"].gotoAndStop(skin);
            spectator = TimelineUtils.convertClip(clip,this);
            changeExpression(spectator,emotions,skin);
            i++;
         }
      }
      
      protected function changeExpression(spectator:Entity, emotions:Array, skin:int) : void
      {
         var integer:int = Utils.randInRange(0,emotions.length - 1);
         var emotion:String = emotions[integer];
         var timeline:Timeline = spectator.get(Timeline);
         timeline.gotoAndPlay(emotion);
         var clip:MovieClip = TimelineClip(spectator.get(TimelineClip)).mc;
         clip["head"]["expression"].gotoAndStop(integer + 1);
         clip["head"]["expression"]["eyeLids"].gotoAndStop(skin);
         SceneUtil.addTimedEvent(this,new TimedEvent(Utils.randInRange(4,6),1,Command.create(changeExpression,spectator,emotions,skin)));
      }
      
      public function updateDebugTrackCharacter() : void
      {
         var playerSp:Spatial = null;
         var spr:MovieClip = null;
         _debugDotIndex++;
         if(_debugClip.parent)
         {
            _debugClip.parent.addChild(_debugClip);
         }
         if(_debugDotIndex % 3 == 0)
         {
            playerSp = Spatial(player.get(Spatial));
            spr = makeDot(65280);
            spr.x = playerSp.x;
            spr.y = playerSp.y;
            _debugClip.addChild(spr);
            spr = makeDot(8947967);
            spr.x = playerSp.x;
            spr.y = 750;
            _debugClip.addChild(spr);
         }
      }
      
      public function set debugClip(value:DisplayObjectContainer) : void
      {
         _debugClip = value;
      }
      
      private function makeDot(c:uint) : MovieClip
      {
         var spr:MovieClip = new MovieClip();
         spr.graphics.beginFill(c,10);
         spr.graphics.lineStyle(10,c);
         spr.graphics.drawCircle(0,0,200);
         spr.graphics.endFill();
         return spr;
      }
      
      public function stopAndStand() : void
      {
         CharUtils.setAnim(_playerDummy,Stand);
         var motion:Motion = Motion(_playerDummy.get(Motion));
         motion.velocity.x = 0;
         motion.velocity.y = 0;
         motion.acceleration.x = 0;
         motion.acceleration.y = 0;
      }
      
      protected function onResultsDone(matchName:String) : void
      {
         shellApi.takePhotoByEvent(matchName + "_completed",endMatch);
      }
      
      protected function endMatch() : void
      {
         shellApi.loadScene(Coliseum);
      }
      
      public function applyTribalLook(look:LookData, tribe:TribeData = null) : void
      {
         if(tribe == null)
         {
            tribe = TribeUtils.getTribeOfPlayer(super.shellApi);
         }
         if(tribe)
         {
            look.applyAspect(new LookAspectData("shirt",tribe.jersey));
            look.applyAspect(new LookAspectData("pants",tribe.jersey));
            look.applyAspect(new LookAspectData("overpants","empty"));
            look.applyAspect(new LookAspectData("overpants","empty"));
            look.applyAspect(new LookAspectData("item","empty"));
            look.applyAspect(new LookAspectData("pack","empty"));
         }
         else
         {
            trace("ERROR PoptropolisScene :: Must have a tribe selected before playing events.");
         }
      }
      
      override protected function addBaseSystems() : void
      {
         super.addSystem(new InteractionSystem(),2);
         super.addSystem(new MotionControlInputMapSystem(),2);
         super.addSystem(new NavigationSystem(),2);
         super.addSystem(new DestinationSystem(),2);
         super.addSystem(new TargetEntitySystem(),2);
         super.addSystem(new FollowTargetSystem(),10);
         super.addSystem(new RenderSystem(),92);
         super.addSystem(new TweenSystem(),2);
         super.addSystem(new HitAudioSystem(),70);
         super.addSystem(new MotionSystem(),10);
         super.addSystem(new PositionSmoothingSystem(),81);
         super.addSystem(new TimerSystem(),2);
         super.addSystem(new EdgeSystem(),93);
      }
   }
}

