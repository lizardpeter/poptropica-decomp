package game.scenes.ftue
{
   import engine.group.DisplayGroup;
   import flash.utils.getQualifiedClassName;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.managers.interfaces.IIslandManager;
   import game.scene.template.PlatformerGameScene;
   import game.ui.hud.FTUEAdsHud;
   import game.ui.hud.Hud;
   import game.ui.tutorial.TutorialGroup;
   import game.util.CharUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   
   public class FtueScene extends PlatformerGameScene
   {
      
      public var ftue:FtueEvents;
      
      public var tutorial:TutorialGroup;
      
      public const CAMERA_PAN_SPEED:Number = 0.1;
      
      public const CAMERA_PLAYER_SPEED:Number = 0.2;
      
      public const TUTORIAL_ALPHA:Number = 0.75;
      
      public function FtueScene()
      {
         super();
      }
      
      override public function load() : void
      {
         ftue = events as FtueEvents;
         if(shellApi.checkHasItem("medal_ftue"))
         {
            shellApi.resetIsland(shellApi.island);
            return;
         }
         var islandManager:IIslandManager = shellApi.islandManager;
         if(PlatformUtils.inBrowser)
         {
            if(getQualifiedClassName(islandManager.hudGroupClass) != getQualifiedClassName(FTUEAdsHud))
            {
               shellApi.islandManager.hudGroupClass = FTUEAdsHud;
            }
         }
         super.load();
      }
      
      override public function loaded() : void
      {
         shellApi.eventTriggered.add(onEventTriggered);
         tutorial = new TutorialGroup(overlayContainer);
         tutorial.complete.addOnce(tutorialFinished);
         this.addChildGroup(tutorial);
         tutorial.createGesture(null);
         var hud:Hud = getGroupById("hud") as Hud;
         if(PlatformUtils.inBrowser)
         {
            hud.hideButton("Home",false);
            hud.hideButton("Map");
         }
         hud.hideButton("Friends");
         hud.hideButton("Store");
         hud.hideButton("Realms");
         super.loaded();
      }
      
      protected function tutorialFinished(group:DisplayGroup) : void
      {
      }
      
      public function onEventTriggered(event:String = null, makeCurrent:Boolean = false, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event.indexOf("no_use_") >= 0)
         {
            if(!shellApi.checkEvent("fix_broke_plane") && event == "no_use_" + "wrench")
            {
               Dialog(player.get(Dialog)).sayById("no_use_" + "wrench");
            }
            else
            {
               Dialog(player.get(Dialog)).sayById("no_use_");
            }
         }
      }
      
      public function returnControls(... args) : void
      {
         CharUtils.lockControls(player,false,false);
         SceneUtil.setCameraTarget(this,player,false,0.2);
         SceneUtil.lockInput(this,false);
         FSMControl(player.get(FSMControl)).active = true;
      }
   }
}

