package game.scenes.survival5.underground
{
   import ash.core.Entity;
   import engine.components.Camera;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.character.animation.AnimationSequencer;
   import game.components.entity.character.part.RotateToJointSystem;
   import game.data.TimedEvent;
   import game.data.animation.AnimationData;
   import game.data.animation.AnimationSequence;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Proud;
   import game.data.animation.entity.character.SitSleepLoop;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Think;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scenes.survival5.shared.Survival5Scene;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class Underground extends Survival5Scene
   {
      
      private var MAX:Entity;
      
      public function Underground()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival5/underground/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addCharacterDialog(container:Sprite) : void
      {
         var dialogEntity:Entity = new Entity();
         var spatial:Spatial = player.get(Spatial);
         if(PlatformUtils.isDesktop)
         {
            dialogEntity.add(new Spatial(870,370));
         }
         else
         {
            dialogEntity.add(new Spatial(950,370));
         }
         var dialog:Dialog = new Dialog();
         dialogEntity.add(dialog);
         dialogEntity.add(new Id("maxDialog"));
         var audioGroup:AudioGroup = getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(dialogEntity);
         super.addEntity(dialogEntity);
         super.addCharacterDialog(container);
      }
      
      override protected function addBaseSystems() : void
      {
         super.addBaseSystems();
         addSystem(new RotateToJointSystem());
      }
      
      override public function loaded() : void
      {
         var spatial:Spatial = null;
         var characterGroup:CharacterGroup = null;
         var cameraEntity:Entity = null;
         var camera:Camera = null;
         var animControl:AnimationControl = null;
         var animEntity:Entity = null;
         var animSequencer:AnimationSequencer = null;
         var animations:Vector.<Class> = undefined;
         var sequence:AnimationSequence = null;
         var i:int = 0;
         MAX = getEntityById("max");
         super.loaded();
         if(!shellApi.checkEvent("joined_the_fight"))
         {
            spatial = player.get(Spatial);
            spatial.x = 1220;
            spatial.y = 450;
            CharUtils.setDirection(player,true);
            characterGroup = getGroupById("characterGroup") as CharacterGroup;
            characterGroup.addAudio(MAX);
            cameraEntity = getEntityById("camera");
            camera = cameraEntity.get(Camera);
            camera.scaleTarget = 2;
            camera.scaleRate = 1;
            startTheInquisition();
         }
         else if(MAX)
         {
            spatial = MAX.get(Spatial);
            spatial.x = 975;
            spatial.y = 465;
            animControl = MAX.get(AnimationControl);
            if(animControl)
            {
               animEntity = animControl.getEntityAt();
               animSequencer = animEntity.get(AnimationSequencer);
               if(animSequencer == null)
               {
                  animSequencer = new AnimationSequencer();
                  animEntity.add(animSequencer);
               }
               animations = new Vector.<Class>();
               animations.push(Think,Stand);
               sequence = new AnimationSequence();
               for(i = 0; i < animations.length; )
               {
                  sequence.add(new AnimationData(animations[i],180));
                  i++;
               }
               sequence.loop = true;
               animSequencer.currentSequence = sequence;
               animSequencer.start = true;
            }
         }
      }
      
      override protected function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var dialog:Dialog = null;
         if(event == "introduce_myself")
         {
            CharUtils.setAnim(MAX,Proud);
            dialog = MAX.get(Dialog);
            dialog.sayById("max_mcgullicutty");
            dialog.complete.add(setEyesOpen);
         }
         if(event == "return_control")
         {
            SceneUtil.lockInput(this,false);
            SkinUtils.setEyeStates(MAX,"casual");
            shellApi.completeEvent("joined_the_fight");
         }
         super.onEventTriggered(event,save,init,removeEvent);
      }
      
      private function setEyesOpen(dialogData:DialogData) : void
      {
         SkinUtils.setEyeStates(MAX,"casual");
      }
      
      private function startTheInquisition() : void
      {
         SceneUtil.lockInput(this);
         AudioUtils.play(this,"effects/stunned_01_loop.mp3",1,true);
         CharUtils.setAnim(player,SitSleepLoop);
         SceneUtil.addTimedEvent(this,new TimedEvent(1.2,1,cameraReset));
      }
      
      private function cameraReset() : void
      {
         var cameraEntity:Entity = getEntityById("camera");
         var camera:Camera = cameraEntity.get(Camera);
         camera.scaleTarget = 1;
         camera.scaleRate = 0.05;
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,caughtYou));
      }
      
      private function caughtYou() : void
      {
         var dialogEntity:Entity = getEntityById("maxDialog");
         var dialog:Dialog = dialogEntity.get(Dialog);
         dialog.sayById("got_you");
         dialog.complete.addOnce(enterMax);
      }
      
      private function enterMax(dialogData:DialogData) : void
      {
         CharUtils.moveToTarget(MAX,1075,505,true,caughtVanBuren);
         CharacterMotionControl(MAX.get(CharacterMotionControl)).maxVelocityX = 140;
         CharUtils.stateDrivenOn(player);
         CharUtils.setDirection(player,false);
         var fsmControl:FSMControl = player.get(FSMControl);
         fsmControl.setState("stand");
         AudioUtils.stop(this,"effects/stunned_01_loop.mp3");
      }
      
      private function caughtVanBuren(character:Entity) : void
      {
         CharUtils.setAnim(MAX,Grief);
         var dialog:Dialog = MAX.get(Dialog);
         dialog.sayById("not_vanBuren");
      }
   }
}

