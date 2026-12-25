package com.poptropica.shells.browser
{
   import com.poptropica.shellSteps.browser.BrowserStepFileIO;
   import com.poptropica.shellSteps.browser.BrowserStepSetPlatform;
   import com.poptropica.shellSteps.shared.ConfigureGame;
   import com.poptropica.shellSteps.shared.CreateCoreManagers;
   import com.poptropica.shellSteps.shared.DetermineQualityLevel;
   import com.poptropica.shellSteps.shared.LongTermMemoryRestore;
   import com.poptropica.shellSteps.shared.SetupErrorHandling;
   import com.poptropica.shellSteps.shared.SetupInjection;
   import com.poptropica.shellSteps.shared.SetupManifestCheck;
   import com.poptropica.shells.browser.steps.BrowserGetUserPrefs;
   import com.poptropica.shells.browser.steps.BrowserStepCreateConnection;
   import com.poptropica.shells.browser.steps.BrowserStepCreateGame;
   import com.poptropica.shells.browser.steps.BrowserStepGetFirstScene;
   import com.poptropica.shells.browser.steps.BrowserStepGetMemberStatus;
   import com.poptropica.shells.browser.steps.BrowserStepGetPlayerData;
   import com.poptropica.shells.browser.steps.BrowserStepGetTribeFromServer;
   import com.poptropica.shells.browser.steps.BrowserStepRestoreGlobalItems;
   import com.poptropica.shells.browser.steps.BrowserStepSetActiveProfile;
   import com.poptropica.shells.browser.steps.BrowserStepSetupCampaigns;
   import com.poptropica.shells.browser.steps.BrowserStepStartGame;
   import com.poptropica.shells.browser.steps.BrowserStepSyncProfileFromLSO;
   import com.poptropica.shells.shared.steps.CreatePartKeys;
   import com.poptropica.shells.shared.steps.CreateTracker;
   
   public class BrowserShell extends Shell
   {
      
      public function BrowserShell()
      {
         super();
      }
      
      override protected function construct() : void
      {
         this.addStep(new SetupErrorHandling());
         this.addStep(new SetupInjection());
         this.addStep(new BrowserStepSetPlatform());
         this.addStep(new CreateCoreManagers());
         this.addStep(new LongTermMemoryRestore());
         this.addStep(new BrowserStepFileIO());
         this.addStep(new SetupManifestCheck());
         this.addStep(new BrowserStepCreateConnection());
         this.addStep(new ConfigureGame());
         this.addStep(new BrowserStepSetupCampaigns());
         this.addStep(new BrowserStepSetActiveProfile());
         this.addStep(new DetermineQualityLevel());
         this.addStep(new CreatePartKeys());
         this.addStep(new BrowserStepSyncProfileFromLSO());
         this.addStep(new BrowserStepGetMemberStatus());
         this.addStep(new BrowserStepCreateGame());
         this.addStep(new BrowserStepGetPlayerData());
         this.addStep(new CreateTracker());
         this.addStep(new BrowserStepRestoreGlobalItems());
         this.addStep(new BrowserStepGetTribeFromServer());
         this.addStep(new BrowserGetUserPrefs());
         this.addStep(new BrowserStepGetFirstScene());
         this.addStep(new BrowserStepStartGame());
         build();
      }
   }
}

