package game.scenes.time.edison2
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.hit.Platform;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.Animation;
   import game.data.animation.entity.character.Score;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.scenes.time.shared.emitters.Bubbles;
   import game.util.CharUtils;
   import game.util.TimelineUtils;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Edison2 extends PlatformerGameScene
   {
      
      private static const NUM_JARS:Number = 5;
      
      private var timeButton:Entity;
      
      private var _events:TimeEvents;
      
      private var _returnedBool:Boolean = false;
      
      public function Edison2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/edison2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = super.events as TimeEvents;
         placeTimeDeviceButton();
         super.shellApi.eventTriggered.add(handleEventTriggered);
         createBubbles();
         if(shellApi.checkItemUsedUp("phonograph"))
         {
            showPhonograph();
         }
         else
         {
            hidePhonograph();
         }
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var char1:Entity = null;
         if(event == "gotItem_" + "phonograph")
         {
            if(!super.shellApi.checkHasItem("phonograph") && !_returnedBool)
            {
               shellApi.triggerEvent("item_returned_sound");
               showPhonograph();
               if(timeButton)
               {
                  timeButton.get(TimeDeviceButton).flashButton();
               }
               getEntityById("edisonLight").remove(Platform);
               getEntityById("edisonTable").remove(Platform);
               char1 = super.getEntityById("char1");
               CharUtils.setAnim(char1,Score,false,0,0,true);
               RigAnimation(CharUtils.getRigAnim(char1)).ended.add(onCelebrateEnd);
            }
         }
      }
      
      private function onCelebrateEnd(anim:Animation = null) : void
      {
         getEntityById("edisonLight").add(new Platform());
         getEntityById("edisonTable").add(new Platform());
      }
      
      private function showPhonograph() : void
      {
         _returnedBool = true;
         var phonograph:MovieClip = this._hitContainer["phonograph"];
         var phonoTimline:Entity = TimelineUtils.convertClip(phonograph,this);
         Timeline(phonoTimline.get(Timeline)).gotoAndPlay("appear");
      }
      
      private function hidePhonograph() : void
      {
         var phonograph:MovieClip = this._hitContainer["phonograph"];
         var phonoTimline:Entity = TimelineUtils.convertClip(phonograph,this);
         Timeline(phonoTimline.get(Timeline)).gotoAndStop("hidden");
      }
      
      private function createBubbles() : void
      {
         var i:int = 0;
         var jar:MovieClip = null;
         var bubbles:Bubbles = null;
         for(i = 1; i <= 5; )
         {
            jar = this._hitContainer["dot" + i];
            bubbles = new Bubbles();
            bubbles.init(new RectangleZone(jar.x,jar.y,jar.x + jar.width,jar.y + jar.height));
            EmitterCreator.create(this,_hitContainer,bubbles);
            i++;
         }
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

