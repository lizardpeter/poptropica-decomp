package game.scenes.mocktropica.shared
{
   import engine.group.DisplayGroup;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.shared.popups.MocktropicaAchievementPopup;
   import org.osflash.signals.Signal;
   
   public class AchievementGroup extends DisplayGroup
   {
      
      private var achievements:Dictionary;
      
      private var curScene:Scene;
      
      public var onAchievementComplete:Signal;
      
      public function AchievementGroup(scene:Scene)
      {
         super();
         this.curScene = scene;
         this.shellApi = scene.shellApi;
         this.onAchievementComplete = new Signal();
         this.initAchievements();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
      }
      
      public function setAchievement(id:String) : void
      {
         this.shellApi.completeEvent(id);
      }
      
      public function completeAchievement(id:String, callback:Function = null, autoHide:Boolean = false) : void
      {
         if(this.shellApi.checkEvent(id))
         {
            if(callback != null)
            {
               callback();
            }
            return;
         }
         this.shellApi.completeEvent(id);
         if(callback != null)
         {
            this.onAchievementComplete.addOnce(callback);
         }
         var popup:MocktropicaAchievementPopup = new MocktropicaAchievementPopup(this.achievements[id],super.shellApi.sceneManager.currentScene.overlayContainer,autoHide);
         this.addChildGroup(popup);
         popup.popupRemoved.add(this.achievementPopupDone);
      }
      
      private function achievementPopupDone() : void
      {
         this.onAchievementComplete.dispatch();
      }
      
      public function checkAchievement(id:String) : Boolean
      {
         return this.shellApi.checkEvent(id);
      }
      
      public function getAchievement(id:String) : Achievement
      {
         return this.achievements[id];
      }
      
      private function initAchievements() : void
      {
         var evts:MocktropicaEvents = null;
         this.achievements = new Dictionary();
         if(this.curScene.events != null)
         {
            evts = this.curScene.events as MocktropicaEvents;
         }
         else
         {
            evts = new MocktropicaEvents();
         }
         this.achievements["achievement_achiever"] = new Achievement(1,"achievement_achiever","Achiever","Learn about Achievements");
         this.achievements["achievement_doork"] = new Achievement(2,"achievement_doork","Doork","Walk Through a Door");
         this.achievements["achievement_cheese_ball"] = new Achievement(3,"achievement_cheese_ball","Cheese Ball","Enter the Factory");
         this.achievements["achievement_mic_squeak"] = new Achievement(4,"achievement_mic_squeak","Squeak into the Mic","get a bag of deliciously squeaky cheese curds");
         this.achievements["achievement_scene_stealer"] = new Achievement(5,"achievement_scene_stealer","Scene Stealer","Walk into a new scene");
         this.achievements["achievement_just_focus"] = new Achievement(6,"achievement_just_focus","Just Focus","learn about the Focus Tester’s terrible new idea");
         this.achievements["achievement_curd_burglar"] = new Achievement(7,"achievement_curd_burglar","Curd Burglar","break the Curd Machine and force the designer to return to his miserable old job");
         this.achievements["achievement_mancala_master"] = new Achievement(8,"achievement_mancala_master","Mancala Master","find a man in a perfect Zen setting, destroy that, throw him back into the rat race");
         this.achievements["achievement_collector"] = new Achievement(9,"achievement_collector","Collector","collect your first collectible");
         this.achievements["achievement_classic"] = new Achievement(10,"achievement_classic","Classic","break blocks with your fat head");
         this.achievements["achievement_poptropica_master"] = new Achievement(11,"achievement_poptropica_master","Poptropica Master","beat the final boss");
         this.achievements["achievement_ultimate_achiever"] = new Achievement(12,"achievement_ultimate_achiever","Ultimate Achiever","break the achievement system");
      }
   }
}

