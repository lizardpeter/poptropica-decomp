package com.poptropica.shellSteps.shared
{
   import game.managers.ProfileManager;
   import game.util.DataUtils;
   
   public class SetActiveProfile extends ShellStep
   {
      
      public function SetActiveProfile()
      {
         super();
         stepDescription = "Setting up player profile";
      }
      
      override protected function build() : void
      {
         determineActiveProfile();
         built();
      }
      
      protected function determineActiveProfile(param1:String = "", param2:Boolean = false) : void
      {
         var _loc3_:ProfileManager = ProfileManager(this.shellApi.getManager(ProfileManager));
         if(!DataUtils.validString(param1))
         {
            param1 = "default1";
         }
         if(param2 || !_loc3_.checkForProfile(param1))
         {
            _loc3_.clear(param1);
            trace("SetActiveProfile Step : no profile for given login, creating new one.");
         }
         else
         {
            trace("SetActiveProfile Step : profile found for " + param1);
         }
         _loc3_.activeLogin = param1;
      }
   }
}

