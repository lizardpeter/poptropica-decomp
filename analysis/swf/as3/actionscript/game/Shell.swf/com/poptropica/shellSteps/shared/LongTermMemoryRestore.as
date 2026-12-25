package com.poptropica.shellSteps.shared
{
   import com.poptropica.AppConfig;
   import game.managers.LongTermMemoryManager;
   import game.managers.ProfileManager;
   
   public class LongTermMemoryRestore extends ShellStep
   {
      
      public function LongTermMemoryRestore()
      {
         super();
         stepDescription = "Restoring Long Term Memory";
      }
      
      override protected function build() : void
      {
         var _loc1_:LongTermMemoryManager = shellApi.addManager(new LongTermMemoryManager()) as LongTermMemoryManager;
         this.shellApi.addManager(new ProfileManager());
         if(AppConfig.resetData)
         {
            ProfileManager(this.shellApi.getManager(ProfileManager)).clear();
         }
         built();
      }
   }
}

