package game.scenes.lands.shared.plugins
{
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.groups.LandUIGroup;
   
   public class RealmsAdPlugin
   {
      
      protected var _campaignName:String;
      
      protected var _uiFileName:String;
      
      protected var _realmsPopupFileName:String;
      
      protected var landGroup:LandGroup;
      
      protected var uiGroup:LandUIGroup;
      
      public function RealmsAdPlugin()
      {
         super();
      }
      
      public function get campaignName() : String
      {
         return this._campaignName;
      }
      
      public function get uiFileName() : String
      {
         return this._uiFileName;
      }
      
      public function get realmsPopupFileName() : String
      {
         return this._realmsPopupFileName;
      }
      
      public function init(group:LandGroup) : void
      {
         this.landGroup = group;
         this.uiGroup = this.landGroup.getUIGroup();
      }
      
      public function destroy() : void
      {
      }
   }
}

