package com.poptropica.shells.browser.steps
{
   import com.poptropica.AppConfig;
   import game.data.comm.PopResponse;
   import game.managers.ProfileManager;
   import game.proxy.DataStoreRequest;
   import game.proxy.IDataStore2;
   import game.util.PerformanceUtils;
   
   public class BrowserGetUserPrefs extends ShellStep
   {
      
      public function BrowserGetUserPrefs()
      {
         super();
         stepDescription = "Setting user preferences";
      }
      
      override protected function build() : void
      {
         var req:DataStoreRequest = null;
         if(shellApi.profileManager.active.isGuest)
         {
            built();
         }
         else
         {
            req = DataStoreRequest.settingsRetrievalRequest();
            req.requestTimeoutMillis = 1000;
            (shellApi.siteProxy as IDataStore2).call(req,onSettingsPanelPrefs);
         }
      }
      
      private function onSettingsPanelPrefs(result:PopResponse) : void
      {
         var profileManager:ProfileManager = null;
         if(result)
         {
            if(12 != result.status)
            {
               if(result.succeeded)
               {
                  if(result.data != null && result.data.fields != null)
                  {
                     profileManager = shellApi.profileManager;
                     if(result.data.fields.musicVolume)
                     {
                        profileManager.active.musicVolume = result.data.fields.musicVolume;
                        profileManager.active.ambientVolume = result.data.fields.musicVolume;
                     }
                     if(result.data.fields.effectsVolume)
                     {
                        profileManager.active.effectsVolume = result.data.fields.effectsVolume;
                     }
                     if(result.data.fields.dialogSpeed)
                     {
                        profileManager.active.dialogSpeed = result.data.fields.dialogSpeed;
                     }
                     else
                     {
                        profileManager.setDialogSpeedByAge();
                     }
                     if(result.data.fields.qualityLevel)
                     {
                        if(!isNaN(Number(result.data.fields.qualityLevel)) && Number(result.data.fields.qualityLevel) > -1)
                        {
                           profileManager.active.qualityOverride = Math.max(AppConfig.minimumQuality,Number(result.data.fields.qualityLevel));
                           PerformanceUtils.qualityLevel = profileManager.active.qualityOverride;
                           PerformanceUtils.determineAndSetVectorQuality();
                           PerformanceUtils.determineAndSetDefaultBitmapQuality();
                        }
                     }
                     if(result.data.fields.language)
                     {
                        profileManager.active.preferredLanguage = result.data.fields.language;
                     }
                     profileManager.save();
                  }
               }
            }
         }
         built();
      }
   }
}

