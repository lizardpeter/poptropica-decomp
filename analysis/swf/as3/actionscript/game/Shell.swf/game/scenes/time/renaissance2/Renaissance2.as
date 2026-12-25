package game.scenes.time.renaissance2
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.hit.Platform;
   import game.data.animation.Animation;
   import game.data.animation.entity.character.Score;
   import game.data.animation.entity.character.Stand;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   
   public class Renaissance2 extends PlatformerGameScene
   {
      
      private var tevents:TimeEvents;
      
      private var timeButton:Entity;
      
      private var _returnedBool:Boolean = false;
      
      public function Renaissance2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/renaissance2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         tevents = super.events as TimeEvents;
         super.shellApi.eventTriggered.add(handleEventTriggered);
         super.loaded();
         placeTimeDeviceButton();
         setupBubbleSound();
         var char:Entity = super.getEntityById("leo");
         var charGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         charGroup.addFSM(char);
      }
      
      private function setupBubbleSound() : void
      {
         var audio:Audio = new Audio();
         var soundEnt:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["bubblingVial"]);
         soundEnt.add(audio);
         soundEnt.add(new AudioRange(1000,0.05,1,Sine.easeIn));
         audio.play("ambient/bubbling.mp3",true,["position"]);
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var char:Entity = null;
         if(event == "gotItem_" + "notebook")
         {
            if(!shellApi.checkHasItem("notebook") && !_returnedBool)
            {
               shellApi.triggerEvent("item_returned_sound");
               if(timeButton)
               {
                  timeButton.get(TimeDeviceButton).flashButton();
               }
               _returnedBool = true;
               char = super.getEntityById("leo");
               CharUtils.setAnim(char,Score,false,0,0,true);
               RigAnimation(CharUtils.getRigAnim(char)).ended.add(onCelebrateEnd);
               getEntityById("rock").remove(Platform);
            }
         }
      }
      
      private function onCelebrateEnd(anim:Animation = null) : void
      {
         getEntityById("rock").add(new Platform());
         var char:Entity = super.getEntityById("leo");
         CharUtils.setAnim(char,Stand,false,0,0,true);
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

