package game.scenes.mocktropica.shared.popups
{
   import ash.core.Entity;
   import engine.components.Audio;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.ui.TransitionData;
   import game.scenes.mocktropica.shared.Achievement;
   import game.ui.popup.Popup;
   import game.util.SceneUtil;
   
   public class MocktropicaAchievementPopup extends Popup
   {
      
      private static const POP:String = "fish_hit_01.mp3";
      
      private var curAchievement:Achievement;
      
      private var isLoaded:Boolean = false;
      
      private var autoHide:Boolean;
      
      public function MocktropicaAchievementPopup(achievement:Achievement, container:DisplayObjectContainer = null, autoHide:Boolean = false)
      {
         super(container);
         this.autoHide = autoHide;
         this.curAchievement = achievement;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         this.groupPrefix = "";
         this.screenAsset = "scenes/mocktropica/shared/achievementPopup.swf";
         super.darkenBackground = false;
         super.init(container);
         this.load();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var base:MovieClip = super.getAsset(this.screenAsset,false) as MovieClip;
         super.transitionIn = new TransitionData();
         super.transitionIn.init((super.shellApi.viewportWidth - base.width) / 2,-super.shellApi.viewportHeight,(super.shellApi.viewportWidth - base.width) / 2,(super.shellApi.viewportHeight - base.height) / 2);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         this.initCloseButton(base["btnClose"]);
         base["textClip"].gotoAndStop(curAchievement.frame);
         if(this.autoHide == true)
         {
            this.autoOpen = false;
            super.loaded();
            this.open(this.openComplete);
         }
         else
         {
            super.loaded();
         }
         this.isLoaded = true;
      }
      
      private function openComplete() : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,onCloseClick));
      }
      
      private function initCloseButton(closeClip:MovieClip) : void
      {
         var closeBtn:Entity = ButtonCreator.createButtonEntity(closeClip,this,onCloseClick);
      }
      
      private function onCloseClick(e:Entity = null) : void
      {
         var audio:Audio = new Audio();
         var entity:Entity = new Entity();
         super.addEntity(entity);
         entity.add(audio);
         audio.play("effects/" + "fish_hit_01.mp3");
         this.close(true);
      }
   }
}

