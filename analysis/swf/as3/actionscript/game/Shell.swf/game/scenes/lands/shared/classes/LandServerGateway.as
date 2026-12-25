package game.scenes.lands.shared.classes
{
   import engine.ShellApi;
   import engine.util.Command;
   import flash.utils.ByteArray;
   import game.data.comm.PopResponse;
   import game.proxy.PopDataStoreRequest;
   
   public class LandServerGateway
   {
      
      private const LAND_DATA_FIELD:String = "landData";
      
      private var savedData:Object;
      
      private var shellApi:ShellApi;
      
      public function LandServerGateway(shell:ShellApi)
      {
         super();
         this.shellApi = shell;
      }
      
      public function loadUserVars(callback:Function) : void
      {
         if(this.savedData)
         {
            this.shellApi.logWWW("FOUND USER VARS IN LSO");
            for(var s:String in this.savedData)
            {
               this.shellApi.logWWW("prop: " + s + ": " + this.savedData[s]);
            }
            if(this.savedData.poptanium == null)
            {
               this.savedData.poptanium = 0;
               this.savedData.savedPoptanium = 0;
            }
            else if(this.savedData.savedPoptanium == null)
            {
               this.savedData.savedPoptanium = this.savedData.poptanium;
            }
            if(this.savedData.experience == null)
            {
               this.savedData.experience = 0;
               this.savedData.savedExperience = 0;
            }
            else if(this.savedData.savedExperience == null)
            {
               this.savedData.savedExperience = this.savedData.experience;
            }
            if(Boolean(callback))
            {
               callback(this.savedData,null);
            }
         }
         else
         {
            this.savedData = {};
            this.savedData.savedPoptanium = this.savedData.poptanium = 0;
            this.savedData.savedExperience = this.savedData.experience = 0;
            shellApi.siteProxy.retrieve(PopDataStoreRequest.userStatsRetrievalRequest(),Command.create(this.userVarsLoaded,callback));
         }
      }
      
      private function userVarsLoaded(response:PopResponse, callback:Function) : void
      {
         if(!response.isValid || !response.succeeded)
         {
            this.shellApi.logWWW("USER VARS CALL FAILED: " + response.error);
            if(Boolean(callback))
            {
               callback(this.savedData,response.error);
            }
            return;
         }
         if(response.data.poptanium != null)
         {
            this.savedData.poptanium = this.savedData.savedPoptanium = response.data.poptanium;
         }
         if(response.data.experience != null)
         {
            this.savedData.experience = this.savedData.savedExperience = response.data.experience;
         }
         this.shellApi.setUserField("landData",this.savedData,this.shellApi.island);
         if(Boolean(callback))
         {
            callback(this.savedData,null);
         }
      }
      
      public function sendOrwellData(img:ByteArray, gameXML:XML) : void
      {
      }
      
      public function saveResources(poptanium:int, experience:int) : void
      {
         var popChange:int = poptanium - this.savedData.savedPoptanium;
         var expChange:int = experience - this.savedData.savedExperience;
         if(popChange == 0 && expChange == 0)
         {
            return;
         }
         this.savedData.poptanium = this.savedData.savedPoptanium = poptanium;
         this.savedData.experience = this.savedData.savedExperience = experience;
         shellApi.siteProxy.store(PopDataStoreRequest.userStatsStorageRequest(popChange,expChange),this.onUserVarSaved);
         this.shellApi.setUserField("landData",this.savedData,this.shellApi.island);
      }
      
      public function cacheResourceType(type:ResourceType) : void
      {
         if(type.type == "poptanium")
         {
            this.savedData.poptanium = type.count;
         }
         else if(type.type == "experience")
         {
            this.savedData.experience = type.count;
         }
         this.shellApi.setUserField("landData",this.savedData,this.shellApi.island,false,null,false);
      }
      
      public function saveResourceType(type:ResourceType) : void
      {
         var change:int = 0;
         if(type.type == "poptanium")
         {
            change = type.count - this.savedData.savedPoptanium;
            if(change == 0)
            {
               return;
            }
            shellApi.siteProxy.store(PopDataStoreRequest.userPoptaniumChangeRequest(change),this.onUserVarSaved);
            this.savedData.poptanium = this.savedData.savedPoptanium = type.count;
         }
         else if(type.type == "experience")
         {
            change = type.count - this.savedData.savedExperience;
            if(change == 0)
            {
               return;
            }
            shellApi.siteProxy.store(PopDataStoreRequest.userExperienceChangeRequest(change),this.onUserVarSaved);
            this.savedData.experience = this.savedData.savedExperience = type.count;
         }
         this.shellApi.setUserField("landData",this.savedData,this.shellApi.island);
      }
      
      private function onUserVarSaved(result:PopResponse) : void
      {
         if(!result.succeeded)
         {
            this.shellApi.logWWW("USER VARS SAVE FAIL: " + result.error);
         }
         else
         {
            this.shellApi.logWWW("USER VARS SAVED: " + result.toString());
         }
      }
   }
}

