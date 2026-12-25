package com.poptropica.shellSteps.shared
{
   import com.poptropica.AppConfig;
   import game.managers.ProfileManager;
   import game.managers.interfaces.IIslandManager;
   import game.util.ClassUtils;
   
   public class StartGame extends ShellStep
   {
      
      public function StartGame()
      {
         super();
      }
      
      override protected function build() : void
      {
         this.shell._tickProvider.start();
         loadFirstScene();
         built();
      }
      
      protected function loadFirstScene() : void
      {
         var _loc4_:String = null;
         var _loc3_:Class = null;
         var _loc1_:IIslandManager = this.shellApi.getManager(IIslandManager) as IIslandManager;
         var _loc2_:ProfileManager = ProfileManager(this.shellApi.getManager(ProfileManager));
         if(!(AppConfig.debug && !_loc1_.gameData.autoLoadFirstScene))
         {
            _loc4_ = _loc2_.active.scene.split("|")[0];
            _loc3_ = ClassUtils.getClassByName(_loc4_);
            _loc1_.loadScene(_loc3_,_loc2_.active.lastX,_loc2_.active.lastY,_loc2_.active.lastDirection);
         }
      }
   }
}

