package com.poptropica.shellSteps.shared
{
   import game.managers.ItemManager;
   import game.managers.ProfileManager;
   import game.managers.interfaces.IItemManager;
   
   public class RestoreGlobalItems extends ShellStep
   {
      
      public function RestoreGlobalItems()
      {
         super();
         stepDescription = "Restoring inventory";
      }
      
      override protected function build() : void
      {
         restoreGlobalItemsFromProfile();
         super.built();
      }
      
      public function restoreGlobalItemsFromProfile() : void
      {
         var _loc1_:ProfileManager = shellApi.getManager(ProfileManager) as ProfileManager;
         var _loc2_:ItemManager = shellApi.getManager(IItemManager) as ItemManager;
         if(_loc1_.active.items)
         {
            if(_loc1_.active.items["store"])
            {
               _loc2_.restoreSets(_loc1_.active.items,"store");
            }
            if(_loc1_.active.items["custom"])
            {
               _loc2_.restoreSets(_loc1_.active.items,"custom");
            }
         }
      }
   }
}

