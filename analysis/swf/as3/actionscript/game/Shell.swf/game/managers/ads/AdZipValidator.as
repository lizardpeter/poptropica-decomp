package game.managers.ads
{
   import com.poptropica.AppConfig;
   import engine.Manager;
   import engine.ShellApi;
   import engine.util.Command;
   import game.data.ads.CampaignData;
   import game.data.dlc.DLCContentData;
   import game.utils.AdUtils;
   
   public class AdZipValidator extends Manager
   {
      
      private var _shellApi:ShellApi;
      
      private var _callback:Function;
      
      private var _dlcData:DLCContentData;
      
      private var _campaignName:String;
      
      private var _adFailure:Boolean = false;
      
      private var _fileLoadCounter:int;
      
      private var _totalFilesLoaded:int = 0;
      
      public function AdZipValidator(shellApi:ShellApi, dlcData:DLCContentData, callback:Function)
      {
         super();
         _shellApi = shellApi;
         _dlcData = dlcData;
         _campaignName = dlcData.contentId;
         _callback = callback;
         var path:String = "data/limited/" + _campaignName + "/zipmanifest.xml";
         if(_shellApi.fileManager.verifyFileLocation(path,true) == null)
         {
            trace("AdValidation: Manifest file not found locally: " + _campaignName);
            doneValidation(false);
         }
         else
         {
            _shellApi.loadFile(path,manifestLoaded);
         }
      }
      
      private function manifestLoaded(manifest:XML) : void
      {
         if(manifest == null)
         {
            trace("AdValidation: Failure to load ad manifest: " + _campaignName);
            doneValidation(false);
         }
         else
         {
            processManifest(manifest);
         }
      }
      
      private function processManifest(manifest:XML) : void
      {
         var campaignFile:String = null;
         var versionFile:String = null;
         var fileList:Array = AdUtils.getManifestList(manifest);
         _fileLoadCounter = 0;
         var failure:Boolean = false;
         for each(var url:String in fileList)
         {
            if(_shellApi.fileManager.verifyFileLocation(url,true) == null)
            {
               trace("AdValidation: File not found locally: " + _campaignName + " " + url);
               failure = true;
            }
            else if(!failure)
            {
               if(url.indexOf("/campaign.xml") != -1)
               {
                  campaignFile = url;
                  _fileLoadCounter++;
               }
               else if(url.indexOf("/version.xml") != -1)
               {
                  versionFile = url;
                  _fileLoadCounter++;
               }
            }
         }
         if(failure)
         {
            doneValidation(false);
         }
         else if(_fileLoadCounter == 0)
         {
            doneValidation(true);
         }
         else
         {
            if(campaignFile)
            {
               _shellApi.loadFile(campaignFile,Command.create(campaignFileLoaded,campaignFile));
            }
            if(versionFile)
            {
               _shellApi.loadFile(versionFile,Command.create(versionFileLoaded,versionFile));
            }
         }
      }
      
      private function campaignFileLoaded(campaignXml:XML, url:String) : void
      {
         var campaignData:CampaignData = null;
         var arr:Array = null;
         var campaignId:String = null;
         var isValid:Boolean = campaignXml != null && campaignXml != "";
         if(isValid)
         {
            campaignData = new CampaignData(campaignXml);
            arr = url.split("/");
            campaignId = arr[arr.length - 2];
            campaignData.campaignId = campaignId;
            AdManager(_shellApi.adManager).addActiveCampaign(campaignData);
            trace("AdValidation: campaign data created for: " + campaignId);
         }
         adFileLoaded(isValid,url);
      }
      
      private function versionFileLoaded(versionXml:XML, url:String) : void
      {
         var versionNum:String = null;
         var appVersion:String = null;
         var versionArray:Array = null;
         var compareNum:int = 0;
         var buildArray:Array = null;
         var buildNum:int = 0;
         var _loc11_:int = 0;
         var _loc10_:XMLList = versionXml.children();
         for each(var node:XML in _loc10_)
         {
            versionNum = String(node.valueOf());
            appVersion = AppConfig.appVersionNumber;
            if(appVersion == null)
            {
               appVersion = versionNum;
            }
            trace("AdValidation: comparing version " + versionNum + " against build number " + appVersion);
            versionArray = versionNum.split(".");
            compareNum = 1000000 * int(versionArray[0]) + 1000 * int(versionArray[1]) + int(versionArray[2]);
            buildArray = appVersion.split(".");
            buildNum = 1000000 * int(buildArray[0]) + 1000 * int(buildArray[1]) + int(buildArray[2]);
            if(buildNum < compareNum)
            {
               trace("AdValidation: fail: current build number is less then version number for ad zip");
               doneValidation(false);
               return;
            }
            adFileLoaded(versionXml != null,url);
         }
      }
      
      private function adFileLoaded(hasData:Boolean, url:String) : void
      {
         if(!_adFailure)
         {
            if(!hasData)
            {
               trace("AdValidation: File failed to load: " + _campaignName + " " + url);
               doneValidation(false);
            }
            else
            {
               _totalFilesLoaded++;
               trace("AdValidation: File loaded successfully: " + _campaignName + " " + url);
               if(_totalFilesLoaded == _fileLoadCounter)
               {
                  doneValidation(true);
               }
            }
         }
         else
         {
            _shellApi.deleteFiles([url]);
         }
      }
      
      private function doneValidation(success:Boolean) : void
      {
         if(success)
         {
            trace("AdValidation: SUCCESS: " + _campaignName);
            _shellApi.dlcManager.setContentValid(_campaignName,true);
            if(_shellApi.profileManager.active.campaigns.indexOf(_campaignName) == -1)
            {
               trace("AdValidation: adding campaign to active profile: " + _campaignName);
               _shellApi.profileManager.active.campaigns.push(_campaignName);
               _shellApi.profileManager.save();
            }
         }
         else
         {
            trace("AdValidation: validation FAILED: " + _campaignName);
            _adFailure = true;
            _shellApi.dlcManager.setContentValid(_campaignName,false);
            AdManagerMobile(_shellApi.adManager).deleteCampaign(_campaignName);
         }
         _callback(_dlcData);
         destroy();
      }
      
      private function destroy() : void
      {
         _shellApi = null;
         _callback = null;
         _dlcData = null;
      }
   }
}

