package game.scene.template
{
   import com.poptropica.AppConfig;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import game.managers.SmartFoxManager;
   import game.managers.interfaces.IAdManager;
   import game.systems.TimerSystem;
   import game.systems.motion.DestinationSystem;
   import game.systems.ui.NavigationArrowSystem;
   import game.systems.ui.TextDisplaySystem;
   
   public class PlatformerGameScene extends GameScene
   {
      
      private var _firstCall:Boolean = true;
      
      public function PlatformerGameScene()
      {
         super();
         super.defaultCursor = "navigationArrow";
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addBaseSystems() : void
      {
         super.addBaseSystems();
         super.addSystem(new DestinationSystem(),2);
         super.addSystem(new TextDisplaySystem(),2);
         super.addSystem(new NavigationArrowSystem(),2);
         super.addSystem(new TimerSystem(),2);
      }
      
      override protected function addGroups() : void
      {
         var _loc1_:IAdManager = null;
         if(AppConfig.adsActive && _firstCall)
         {
            _firstCall = false;
            _loc1_ = shellApi.adManager;
            _loc1_.prepSceneForAds(this);
            if(shellApi.adManager.checkAdScene(this,this.addGroups))
            {
               return;
            }
         }
         super.addGroups();
         addUI(this.uiLayer);
      }
      
      protected function addUI(param1:Sprite) : void
      {
         super.addChildGroup(new SceneUIGroup(super.overlayContainer,param1));
      }
      
      private function addAntFarm() : void
      {
         if(SmartFoxManager.TEST_MODE_ON && shellApi.smartFox.currentZone == AppConfig.multiplayerZone && shellApi.sceneName != "Arcade")
         {
            if(AppConfig.debug)
            {
               trace("   ---------------------------------");
               trace("   [ ...   Add AntGroup At 1   ... ]");
               trace("   ---------------------------------");
            }
            shellApi.smartFoxManager.updateLocation();
            super.addChildGroup(new SFAntGroup()) as SFAntGroup;
         }
         else
         {
            shellApi.smartFoxManager.loggedIn.addOnce(enableAntFarmOnLogin);
         }
      }
      
      private function enableAntFarmOnLogin() : void
      {
         if(SmartFoxManager.TEST_MODE_ON && shellApi.sceneName != "Arcade")
         {
            if(AppConfig.debug)
            {
               trace("   ---------------------------------");
               trace("   [ ...   Add AntGroup At 2   ... ]");
               trace("   ---------------------------------");
            }
            shellApi.smartFoxManager.updateLocation();
            super.addChildGroup(new SFAntGroup()) as SFAntGroup;
         }
      }
   }
}

