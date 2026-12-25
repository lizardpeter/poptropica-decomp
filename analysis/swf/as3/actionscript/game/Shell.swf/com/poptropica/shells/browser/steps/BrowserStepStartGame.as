package com.poptropica.shells.browser.steps
{
   import com.poptropica.shellSteps.shared.StartGame;
   import game.managers.ProfileManager;
   
   public class BrowserStepStartGame extends StartGame
   {
      
      public function BrowserStepStartGame()
      {
         super();
         stepDescription = "Starting game";
      }
      
      override protected function build() : void
      {
         this.shell._tickProvider.start();
         checkForAdInteriorScene();
         super.loadFirstScene();
         built();
      }
      
      private function checkForAdInteriorScene() : void
      {
         var dest:Array = null;
         var profileManager:ProfileManager = ProfileManager(this.shellApi.getManager(ProfileManager));
         if(profileManager.active.scene)
         {
            dest = profileManager.active.scene.split("|");
            if(dest.length > 1)
            {
               profileManager.active.scene = dest[0];
            }
         }
      }
   }
}

