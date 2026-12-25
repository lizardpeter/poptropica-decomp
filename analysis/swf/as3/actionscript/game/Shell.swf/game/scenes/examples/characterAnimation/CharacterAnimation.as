package game.scenes.examples.characterAnimation
{
   import ash.core.Entity;
   import com.greensock.easing.Bounce;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.motion.StretchSquash;
   import game.components.timeline.Timeline;
   import game.creators.entity.AnimationSlotCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.animation.entity.character.Celebrate;
   import game.data.animation.entity.character.Crowbar;
   import game.data.animation.entity.character.Disco;
   import game.data.animation.entity.character.Hammer;
   import game.data.animation.entity.character.Run;
   import game.data.animation.entity.character.Sit;
   import game.scene.template.PlatformerGameScene;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import game.util.TimelineUtils;
   
   public class CharacterAnimation extends PlatformerGameScene
   {
      
      private var _toggle:Boolean = false;
      
      private var _triggerLight:MovieClip;
      
      private var _playingLight:MovieClip;
      
      private var _reverseLight:MovieClip;
      
      private var _text:TextField;
      
      public function CharacterAnimation()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/characterAnimation/";
         super.init(container);
      }
      
      override public function loaded() : void
      {
         setupExampleButtons();
         super.loaded();
      }
      
      private function setupExampleButtons() : void
      {
         var btnClip:MovieClip = null;
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
         btnClip = MovieClip(super._hitContainer).btn1;
         ButtonCreator.createButtonEntity(btnClip,this,setAnimation);
         ButtonCreator.addLabel(btnClip,"Set Animation",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn2;
         ButtonCreator.createButtonEntity(btnClip,this,viewingLabels);
         ButtonCreator.addLabel(btnClip,"Viewing Labels",labelFormat,"centered");
         _text = MovieClip(super._hitContainer).textBox.tf as TextField;
         btnClip = MovieClip(super._hitContainer).btn3;
         ButtonCreator.createButtonEntity(btnClip,this,usingLabels);
         ButtonCreator.addLabel(btnClip,"Using Labels",labelFormat,"centered");
         _triggerLight = MovieClip(super._hitContainer).lightGreen1;
         _triggerLight.gotoAndStop(1);
         btnClip = MovieClip(super._hitContainer).btn4;
         ButtonCreator.createButtonEntity(btnClip,this,layeringAnimations);
         ButtonCreator.addLabel(btnClip,"Layer Animation",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn5;
         ButtonCreator.createButtonEntity(btnClip,this,stretchAndSquash);
         ButtonCreator.addLabel(btnClip,"Stretch Squash",labelFormat,"centered");
         var whiteHead:Entity = super.getEntityById("whiteHead");
         CharUtils.setAnim(whiteHead,Hammer);
         btnClip = MovieClip(super._hitContainer).btn6;
         ButtonCreator.createButtonEntity(btnClip,this,playingAnimation);
         ButtonCreator.addLabel(btnClip,"Playing",labelFormat,"centered");
         _playingLight = MovieClip(super._hitContainer).lightGreen2;
         _playingLight.gotoAndStop(2);
         btnClip = MovieClip(super._hitContainer).btn7;
         ButtonCreator.createButtonEntity(btnClip,this,reverseAnimation);
         ButtonCreator.addLabel(btnClip,"Reverse",labelFormat,"centered");
         _reverseLight = MovieClip(super._hitContainer).lightGreen3;
         _reverseLight.gotoAndStop(1);
         btnClip = MovieClip(super._hitContainer).btn8;
         ButtonCreator.createButtonEntity(btnClip,this,setAnimAndGoTo);
         ButtonCreator.addLabel(btnClip,"Set & GoTo",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn9;
         ButtonCreator.createButtonEntity(btnClip,this,setAnimAndStop);
         ButtonCreator.addLabel(btnClip,"Set & Stop",labelFormat,"centered");
         btnClip = MovieClip(super._hitContainer).btn10;
         ButtonCreator.createButtonEntity(btnClip,this,play);
         ButtonCreator.addLabel(btnClip,"Play",labelFormat,"centered");
      }
      
      private function setAnimation(button:Entity) : void
      {
         var redHead:Entity = super.getEntityById("redHead");
         CharUtils.setAnim(redHead,Celebrate,false);
         CharUtils.setAnim(super.player,Celebrate,false);
      }
      
      private function viewingLabels(button:Entity) : void
      {
         var orangeHead:Entity = super.getEntityById("orangeHead");
         _triggerLight.gotoAndStop(1);
         CharUtils.setAnim(orangeHead,Crowbar);
         var timeline:Timeline = orangeHead.get(Timeline) as Timeline;
         timeline.labelReached.add(onLabelReached);
      }
      
      private function onLabelReached(label:String) : void
      {
         var orangeHead:Entity = null;
         var timeline:Timeline = null;
         _text.text = label;
         if(label == "ending")
         {
            orangeHead = super.getEntityById("orangeHead");
            timeline = orangeHead.get(Timeline) as Timeline;
            timeline.labelReached.remove(onLabelReached);
         }
      }
      
      private function usingLabels(button:Entity) : void
      {
         var greenHead:Entity = super.getEntityById("greenHead");
         _triggerLight.gotoAndStop(1);
         CharUtils.setAnim(greenHead,Crowbar);
         TimelineUtils.onLabel(greenHead,"trigger",onTriggeredReached);
      }
      
      private function onTriggeredReached() : void
      {
         _triggerLight.gotoAndStop(2);
      }
      
      private function layeringAnimations(button:Entity) : void
      {
         var rigAnim:RigAnimation = null;
         var animationSlot:Entity = null;
         var blueHead:Entity = super.getEntityById("blueHead");
         if(!_toggle)
         {
            CharUtils.setAnim(blueHead,Run,false);
            rigAnim = CharUtils.getRigAnim(blueHead,1);
            if(rigAnim == null)
            {
               animationSlot = AnimationSlotCreator.create(blueHead);
               rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
            }
            rigAnim.next = Disco;
            rigAnim.addParts("hand1","hand2","arm1","arm2","body","neck","leg2","leg1");
         }
         else
         {
            rigAnim = CharUtils.getRigAnim(blueHead,1);
            rigAnim.manualEnd = true;
         }
         _toggle = !_toggle;
      }
      
      private function stretchAndSquash(button:Entity) : void
      {
         var purpleHead:Entity = super.getEntityById("purpleHead");
         var morph:StretchSquash = MotionUtils.addStretchSquash(purpleHead,this);
         morph.inverseRate = 0.5;
         morph.scalePercent = 0.2;
         morph.duration = 1;
         morph.transition = Bounce.easeOut;
         morph.squash();
         morph.complete.addOnce(returnOriginal);
      }
      
      private function returnOriginal() : void
      {
         var purpleHead:Entity = super.getEntityById("purpleHead");
         var morph:StretchSquash = purpleHead.get(StretchSquash) as StretchSquash;
         morph.transition = Bounce.easeOut;
         morph.original();
      }
      
      private function playingAnimation(button:Entity) : void
      {
         var whiteHead:Entity = super.getEntityById("whiteHead");
         var timeline:Timeline = CharUtils.getTimeline(whiteHead);
         timeline.playing = !timeline.playing;
         if(timeline.playing)
         {
            _playingLight.gotoAndStop(2);
         }
         else
         {
            _playingLight.gotoAndStop(1);
         }
      }
      
      private function reverseAnimation(button:Entity) : void
      {
         var whiteHead:Entity = super.getEntityById("whiteHead");
         var timeline:Timeline = CharUtils.getTimeline(whiteHead);
         timeline.reverse = !timeline.reverse;
         if(timeline.reverse)
         {
            _reverseLight.gotoAndStop(2);
         }
         else
         {
            _reverseLight.gotoAndStop(1);
         }
      }
      
      private function setAnimAndGoTo(button:Entity) : void
      {
         var blackHead:Entity = super.getEntityById("blackHead");
         CharUtils.setAnim(blackHead,Sit);
         Timeline(blackHead.get(Timeline)).gotoAndPlay("loop");
      }
      
      private function setAnimAndStop(button:Entity) : void
      {
         var blackHead:Entity = super.getEntityById("blackHead");
         CharUtils.setAnim(blackHead,Hammer);
         Timeline(blackHead.get(Timeline)).stop();
      }
      
      private function play(button:Entity) : void
      {
         var blackHead:Entity = super.getEntityById("blackHead");
         Timeline(blackHead.get(Timeline)).playing = true;
      }
   }
}

