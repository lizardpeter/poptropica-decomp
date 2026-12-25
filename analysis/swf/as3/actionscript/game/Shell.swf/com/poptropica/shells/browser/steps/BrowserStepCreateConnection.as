package com.poptropica.shells.browser.steps
{
   import com.poptropica.shellSteps.shared.CreateConnection;
   import game.data.CommunicationData;
   import game.proxy.ILegacyDataManager;
   import game.proxy.browser.DataStoreProxyPopBrowser;
   import game.proxy.browser.LegacyDataManager;
   import game.util.PlatformUtils;
   
   public class BrowserStepCreateConnection extends CreateConnection
   {
      
      public function BrowserStepCreateConnection()
      {
         super();
         stepDescription = "Establishing communications";
         super.dataStoreClass = DataStoreProxyPopBrowser;
      }
      
      override protected function createConnection(commConfigXml:XML = null) : void
      {
         super.createConnection(commConfigXml);
         shellApi.addManager(new LegacyDataManager(),ILegacyDataManager);
      }
      
      override protected function setupHosts(commData:CommunicationData, commConfigXML:XML) : void
      {
         if(!PlatformUtils.inBrowser)
         {
            super.setupHosts(commData,commConfigXML);
         }
         else
         {
            commData.deriveBrowserHost();
            commData.fileHost = commData.staticHost = commData.gameHost;
         }
      }
   }
}

