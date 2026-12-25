package com.poptropica.shells.shared.steps
{
   import com.poptropica.AppConfig;
   import engine.managers.FileManager;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import game.data.ads.AdData;
   import game.managers.ads.AdManager;
   import game.managers.ads.AdManagerBrowser;
   import game.managers.interfaces.IAdManager;
   import game.util.PlatformUtils;
   
   public class SetupCampaigns extends ShellStep
   {
      
      protected var _adTypes:Array;
      
      protected var _adManager:AdManager;
      
      public function SetupCampaigns()
      {
         super();
      }
      
      override protected function build() : void
      {
         if(AppConfig.adsActive)
         {
            shellApi.logWWW("Shell :: " + this + " :: Ads are turned ON");
            setAdTypes();
            _adManager = createAdManager();
            _adManager.init(_adTypes);
            setupCampaigns();
         }
         else
         {
            shellApi.logWWW("Shell :: " + this + " :: Ads are turned OFF");
            built();
         }
      }
      
      protected function setAdTypes() : void
      {
         _adTypes = ["Main Street","Billboard","AutoCard","Vendor Cart","Wrapper","NPC Friend","Web Photo Booth","Web Mini Game"];
      }
      
      protected function createAdManager() : AdManager
      {
         return shellApi.addManager(new AdManagerBrowser(),IAdManager) as AdManager;
      }
      
      protected function setupCampaigns() : void
      {
         shellApi.logWWW("SetupCampaigns::setupCampaigns()");
         if(determinePullFromCMS())
         {
            shellApi.logWWW("we are pulling from CMS, so no adlocal. done");
            doneWithCampaigns();
         }
         else if(AppConfig.debug)
         {
            shellApi.logWWW("not pulling from CMS, so load local");
            loadLocalDataXML();
         }
         else
         {
            shellApi.logWWW("SetupCampaigns : network not available, cannot retrieve active campaigns from CMS.");
            built();
         }
      }
      
      protected function determinePullFromCMS() : Boolean
      {
         return shellApi.networkAvailable() && AppConfig.adsFromCMS;
      }
      
      protected function loadLocalDataXML() : void
      {
         shellApi.logWWW(this," :: DEBUG :: loadLocalDataXML : uses campaigns from local xml");
         var ldr:URLLoader = new URLLoader();
         ldr.addEventListener("complete",gotLocalDataXML);
         var fileManager:FileManager = shellApi.getManager(FileManager) as FileManager;
         shellApi.logWWW("SetupCampaigns::loadLocalDataXML() will load",fileManager.dataPrefix + "limited/localAdData.xml");
         ldr.load(new URLRequest(fileManager.dataPrefix + "limited/localAdData.xml"));
      }
      
      private function gotLocalDataXML(event:Event) : void
      {
         var children:XMLList = null;
         var fileManager:FileManager = null;
         var j:int = 0;
         var adData:AdData = null;
         var delimiterIndex:int = 0;
         var addToList:Boolean = false;
         var xml:XML = new XML(event.currentTarget.data);
         shellApi.logWWW("SetupCampaigns::gotLocalDataXML()",xml ? xml.toXMLString() : "xml is null");
         var localAdData:Vector.<AdData> = new Vector.<AdData>();
         if(xml)
         {
            children = xml.children();
            shellApi.logWWW("xml has",children ? children.length() : "ZERO","children");
            fileManager = shellApi.fileManager;
            for(j = children.length() - 1; j != -1; )
            {
               shellApi.logWWW("child",j,(children[j] as XML).toXMLString());
               adData = new AdData();
               adData.parseLocalXML(children[j] as XML);
               shellApi.logWWW("after parsing XML, adData is",adData.toString());
               if(adData.videoFile)
               {
                  adData.campaign_file2 = adData.videoFile;
               }
               adData.island = "Custom";
               delimiterIndex = adData.campaign_name.indexOf("|");
               shellApi.logWWW("check for suffixes, index is",delimiterIndex);
               if(delimiterIndex != -1)
               {
                  shellApi.logWWW("delimiter found");
                  adData.suffix = adData.campaign_name.substr(delimiterIndex + 1);
                  shellApi.logWWW("suffix is",adData.suffix);
                  adData.campaign_name = adData.campaign_name.substr(0,delimiterIndex);
                  shellApi.logWWW("campaign name is",adData.campaign_name);
               }
               else
               {
                  shellApi.logWWW("no delimiter found");
                  if(AppConfig.mobile)
                  {
                     adData.suffix = "Mobile";
                  }
                  else
                  {
                     adData.suffix = "Web";
                  }
               }
               addToList = PlatformUtils.isMobileOS ? adData.isMobileType() : !adData.isMobileType();
               if(addToList)
               {
                  shellApi.logWWW("adding",JSON.stringify(adData),"to localAdData");
                  localAdData.push(adData);
               }
               j--;
            }
            shellApi.logWWW(localAdData,"goes off to AdManager");
            _adManager.updateAdData(localAdData);
            doneWithCampaigns();
         }
         else
         {
            shellApi.logWWW(this," :: ERROR :: gotLocalDataXML : there was no xml.");
            doneWithCampaigns();
         }
      }
      
      protected function doneWithCampaigns() : void
      {
         var fileManager:FileManager = shellApi.getManager(FileManager) as FileManager;
         shellApi.logWWW("SetupCampaigns::doneWithCampaigns() will load settings from",fileManager.dataPrefix + "limited/adSettings.xml");
         fileManager.loadFile(fileManager.dataPrefix + "limited/adSettings.xml",gotAdSettingsXML);
      }
      
      protected function gotAdSettingsXML(xmlServer:XML, xmlStorage:XML = null, param:Object = null) : void
      {
         shellApi.logWWW("SetupCampaigns::gotAdSettingsXML() received",xmlServer.toXMLString());
         AdManager(shellApi.adManager).gotAdSettingsXML(xmlServer);
         shellApi.logWWW("handed that XML off to AdManager, so we\'re all built");
         built();
      }
   }
}

