package game.managers
{
   import ash.core.Entity;
   import engine.Manager;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.data.bundles.BundleDLCData;
   import game.data.bundles.BundleData;
   import game.data.display.AssetData;
   import game.data.dlc.DLCContentData;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class BundleManager extends Manager
   {
      
      private static const BUNDLE_BASE:String = "bundleBase";
      
      private static const BUNDLE_ICON:String = "bundleIcon";
      
      private var _bundlesLoadedHandler:Function;
      
      private var _loadingBundles:int = 0;
      
      private var _activeBundles:Vector.<BundleDLCData>;
      
      private var _inactiveBundles:Vector.<BundleDLCData>;
      
      private var _bundleDatas:Vector.<BundleData>;
      
      private var _bundlesListed:Boolean = false;
      
      private var _bundlesContentLoaded:Boolean = false;
      
      private const BASE_ASSET:String = "bundles/bundle_base/swf";
      
      private const BUNDLE_PATH:String = "bundles/";
      
      private const DLC_BUNDLE_PATH:String = "dlc/bundles/";
      
      private const CONTENT_DATA:String = "bundles.xml";
      
      private const FILE_DATA:String = "zipCheckSums.xml";
      
      private const MAX_BUNDLE_NUM:int = 7;
      
      public function BundleManager()
      {
         super();
      }
      
      override protected function construct() : void
      {
         _activeBundles = new Vector.<BundleDLCData>();
         _inactiveBundles = new Vector.<BundleDLCData>();
         super.construct();
      }
      
      public function setup(completeHandler:Function = null, loadContent:Boolean = false, loadBundleData:Boolean = false) : void
      {
         var callback:Function = completeHandler;
         if(!_bundlesListed)
         {
            if(loadContent)
            {
               if(loadBundleData)
               {
                  callback = Command.create(this.getBundlesContent,Command.create(this.loadActiveBundleDatas,completeHandler));
               }
               else
               {
                  callback = Command.create(this.getBundlesContent,completeHandler);
               }
            }
            shellApi.loadFile(shellApi.dataPrefix + "dlc/bundles/" + "bundles.xml",parseBundlesConfig,callback);
         }
         else if(!_bundlesContentLoaded && loadContent)
         {
            if(loadBundleData)
            {
               callback = Command.create(this.loadActiveBundleDatas,completeHandler);
            }
            this.getBundlesContent(callback);
         }
         else if(loadBundleData)
         {
            this.loadActiveBundleDatas(completeHandler);
         }
         else if(completeHandler != null)
         {
            completeHandler();
         }
      }
      
      private function parseBundlesConfig(bundlesConfigXml:XML, completeHandler:Function = null) : void
      {
         var bundles:XMLList = null;
         var bundleXml:XML = null;
         var numFiles:int = 0;
         var bundleDLCData:BundleDLCData = null;
         var dlcContentData:DLCContentData = null;
         var numBundles:int = 0;
         var i:int = 0;
         var j:int = 0;
         if(bundlesConfigXml != null)
         {
            if(bundlesConfigXml.target.hasOwnProperty("bundle"))
            {
               bundles = bundlesConfigXml.target.elements("bundle") as XMLList;
               numBundles = bundles.length();
               for(i = 0; i < numBundles; )
               {
                  bundleXml = bundles[i] as XML;
                  bundleDLCData = new BundleDLCData();
                  bundleDLCData.index = i;
                  bundleDLCData.id = DataUtils.getString(bundleXml.attribute("id"));
                  bundleDLCData.free = DataUtils.getBoolean(bundleXml.attribute("free"));
                  bundleDLCData.active = DataUtils.getBoolean(bundleXml.attribute("active"));
                  if(bundleDLCData.active)
                  {
                     _activeBundles.push(bundleDLCData);
                  }
                  else
                  {
                     _inactiveBundles.push(bundleDLCData);
                  }
                  if(shellApi.dlcManager != null)
                  {
                     dlcContentData = shellApi.profileManager.globalData.dlc[bundleDLCData.id];
                     if(dlcContentData == null)
                     {
                        dlcContentData = new DLCContentData();
                        dlcContentData.contentId = bundleDLCData.id;
                        dlcContentData.purchased = false;
                        shellApi.profileManager.globalData.dlc[bundleDLCData.id] = dlcContentData;
                     }
                     dlcContentData.free = bundleDLCData.free;
                     dlcContentData.storeId = DataUtils.getString(bundleXml.attribute("storeId"));
                     bundleDLCData.active = DataUtils.getString(bundleXml.attribute("active"));
                     dlcContentData.packagedFileState = DataUtils.getString(bundleXml.attribute("packagedFileState"));
                     dlcContentData.files = DataUtils.getArray(bundleXml.attribute("file"));
                  }
                  i++;
               }
               if(shellApi.dlcManager != null && _activeBundles.length + _inactiveBundles.length > 0)
               {
                  shellApi.profileManager.saveGlobalData();
                  shellApi.loadFile(shellApi.dataPrefix + "dlc/bundles/" + "zipCheckSums.xml",shellApi.dlcManager.parseCheckSumData,Command.create(zipCheckConfigLoaded,completeHandler));
                  return;
               }
               trace("BundleManager : no bundles active or inactive, were defined.");
               _bundlesListed = true;
            }
         }
         else
         {
            trace("Error :: BundleManager : parseActiveBundles : bundlesXml was not defined.");
            _bundlesListed = true;
         }
         if(completeHandler != null)
         {
            completeHandler();
         }
      }
      
      private function zipCheckConfigLoaded(completeHandler:Function = null) : void
      {
         _bundlesListed = true;
         if(completeHandler != null)
         {
            completeHandler();
         }
      }
      
      public function getBundlesContent(completeHandler:Function = null, loadAllActive:Boolean = true, loadAllOwned:Boolean = true) : void
      {
         var bundleIds:Vector.<String> = undefined;
         var bundleDLCData:BundleDLCData = null;
         var contentData:DLCContentData = null;
         var i:int = 0;
         if(shellApi.dlcManager != null)
         {
            if(loadAllActive || loadAllOwned)
            {
               if(shellApi.dlcManager != null)
               {
                  bundleIds = new Vector.<String>(0);
                  if(loadAllActive)
                  {
                     for(i = 0; i < _activeBundles.length; )
                     {
                        bundleIds.push(_activeBundles[i].id);
                        i++;
                     }
                  }
                  else
                  {
                     i = 0;
                     while(i < _activeBundles.length)
                     {
                        bundleDLCData = _activeBundles[i];
                        contentData = shellApi.dlcManager.getDLCContentData(bundleDLCData.id);
                        if(contentData != null && contentData.purchased)
                        {
                           bundleIds.push(bundleDLCData.id);
                        }
                        i++;
                     }
                  }
                  if(loadAllOwned)
                  {
                     for(i = 0; i < _inactiveBundles.length; )
                     {
                        bundleDLCData = _inactiveBundles[i];
                        contentData = shellApi.dlcManager.getDLCContentData(bundleDLCData.id);
                        if(contentData != null && contentData.purchased)
                        {
                           bundleIds.push(bundleDLCData.id);
                        }
                        i++;
                     }
                  }
                  loadBundlesContent(bundleIds,completeHandler);
               }
               else
               {
                  trace("Error :: BundleManager : loadBundleZips : DLCManager is not avaialble, thus zips cannot be laoded.");
                  if(completeHandler != null)
                  {
                     completeHandler();
                  }
               }
            }
            else
            {
               trace("Error :: BundleManager : loadBundleZips : loadAllActive & loadAllOwned cannot both be false.");
            }
         }
      }
      
      private function loadBundlesContent(bundleIds:Vector.<String>, onComplete:Function = null) : void
      {
         var bundleId:String = null;
         var dlcContentData:DLCContentData = null;
         if(bundleIds.length > 0)
         {
            bundleId = bundleIds.pop();
            dlcContentData = shellApi.profileManager.globalData.dlc[bundleId];
            if(dlcContentData != null)
            {
               dlcContentData.onContentComplete = Command.create(loadBundlesContent,bundleIds,onComplete);
               dlcContentData.errorSignal = new Signal(DLCContentData);
               dlcContentData.errorSignal.addOnce(Command.create(onBundleError,bundleIds,onComplete));
               trace("BundleManager : loadBundlesContent : start load for content: " + dlcContentData.contentId);
               shellApi.dlcManager.loadContentByData(dlcContentData);
            }
            else
            {
               trace("Error : BundleManager :: loadBundlesContent : DLCContentData not found for id: " + bundleId);
               loadBundlesContent(bundleIds,onComplete);
            }
         }
         else
         {
            _bundlesContentLoaded = true;
            if(onComplete != null)
            {
               onComplete();
            }
         }
      }
      
      private function onBundleError(dlcContentData:DLCContentData, bundleIds:Vector.<String>, onComplete:Function = null) : void
      {
         trace("Error : BundleManager :: onBundleError : error retrieving bundle content: " + dlcContentData.contentId);
         loadBundlesContent(bundleIds,onComplete);
      }
      
      public function loadActiveBundleDatas(completeHandler:Function = null) : void
      {
         var bundleDLCData:BundleDLCData = null;
         var i:int = 0;
         if(_activeBundles != null)
         {
            if(_activeBundles.length > 0)
            {
               _bundleDatas = new Vector.<BundleData>();
               _loadingBundles = _activeBundles.length;
               if(completeHandler != null)
               {
                  _bundlesLoadedHandler = completeHandler;
               }
               i = 0;
               for(i = 0; i < _activeBundles.length; )
               {
                  bundleDLCData = _activeBundles[i];
                  if(DataUtils.validString(bundleDLCData.id))
                  {
                     shellApi.loadFile(shellApi.dataPrefix + "bundles/" + bundleDLCData.id + "/bundle.xml",onLoadedBundleData,bundleDLCData,true);
                  }
                  else
                  {
                     trace("Error :: BundleManager : loadActiveBundleDatas : not a valid bundle id: " + bundleDLCData.id);
                     _loadingBundles--;
                  }
                  i++;
               }
            }
            else
            {
               trace("BundleManager : loadActiveBundles : there are no active bundles.");
               if(completeHandler != null)
               {
                  completeHandler();
               }
            }
         }
         else
         {
            trace("Error :: BundleManager : loadActiveBundles : bundle set has not been defined.");
            if(completeHandler != null)
            {
               completeHandler();
            }
         }
      }
      
      private function onLoadedBundleData(bundleXml:XML, bundleDLCData:BundleDLCData = null, fromActive:Boolean = true) : void
      {
         var bundleData:BundleData = null;
         if(bundleXml != null)
         {
            bundleData = new BundleData();
            bundleData.parse(bundleXml);
            bundleData.applyDLCData(bundleDLCData);
            _bundleDatas.push(bundleData);
         }
         else if(bundleData)
         {
            trace("Error :: BundleManager : onLoadedBundleData : bundle XML was not found for id: " + bundleDLCData.id);
         }
         _loadingBundles--;
         if(_loadingBundles == 0)
         {
            if(_bundlesLoadedHandler != null)
            {
               _bundlesLoadedHandler();
            }
         }
      }
      
      public function loadBundleAssets(bundleEntity:Entity, bundleData:BundleData, onComplete:Function = null) : void
      {
         var assetData:AssetData = null;
         var path:String = null;
         if(bundleData.assetsData.length > 0)
         {
            assetData = bundleData.assetsData.shift();
            path = assetData.assetPath;
            if(DataUtils.validString(path))
            {
               shellApi.loadFile(shellApi.assetPrefix + path,assetLoaded,bundleEntity,bundleData,assetData,onComplete);
            }
            else if(assetData.id == "bundleBase")
            {
               shellApi.loadFile(shellApi.assetPrefix + "bundles/bundle_base/swf",assetLoaded,bundleEntity,bundleData,assetData,onComplete);
            }
            else
            {
               trace("Error :: BundleManager :: loadBundleAssets : asset path must be given if not a recognized id.");
               loadBundleAssets(bundleEntity,bundleData,onComplete);
            }
         }
         else if(onComplete != null)
         {
            onComplete();
         }
      }
      
      private function assetLoaded(displayObject:DisplayObjectContainer, bundleEntity:Entity, bundleData:BundleData, assetData:AssetData, onComplete:Function = null) : void
      {
         if(assetData.id == "bundleBase")
         {
            bundleData.clip = MovieClip(displayObject).content;
            if(assetData.effectData)
            {
               if(assetData.effectData.filters.length > 0)
               {
               }
            }
            if(bundleData.bundleNum > 0 && bundleData.bundleNum < 7)
            {
               MovieClip(MovieClip(bundleData.clip).bundle_mc.number_mc).gotoAndStop(bundleData.bundleNum);
            }
            else
            {
               MovieClip(MovieClip(displayObject).content.bundle_mc.number_mc).visible = false;
            }
         }
         else if(assetData.id == "bundleIcon")
         {
            MovieClip(MovieClip(bundleData.clip).bundle_mc.icon_container).addChild(displayObject);
            if(assetData.effectData)
            {
               if(assetData.effectData.filters.length > 0)
               {
               }
            }
         }
         else
         {
            bundleData.clip.addChild(displayObject);
            if(assetData.effectData)
            {
               if(assetData.effectData.filters.length > 0)
               {
               }
            }
         }
         loadBundleAssets(bundleEntity,bundleData,onComplete);
      }
      
      public function clearBundleData() : void
      {
         _bundleDatas = null;
      }
      
      public function getBundleData(id:String) : BundleData
      {
         var bundleData:BundleData = null;
         var i:int = 0;
         for(i = 0; i < _bundleDatas.length; )
         {
            bundleData = _bundleDatas[i];
            if(bundleData.id == id)
            {
               return bundleData;
            }
            i++;
         }
         return null;
      }
      
      public function set bundlesLoadedHandler(handler:Function) : void
      {
         _bundlesLoadedHandler = handler;
      }
      
      public function get totalActiveBundles() : int
      {
         return _activeBundles.length;
      }
      
      public function get actveBundleDLCDatas() : Vector.<BundleDLCData>
      {
         return _activeBundles;
      }
      
      public function get inactiveBundleDLCDatas() : Vector.<BundleDLCData>
      {
         return _inactiveBundles;
      }
      
      public function get bundleDatas() : Vector.<BundleData>
      {
         return _bundleDatas;
      }
   }
}

