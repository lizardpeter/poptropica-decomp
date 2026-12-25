package game.managers.islandSetupCommands
{
   import engine.ShellApi;
   import engine.command.CommandStep;
   import game.data.profile.ProfileData;
   import game.managers.PhotoManager;
   
   public class RestoreFromProfile extends CommandStep
   {
      
      private var _profileData:ProfileData;
      
      private var _island:String;
      
      private var _shellApi:ShellApi;
      
      private var _newIsland:Boolean;
      
      public function RestoreFromProfile(param1:ProfileData, param2:String, param3:ShellApi, param4:Boolean = true)
      {
         super();
         _profileData = param1;
         _island = param2;
         _shellApi = param3;
         _newIsland = param4;
      }
      
      override public function execute() : void
      {
         var _loc1_:PhotoManager = null;
         if(_newIsland)
         {
            if(_profileData.events[_island] != null)
            {
               trace("RestoreFromProfile :: restoring events");
               _shellApi.gameEventManager.restore(_profileData.events,_island);
            }
            if(_profileData.items[_island] != null)
            {
               trace("RestoreFromProfile :: restoring items");
               _shellApi.itemManager.restoreSets(_profileData.items,_island);
            }
            if(_profileData.photos[_island] != null)
            {
               trace("RestoreFromProfile :: restoring photos");
               _loc1_ = _shellApi.getManager(PhotoManager) as PhotoManager;
               if(_loc1_)
               {
                  _loc1_.restore(_profileData.photos,_island);
               }
            }
         }
         super.complete();
      }
   }
}

