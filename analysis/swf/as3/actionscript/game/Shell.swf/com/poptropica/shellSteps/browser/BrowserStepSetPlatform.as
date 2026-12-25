package com.poptropica.shellSteps.browser
{
   import com.poptropica.AppConfig;
   import com.poptropica.platformSpecific.browser.BrowserPlatform;
   import game.util.PlatformUtils;
   
   public class BrowserStepSetPlatform extends ShellStep
   {
      
      public function BrowserStepSetPlatform()
      {
         super();
      }
      
      override protected function build() : void
      {
         AppConfig.mobile = false;
         AppConfig.forceMobile = false;
         AppConfig.minimumQuality = 50;
         this.shellApi.platform = new BrowserPlatform();
         if(PlatformUtils.inBrowser)
         {
            AppConfig.networkAllowed = true;
            AppConfig.storeToExternal = true;
            AppConfig.retrieveFromExternal = true;
            AppConfig.adsActive = true;
            AppConfig.adsFromCMS = true;
         }
         built();
      }
   }
}

