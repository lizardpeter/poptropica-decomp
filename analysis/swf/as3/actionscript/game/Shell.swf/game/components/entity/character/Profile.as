package game.components.entity.character
{
   import ash.core.Component;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.profile.ProfileData;
   import game.managers.ProfileManager;
   
   public class Profile extends Component
   {
      
      public var profileData:ProfileData;
      
      private var _profileManager:ProfileManager;
      
      private var _lookConverter:LookConverter;
      
      public function Profile(param1:ProfileManager, param2:ProfileData = null)
      {
         super();
         this.profileData = param2;
         _profileManager = param1;
         _lookConverter = new LookConverter();
      }
      
      public function saveLook(param1:LookData) : void
      {
         profileData.look = _lookConverter.playerLookFromLookData(param1);
         save();
      }
      
      public function save() : void
      {
         _profileManager.save();
      }
   }
}

