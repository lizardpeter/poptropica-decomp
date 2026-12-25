package com.poptropica.shells.browser.steps
{
   import com.poptropica.shells.shared.steps.SetupCampaigns;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.SharedObject;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import game.managers.ads.AdManager;
   import game.managers.ads.AdManagerBrowser;
   import game.managers.interfaces.IAdManager;
   import game.util.ProxyUtils;
   
   public class BrowserStepSetupCampaigns extends SetupCampaigns
   {
      
      public function BrowserStepSetupCampaigns()
      {
         super();
         stepDescription = "Setting up ad campaigns";
      }
      
      override protected function createAdManager() : AdManager
      {
         return shellApi.addManager(new AdManagerBrowser(),IAdManager) as AdManagerBrowser;
      }
      
      override protected function doneWithCampaigns() : void
      {
         var request:URLRequest = null;
         var urlLoader:URLLoader = null;
         trace("CurrentCampaigns: " + ProxyUtils.as2lso.data.currentcampaigns);
         if(ProxyUtils.as2lso.data.currentcampaigns == null)
         {
            request = new URLRequest(this.shellApi.siteProxy.secureHost + "/time_limited_is_active.php");
            urlLoader = new URLLoader();
            urlLoader.addEventListener("complete",currentCampaignsSuccess);
            urlLoader.addEventListener("ioError",currentCampaignsError);
            request.method = "POST";
            urlLoader.load(request);
         }
         else
         {
            super.doneWithCampaigns();
         }
      }
      
      private function currentCampaignsSuccess(e:Event) : void
      {
         var jsonData:Object = null;
         var lso:SharedObject = null;
         trace("CurrentCampaigns data retrieved: " + e.currentTarget.data);
         var loadVars:URLVariables = new URLVariables(e.currentTarget.data);
         if(loadVars.answer == "ok")
         {
            try
            {
               jsonData = JSON.parse(loadVars.json);
               trace("CurrentCampaigns: " + jsonData);
               lso = ProxyUtils.as2lso;
               lso.data.currentcampaigns = jsonData;
               lso.flush();
            }
            catch(error:Object)
            {
               trace("CurrentCampaigns JSON Parse Error :: " + error);
            }
         }
         else
         {
            trace("CurrentCampaigns: retrieval error");
         }
         super.doneWithCampaigns();
      }
      
      private function currentCampaignsError(e:IOErrorEvent) : void
      {
         trace("CurrentCampaigns: server error");
         super.doneWithCampaigns();
      }
   }
}

