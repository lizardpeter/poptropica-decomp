package game.managers
{
   import com.poptropica.AppConfig;
   import com.poptropica.interfaces.IDLCManager;
   import com.poptropica.interfaces.IProductStore;
   import engine.Manager;
   import engine.util.Command;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.data.dlc.DLCContentData;
   import game.data.dlc.DLCFileData;
   import game.data.dlc.TransactionRequestData;
   import game.managers.interfaces.IDLCValidator;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import org.osflash.signals.Signal;
   
   public class DLCManager extends Manager implements IDLCManager
   {
      
      public static var CONTENT_LOADING:String = "content_loading";
      
      public static var CONTENT_LOADED:String = "content_loaded";
      
      public static var CONTENT_INSTALLING:String = "content_installing";
      
      public static var CONTENT_INSTALLED:String = "content_installed";
      
      public static var TYPE_PRIMARY_CONTENT:String = "primary_content";
      
      public static var TYPE_SECONDARY_CONTENT:String = "secondary_content";
      
      public static var TYPE_BUNDLE:String = "bundle_content";
      
      public var onDownloadCancel:Signal = new Signal();
      
      private var _storeSupported:Boolean = false;
      
      private var _productStore:IProductStore;
      
      private var _isLoading:Boolean = false;
      
      private var _contentQueue:Vector.<DLCContentData> = new Vector.<DLCContentData>();
      
      private var _checkSumDictionary:Dictionary;
      
      private const BAD_STORE_ID:String = " bad storeID ";
      
      public function DLCManager()
      {
         super();
      }
      
      override protected function construct() : void
      {
         setupStoreSupport();
      }
      
      private function setupStoreSupport() : void
      {
         _storeSupported = false;
         if(PlatformUtils.isMobileOS)
         {
            if(AppConfig.iapOn)
            {
               _productStore = shellApi.platform.getInstance(IProductStore) as IProductStore;
               if(_productStore)
               {
                  _storeSupported = true;
                  if(!_productStore.isSupported())
                  {
                     trace("DLCManager :: checkStoreSupport : productStore is not available, can\'t instantiate");
                     _storeSupported = false;
                     return;
                  }
                  if(!_productStore.isAvailable())
                  {
                     trace("DLCManager :: checkStoreSupport : itunes or In APP Purchasing is disabled on this device");
                  }
               }
            }
            else
            {
               trace("DLCManager :: checkStoreSupport : iapOn is false, no productStore");
            }
         }
         else
         {
            trace("DLCManager :: checkStoreSupport : productStore is only for Mobile Devices");
         }
      }
      
      public function loadIslandDLCData(param1:String = "", param2:String = "", param3:Function = null) : void
      {
         var _loc4_:Function = null;
         if(DataUtils.validString(param1) && DataUtils.validString(param2))
         {
            _loc4_ = Command.create(shellApi.fileManager.loadFile,param2,parseCheckSumData,[param3]);
            shellApi.fileManager.loadFile(param1,parseIslandDLCConfig,[_loc4_]);
         }
         else
         {
            trace("DLCManager :: loadIslandDLCConfig : invalid path: dlcConfigPath: " + param1 + " dlcZipSumPath: " + param2);
         }
      }
      
      private function parseIslandDLCConfig(param1:XML, param2:Function = null) : void
      {
         var _loc4_:XMLList = null;
         var _loc3_:int = 0;
         if(param1 != null)
         {
            trace("DLCManager :: parseIslandDLCConfig : begin parsing island dlc xml.");
            _loc4_ = param1.children().children() as XMLList;
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length())
            {
               parseIslandDLC(_loc4_[_loc3_] as XML);
               _loc3_++;
            }
            saveDLCData();
            trace("DLCManager :: loadedDLCConfig is complete.");
            if(param2 != null)
            {
               param2();
            }
         }
         else
         {
            trace("DLCManager :: parseIslandDLCConfig : xml failed to load.");
         }
      }
      
      public function parseIslandDLC(param1:XML) : void
      {
         var _loc4_:DLCContentData = null;
         var _loc3_:String = null;
         var _loc2_:String = DataUtils.getString(param1.attribute("island"));
         if(DataUtils.validString(_loc2_))
         {
            _loc4_ = this.dlcContentDataDict[_loc2_];
            if(_loc4_ == null)
            {
               trace("DLCManager :: parseIslandDLC : creating new DLCContentData for island: " + _loc2_);
               _loc4_ = new DLCContentData();
               _loc4_.contentId = DataUtils.getString(param1.attribute("island"));
               _loc4_.purchased = false;
               dlcContentDataDict[_loc4_.contentId] = _loc4_;
            }
            else
            {
               trace("DLCManager :: parseIslandDLC : prior DLCContentData found for island: " + _loc2_);
            }
            _loc4_.packagedFileState = DataUtils.getString(param1.attribute("packagedFileState"));
            _loc4_.storeId = DataUtils.getString(param1.attribute("storeID"));
            _loc4_.free = DataUtils.getBoolean(param1.attribute("free"));
            if(_productStore)
            {
               if(_productStore.useLowerCase())
               {
                  _loc4_.storeId = _loc4_.storeId.toLowerCase();
               }
            }
            trace("DLCManager :: parseIslandDLC : dlcData for :" + _loc4_.contentId,_loc4_.storeId,_loc4_.free,_loc4_.packagedFileState);
            _loc4_.files = [];
            _loc3_ = DataUtils.getString(param1.attribute("files"));
            if(DataUtils.validString(_loc3_))
            {
               if(_loc3_.lastIndexOf(",") == _loc3_.length - 1)
               {
                  _loc3_ = _loc3_.slice(0,_loc3_.length - 1);
               }
               _loc4_.files = _loc3_.split(",");
            }
            else
            {
               trace("DLCManager :: parseIslandDLC : There are no files for this island.");
            }
         }
         else
         {
            trace("Error :: DLCManager :: parseIslandDLC : invalid island name : " + _loc2_);
         }
      }
      
      public function parseCheckSumData(param1:XML, param2:Function = null) : void
      {
         var _loc5_:XML = null;
         var _loc3_:String = null;
         var _loc6_:int = 0;
         var _loc4_:DLCFileData = null;
         trace("DLCManager :: checkSumDataLoaded : start dlc checkSum xml.");
         var _loc7_:XMLList = param1.elements("item");
         if(_checkSumDictionary == null)
         {
            _checkSumDictionary = new Dictionary();
         }
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length())
         {
            _loc5_ = _loc7_[_loc6_];
            if(_loc5_.hasOwnProperty("file"))
            {
               _loc3_ = DataUtils.getString(_loc5_.file);
               if(_loc5_.hasOwnProperty("checkSum"))
               {
                  _checkSumDictionary[_loc3_] = DataUtils.getString(_loc5_.checkSum);
               }
               else
               {
                  trace("Error :: DLCManager :: checkSumDataLoaded : element \'checkSum\' is not listed within xml: " + _loc5_);
               }
               _loc4_ = this.dlcFileDataDict[_loc3_];
               if(!_loc4_)
               {
                  trace("DLCManager :: checkSumDataLoaded : creating new DLCFileData for file: " + _loc3_);
                  _loc4_ = new DLCFileData();
                  _loc4_.checkSum = "";
                  _loc4_.installed = false;
                  this.dlcFileDataDict[_loc3_] = _loc4_;
               }
               else if(_loc4_.checkSum != this._checkSumDictionary[_loc3_])
               {
                  trace("DLCManager :: checkSumDataLoaded : checkSum value has changed for file: " + _loc3_);
                  _loc4_.installed = false;
               }
            }
            else
            {
               trace("Error :: DLCManager :: checkSumDataLoaded : element \'file\' is not listed within xml: " + _loc5_);
            }
            _loc6_++;
         }
         saveDLCData();
         trace("DLCManager :: initialization is complete.");
         if(param2 != null)
         {
            param2();
         }
      }
      
      public function updateCheckSum(param1:String, param2:String, param3:DLCContentData) : Boolean
      {
         var _loc6_:DLCFileData = null;
         trace("DLCManager :: updateCheckSum : fileID: " + param1);
         var _loc4_:Boolean = false;
         if(_checkSumDictionary == null)
         {
            _checkSumDictionary = new Dictionary();
         }
         _checkSumDictionary[param1] = param2;
         var _loc5_:DLCFileData = this.dlcFileDataDict[param1];
         if(!_loc5_)
         {
            trace("DLCManager :: updateCheckSum : creating new DLCFileData for file: " + param1);
            _loc6_ = new DLCFileData();
            _loc6_.checkSum = "";
            _loc6_.installed = false;
            this.dlcFileDataDict[param1] = _loc6_;
            _loc4_ = true;
         }
         else if(_loc5_.checkSum != param2)
         {
            trace("DLCManager :: updateCheckSum : file has been set for reinstall: " + param1);
            _loc5_.installed = false;
            _loc4_ = true;
         }
         if(_loc4_)
         {
            if(param3.validationRequired)
            {
               param3.isValid = true;
               param3.checkValidity = true;
            }
            saveDLCData();
         }
         return _loc4_;
      }
      
      public function queueContentById(param1:String, param2:Function = null, param3:Function = null, param4:Function = null, param5:Function = null) : void
      {
         var _loc6_:DLCContentData = dlcContentDataDict[param1];
         queueContentByData(_loc6_,param2,param3,param4,param5);
      }
      
      public function queueContentByData(param1:DLCContentData, param2:Function = null, param3:Function = null, param4:Function = null, param5:Function = null, param6:IDLCValidator = null) : void
      {
         if(param1 != null)
         {
            if(param1.packagedFileState == "localCompressed" || param1.packagedFileState == "remoteCompressed")
            {
               applyDLCHandlers(param1,param2,param3,param4,param5,param6);
               this.addToQueue(param1);
            }
            else
            {
               trace("DLCManager :: queueContentByData : content must be uncompressed, does not need DLCManager.");
            }
         }
         else
         {
            trace("Error : DLCManager :: queueContentByData : DLCContentData is null");
            if(param4 != null)
            {
               param4(null);
            }
         }
      }
      
      public function addToQueue(param1:DLCContentData) : void
      {
         if(_contentQueue.indexOf(param1) == -1)
         {
            trace("DLCManager :: addToQueue : adding content " + param1.contentId + " to queue.");
            _contentQueue.push(param1);
         }
         else
         {
            trace("DLCManager :: addToQueue : content " + param1.contentId + " already in queue.");
         }
      }
      
      public function removeFromQueue(param1:DLCContentData) : void
      {
         var _loc2_:int = _contentQueue.indexOf(param1);
         if(_loc2_ != -1)
         {
            _contentQueue.splice(_loc2_,1);
         }
         else
         {
            trace("DLCManager :: addToQueue : contnent " + param1.contentId + " not found in queue, cannot be removed.");
         }
      }
      
      public function clearQueue() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _contentQueue.length)
         {
            _contentQueue[_loc1_].reset();
            _loc1_++;
         }
         _contentQueue.length = 0;
      }
      
      public function startNextInQueue(param1:Function = null, param2:Function = null, param3:Function = null, param4:Function = null) : DLCContentData
      {
         var _loc5_:DLCContentData = null;
         if(_contentQueue.length > 0)
         {
            _loc5_ = _contentQueue[_contentQueue.length - 1];
            if(_loc5_)
            {
               trace("DLCManager :: startNextInQueue :: start load process for DLC: " + _loc5_.contentId);
               loadContentByData(_loc5_,param1,param2,param3,param4);
               return _loc5_;
            }
            trace("Error :: DLCManager :: startNextInQueue :: no DLC was not found in queue");
         }
         return null;
      }
      
      public function getNextInQueue() : DLCContentData
      {
         if(_contentQueue.length > 0)
         {
            return _contentQueue[_contentQueue.length - 1];
         }
         return null;
      }
      
      public function get queueTotal() : int
      {
         if(_contentQueue)
         {
            return _contentQueue.length;
         }
         return 0;
      }
      
      public function loadContentById(param1:String, param2:Function = null, param3:Function = null, param4:Function = null, param5:Function = null) : void
      {
         var _loc6_:DLCContentData = dlcContentDataDict[param1];
         loadContentByData(_loc6_,param2,param3,param4,param5);
      }
      
      public function loadContentByData(param1:DLCContentData, param2:Function = null, param3:Function = null, param4:Function = null, param5:Function = null) : void
      {
         if(param1 != null)
         {
            if(param1.packagedFileState == "localCompressed" || param1.packagedFileState == "remoteCompressed")
            {
               applyDLCHandlers(param1,param2,param3,param4,param5);
               this.addToQueue(param1);
               if(!_isLoading)
               {
                  _isLoading = true;
                  loadContentFile(param1);
               }
            }
            else if(param2 != null)
            {
               param2();
            }
            else if(param1.onContentComplete != null)
            {
               param1.onContentComplete();
            }
         }
         else
         {
            trace("Error :: DLCManager :: loadContentFromData : DLCContentData is null");
            if(param4 != null)
            {
               param4(param1);
            }
            else if(param1.errorSignal != null)
            {
               param1.errorSignal.dispatch(param1);
            }
         }
      }
      
      public function cancelAllContentDownloads() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _contentQueue.length)
         {
            cancelContentDownload(_contentQueue[_loc1_].contentId);
            _loc1_++;
         }
         this.onDownloadCancel.dispatch();
      }
      
      public function cancelContentDownload(param1:String = "", param2:DLCContentData = null, param3:Boolean = false) : Boolean
      {
         if(param2 == null)
         {
            param2 = dlcContentDataDict[param1];
         }
         if(param2)
         {
            if(DataUtils.validString(param2.currentFile))
            {
               trace("DLCManager :: cancelContentDownload : all files loaded for content: " + param2.contentId);
               shellApi.fileManager.stopZipLoad(param2.currentFile);
               _isLoading = false;
               if(param2.onDownloadCancel != null)
               {
                  param2.onDownloadCancel();
               }
               removeFromQueue(param2);
               param2.reset();
               if(param3)
               {
                  param3();
               }
               return true;
            }
         }
         return false;
      }
      
      private function loadContentFile(param1:DLCContentData) : void
      {
         var _loc4_:String = null;
         var _loc3_:DLCFileData = null;
         var _loc2_:Array = null;
         if(param1.fileIndex == param1.files.length)
         {
            trace("DLCManager :: loadContentFile : all files loaded for : " + param1.contentId);
            removeFromQueue(param1);
            _isLoading = false;
            if(param1.checkValidity && param1.validatorDelegate != null)
            {
               param1.validatorDelegate.validateContent(param1,this.onContentValidated);
               return;
            }
            if(param1.onContentComplete != null)
            {
               param1.onContentComplete();
            }
            param1.reset();
         }
         else
         {
            _loc4_ = String(param1.files[param1.fileIndex]);
            _loc4_ = _loc4_.replace(".zip","");
            _loc3_ = dlcFileDataDict[_loc4_];
            param1.fileIndex++;
            if(_loc3_)
            {
               if(!_loc3_.installed)
               {
                  if(param1.validationRequired)
                  {
                     param1.checkValidity = true;
                  }
                  param1.currentFile = _loc4_;
                  _loc2_ = [param1];
                  if(param1.packagedFileState == "remoteCompressed")
                  {
                     param1.state = CONTENT_LOADING;
                     shellApi.fileManager.loadZip(_loc4_,dlcFileDownLoaded,dlcFileUnzipped,param1.onLoadProgress,param1.networkPath,_loc2_);
                  }
                  else
                  {
                     param1.state = CONTENT_INSTALLING;
                     shellApi.fileManager.installZip(_loc4_,dlcFileDownLoaded,dlcFileUnzipped,param1.onLoadProgress,_loc2_);
                  }
               }
               else
               {
                  param1.state = CONTENT_LOADED;
                  loadContentFile(param1);
               }
            }
            else
            {
               trace(this," :: loadContentFile : could not find DLCFileData of id: " + _loc4_ + " for content: " + param1.contentId);
               param1.errorSignal.dispatch(param1);
            }
         }
      }
      
      private function dlcFileDownLoaded(param1:Boolean = false, param2:DLCContentData = null, ... rest) : void
      {
         if(param1)
         {
            if(param2)
            {
               trace("Warning :: DLCManager :: error with DLC file download for content: " + param2.contentId + ", attempting recovery.");
               removeFromQueue(param2);
               _isLoading = false;
               param2.errorSignal.dispatch(param2);
               param2.reset();
            }
            else
            {
               trace("FATAL ERROR :: DLCManager :: error with DLC file download, DLCContentData was not returned, this shouldn\'t happen");
            }
         }
         else if(param2)
         {
            param2.state = CONTENT_INSTALLING;
         }
      }
      
      private function dlcFileUnzipped(param1:Boolean = false, param2:DLCContentData = null) : void
      {
         var _loc3_:DLCFileData = null;
         if(!param1 && param2 != null)
         {
            _loc3_ = dlcFileDataDict[param2.currentFile];
            if(_loc3_ != null)
            {
               _loc3_.installed = true;
               _loc3_.checkSum = this._checkSumDictionary[param2.currentFile];
               saveDLCData();
            }
            else
            {
               trace("WARNING :: DLCManager :: dlcFileUnzipped : DLCFileData not found for " + param2.currentFile);
            }
            param2.state = CONTENT_INSTALLED;
            loadContentFile(param2);
         }
         else if(param2 != null)
         {
            trace("Error : DLCManager :: dlcFileUnzipped : error with zip decompression and/or DLC data not returned.");
            removeFromQueue(param2);
            _isLoading = false;
            param2.errorSignal.dispatch(param2);
            param2.reset();
         }
         else
         {
            trace("FATAL ERROR :: DLCManager :: error with DLC file decompressing, DLCContentData was not returned, this shouldn\'t happen");
         }
      }
      
      public function onContentValidated(param1:DLCContentData) : void
      {
         if(param1)
         {
            if(param1.isValid)
            {
               param1.onContentComplete();
            }
            else
            {
               trace(this," :: onContentValidation : content was invalid: " + param1.contentId);
               param1.errorSignal.dispatch(param1);
            }
            param1.reset();
         }
         else
         {
            trace("ERROR :: DLCManager :: onContentValidation : DLCContentData must be returned.");
         }
      }
      
      public function attemptPurchase(param1:String, param2:Function = null, param3:Function = null, param4:Function = null) : void
      {
         var request:TransactionRequestData;
         var timer:Timer;
         var contentId:String = param1;
         var completeCallback:Function = param2;
         var cancelCallBack:Function = param3;
         var failureCallBack:Function = param4;
         var dlcContentData:DLCContentData = dlcContentDataDict[contentId];
         if(dlcContentData != null)
         {
            if(completeCallback != null)
            {
               dlcContentData.onPurchaseComplete = completeCallback;
            }
            if(dlcContentData.free || dlcContentData.purchased)
            {
               if(dlcContentData.onPurchaseComplete != null)
               {
                  request = TransactionRequestData.requestPurchase(dlcContentData.storeId);
                  if(dlcContentData.free)
                  {
                     request.errorType = "Free Item";
                     request.message = "This is a free item.";
                  }
                  else if(dlcContentData.purchased)
                  {
                     request.errorType = "Already Purchase";
                     request.message = "Item has already been purchased.";
                  }
                  dlcContentData.onPurchaseComplete(dlcContentData,request);
               }
               else
               {
                  trace("Error : DLCManager :: purchaseContent : onPurchaseComplete was not specified");
                  if(failureCallBack != null)
                  {
                     request = TransactionRequestData.requestPurchase(dlcContentData.storeId);
                     request.errorType = "Internal Error";
                     request.message = "Must specify a callback for purchase completion.";
                     failureCallBack(dlcContentData,request);
                  }
               }
            }
            else
            {
               if(cancelCallBack != null)
               {
                  dlcContentData.onPurchaseCancel = cancelCallBack;
               }
               if(failureCallBack != null)
               {
                  dlcContentData.onPurchaseFail = failureCallBack;
               }
               trace("DLCManager :: attemptPurchase : for storeId: " + dlcContentData.storeId);
               if(!AppConfig.iapOn)
               {
                  timer = new Timer(3000,1);
                  timer.addEventListener("timerComplete",function(param1:TimerEvent):void
                  {
                     TransactionRequestData.requestPurchase(dlcContentData.storeId).completed();
                  });
                  timer.start();
                  return;
               }
               if(shellApi.networkAvailable() && _storeSupported)
               {
                  shellApi.track("DLCManager :: PurchaseAttempted :",dlcContentData.storeId,contentId);
                  request = TransactionRequestData.requestPurchase(dlcContentData.storeId,onTransactionComplete);
                  _productStore.requestTransaction(request);
               }
               else
               {
                  trace("DLCManager :: purchaseContent: network not available or store not supported.");
                  request = TransactionRequestData.requestPurchase(dlcContentData.storeId);
                  if(!_storeSupported)
                  {
                     request.errorType = "Store Not Supported";
                     request.message = "The store is not currently supported\non this device.";
                  }
                  else
                  {
                     request.errorType = "Connection Required";
                     request.message = "You must have an internet connection\nto access the store.";
                  }
                  if(dlcContentData.onPurchaseFail != null)
                  {
                     dlcContentData.onPurchaseFail(dlcContentData,request);
                  }
               }
            }
         }
         else
         {
            trace("ERROR :: DLCManager :: purchaseContent: no content found for: " + contentId);
            if(failureCallBack != null)
            {
               request = TransactionRequestData.requestPurchase("");
               request.errorType = "Invalid Content";
               request.message = "Requested store item was not found.";
               failureCallBack(null,request);
            }
         }
      }
      
      public function restoreAllPurchases(param1:Function = null, param2:Function = null) : void
      {
         var _loc3_:TransactionRequestData = null;
         if(!AppConfig.iapOn)
         {
            for(var _loc4_:String in dlcContentDataDict)
            {
               this.setPurchased(_loc4_,true,false);
            }
            saveDLCData();
            if(param1 != null)
            {
               _loc3_ = TransactionRequestData.requestRestoreAll();
               _loc3_.errorType = "IAP Testing";
               _loc3_.message = "Purchases have been restored for testing.";
               param1(_loc3_);
            }
            return;
         }
         trace(this," :: restoreAllPurchases : storeSupported: " + _storeSupported);
         if(shellApi.networkAvailable())
         {
            if(_storeSupported)
            {
               shellApi.track("RestorePurchasesAttempted");
               _loc3_ = TransactionRequestData.requestRestoreAll(onTransactionComplete,param1,param2,this.transactionRestored);
               _productStore.requestTransaction(_loc3_);
            }
            else if(param2 != null)
            {
               _loc3_ = TransactionRequestData.requestRestoreAll();
               _loc3_.errorType = "Store Not Supported";
               _loc3_.message = "The store is not currently supported\non this device.";
               param2(_loc3_);
            }
         }
         else if(param2 != null)
         {
            _loc3_ = TransactionRequestData.requestRestoreAll();
            _loc3_.errorType = "Connection Required";
            _loc3_.message = "You must have an internet connection\nto access the store.";
            param2(_loc3_);
         }
      }
      
      public function checkForUpdates(param1:Function) : void
      {
         var _loc3_:Vector.<String> = undefined;
         var _loc2_:TransactionRequestData = null;
         if(_storeSupported)
         {
            _loc3_ = new Vector.<String>();
            for(var _loc4_:String in dlcContentDataDict)
            {
               _loc3_.push(dlcContentDataDict[_loc4_].storeId);
            }
            _loc2_ = TransactionRequestData.requestDetails(_loc3_,onTransactionComplete,param1);
            _productStore.requestTransaction(_loc2_);
         }
      }
      
      private function onTransactionComplete(param1:TransactionRequestData, param2:String = "") : void
      {
         if(!DataUtils.validString(param2))
         {
            param2 = param1.state;
         }
         trace(this," :: onTransactionComplete:",param1.type,"transaction ",param2,"for product:",param1.productId," message:",param1.message,"errorType:",param1.errorType);
         switch(param1.type)
         {
            case TransactionRequestData.TYPE_PURCHASE:
               onPurchaseTransactionComplete(param1,param2);
               break;
            case TransactionRequestData.TYPE_RESTORE:
               onRestoreTransactionComplete(param1,param2);
               break;
            case TransactionRequestData.TYPE_DETAILS:
               onDetailsTransactionComplete(param1,param2);
         }
      }
      
      private function onPurchaseTransactionComplete(param1:TransactionRequestData, param2:String = "") : void
      {
         var _loc3_:DLCContentData = getContentByStoreId(param1.productId);
         if(!_loc3_)
         {
            trace("Error : DLCManager :: Attempted Purchase but DLCContentData not found for storeID: " + param1.productId);
            return;
         }
         if(param2 == TransactionRequestData.STATE_COMPLETED)
         {
            _loc3_.purchased = true;
            saveDLCData();
            _loc3_.onPurchaseCancel = null;
            _loc3_.onPurchaseFail = null;
            if(_loc3_.onPurchaseComplete != null)
            {
               _loc3_.onPurchaseComplete(_loc3_,param1);
               _loc3_.onPurchaseComplete = null;
            }
            else
            {
               trace("Error : DLCManager :: " + TransactionRequestData.STATE_COMPLETED + " handler was not specified");
            }
         }
         else if(param2 == TransactionRequestData.STATE_CANCELLED)
         {
            _loc3_.onPurchaseComplete = null;
            _loc3_.onPurchaseFail = null;
            if(_loc3_.onPurchaseCancel != null)
            {
               _loc3_.onPurchaseCancel(_loc3_,param1);
               _loc3_.onPurchaseCancel = null;
            }
            else
            {
               trace("Error : DLCManager :: " + TransactionRequestData.STATE_COMPLETED + " handler was not specified");
            }
         }
         else if(param2 == TransactionRequestData.STATE_FAILED)
         {
            shellApi.track("PurchaseFailed",param1.productId,_loc3_.contentId);
            _loc3_.onPurchaseComplete = null;
            _loc3_.onPurchaseCancel = null;
            if(_loc3_.onPurchaseFail != null)
            {
               _loc3_.onPurchaseFail(_loc3_,param1);
               _loc3_.onPurchaseFail = null;
            }
            else
            {
               trace("Error : DLCManager :: " + TransactionRequestData.STATE_COMPLETED + " handler was not specified");
            }
         }
      }
      
      private function onRestoreTransactionComplete(param1:TransactionRequestData, param2:String = "") : void
      {
         if(param2 == TransactionRequestData.STATE_COMPLETED)
         {
         }
         if(param2 == TransactionRequestData.STATE_RESTORED_ALL)
         {
            shellApi.track("RestorePurchasesSucceeded");
         }
         else if(param2 == TransactionRequestData.STATE_FAILED)
         {
            shellApi.track("TransactionFailed",param1.productId,param1.errorType + "_" + param1.message);
            shellApi.logError("RestoreTransactionFail : productId: " + param1.productId + " " + param1.errorType + "_" + param1.message);
         }
      }
      
      private function transactionRestored(param1:TransactionRequestData, param2:String = "") : void
      {
         if(!DataUtils.validString(param2))
         {
            param2 = param1.productId;
         }
         var _loc3_:DLCContentData = getContentByStoreId(param2);
         if(_loc3_)
         {
            _loc3_.purchased = true;
            saveDLCData();
         }
         else
         {
            trace(this," :: Could not find DLC for storeId: " + param2);
            shellApi.track("BadStoreIDAttempted",param2);
            shellApi.logError("Could not find DLC for storeId: " + param2);
            if(param1.failCallback != null)
            {
               param1.state = TransactionRequestData.STATE_FAILED;
               param1.errorType = "Purchase Restore Failed";
               param1.message = "Could not find matching content between Store and App.";
               param1.failCallback(param1);
            }
         }
      }
      
      private function onDetailsTransactionComplete(param1:TransactionRequestData, param2:String = "") : void
      {
         var _loc4_:int = 0;
         if(param2 == TransactionRequestData.STATE_COMPLETED)
         {
            _loc4_ = 0;
            while(_loc4_ < param1.productIds.length)
            {
               for(var _loc3_:String in param1.productId[_loc4_])
               {
                  trace("property in product: " + _loc3_ + "  :" + param1.productDetails[_loc4_]);
               }
               _loc4_++;
            }
         }
         else
         {
            trace(this,"onProductDetailsFailed");
         }
      }
      
      public function createDLCData(param1:String, param2:Array = null, param3:String = "", param4:String = "", param5:String = "", param6:IDLCValidator = null) : DLCContentData
      {
         var _loc7_:DLCContentData = this.dlcContentDataDict[param1];
         if(_loc7_ == null)
         {
            _loc7_ = new DLCContentData();
            _loc7_.contentId = param1;
            _loc7_.purchased = false;
            _loc7_.type = DataUtils.validString(param1) ? param4 : TYPE_PRIMARY_CONTENT;
            _loc7_.packagedFileState = DataUtils.validString(param3) ? param3 : "remoteCompressed";
            _loc7_.networkPath = param5;
            if(param6 != null)
            {
               _loc7_.validationRequired = true;
               _loc7_.checkValidity = true;
               _loc7_.validatorDelegate = param6;
            }
            _loc7_.files = param2;
            this.addDLCContentData(_loc7_);
         }
         return _loc7_;
      }
      
      public function forceContentInstall(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:DLCFileData = null;
         var _loc4_:DLCContentData = this.dlcContentDataDict[param1];
         if(_loc4_ != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc4_.files.length)
            {
               _loc2_ = getDLCFileData(_loc4_.files[_loc3_]);
               if(param1)
               {
                  _loc2_.checkSum = "";
                  _loc2_.installed = false;
               }
               else
               {
                  trace(this," :: Error :: forceContentInstall : DLCFileData coudl not be found for: " + _loc4_.files[_loc3_]);
               }
               _loc3_++;
            }
            if(_loc4_.validationRequired)
            {
               _loc4_.isValid = true;
               _loc4_.checkValidity = true;
            }
            saveDLCData();
         }
         else
         {
            trace(this," :: Error :: forceContentInstall : DLC could not be found for: " + param1);
         }
      }
      
      public function addDLCContentData(param1:DLCContentData, param2:Boolean = false, param3:Boolean = true) : Boolean
      {
         var _loc4_:Boolean = false;
         if(param1)
         {
            if(shellApi.profileManager.globalData.dlc[param1.contentId])
            {
               if(param2)
               {
                  shellApi.profileManager.globalData.dlc[param1.contentId] = param1;
                  _loc4_ = true;
               }
            }
            else
            {
               shellApi.profileManager.globalData.dlc[param1.contentId] = param1;
               _loc4_ = true;
            }
         }
         if(_loc4_ && param3)
         {
            saveDLCData();
         }
         return _loc4_;
      }
      
      private function applyDLCHandlers(param1:DLCContentData, param2:Function = null, param3:Function = null, param4:Function = null, param5:Function = null, param6:IDLCValidator = null) : DLCContentData
      {
         param1.fileIndex = 0;
         if(param2 != null)
         {
            param1.onContentComplete = param2;
         }
         if(param3 != null)
         {
            param1.onLoadProgress = param3;
         }
         if(param6 != null)
         {
            param1.validatorDelegate = param6;
         }
         if(param1.errorSignal == null)
         {
            param1.errorSignal = new Signal(DLCContentData);
         }
         if(param4 != null)
         {
            param1.errorSignal.addOnce(param4);
         }
         if(param1.stateSignal == null)
         {
            param1.stateSignal = new Signal(DLCContentData);
         }
         if(param5 != null)
         {
            param1.stateSignal.add(param5);
         }
         return param1;
      }
      
      public function isInstalled(param1:String) : Boolean
      {
         var _loc5_:String = null;
         var _loc2_:DLCFileData = null;
         var _loc3_:int = 0;
         var _loc4_:DLCContentData = this.dlcContentDataDict[param1];
         if(_loc4_ && _loc4_.files.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc4_.files.length)
            {
               _loc5_ = _loc4_.files[_loc3_];
               _loc2_ = this.dlcFileDataDict[_loc5_];
               if(_loc2_)
               {
                  if(this.dlcFileDataDict[_loc5_].checkSum != this._checkSumDictionary[_loc5_])
                  {
                     return false;
                  }
               }
               else
               {
                  trace("Error : DLCManager :: isInstalled : no DLCFileData of id: " + _loc5_ + " for content: " + param1);
               }
               _loc3_++;
            }
            return true;
         }
         trace("Error : DLCManager :: isInstalled : DlCData for " + param1 + " has no files!");
         return false;
      }
      
      public function getPackagedFileState(param1:String) : String
      {
         if(dlcContentDataDict[param1] != null)
         {
            return DLCContentData(this.dlcContentDataDict[param1]).packagedFileState;
         }
         return null;
      }
      
      public function isContent(param1:String) : Boolean
      {
         return this.dlcContentDataDict[param1] != null;
      }
      
      public function setFileInstalled(param1:String, param2:Boolean, param3:Boolean = true) : void
      {
         if(dlcFileDataDict[param1] != null)
         {
            DLCFileData(dlcFileDataDict[param1]).installed = param2;
            if(param3)
            {
               saveDLCData();
            }
         }
         else
         {
            trace("DLCManager :: setFileInstalled : DLCFileData does not exist for " + param1);
         }
      }
      
      public function setCheckSum(param1:String, param2:String, param3:Boolean = true) : void
      {
         if(dlcFileDataDict[param1] != null)
         {
            DLCFileData(dlcFileDataDict[param1]).checkSum = param2;
            if(param3)
            {
               saveDLCData();
            }
         }
         else
         {
            trace("DLCManager :: setCheckSum : " + param1 + " does not exist.");
         }
      }
      
      public function setPurchased(param1:String, param2:Boolean, param3:Boolean = true) : void
      {
         if(dlcContentDataDict[param1] != null)
         {
            DLCContentData(this.dlcContentDataDict[param1]).purchased = param2;
            if(param3)
            {
               saveDLCData();
            }
         }
         else
         {
            trace("DLCManager :: setPurchased : " + param1 + " does not exist.");
         }
      }
      
      public function isFree(param1:String) : Boolean
      {
         if(dlcContentDataDict[param1] != null)
         {
            return DLCContentData(this.dlcContentDataDict[param1]).free;
         }
         trace("DLCManager :: isFree : " + param1 + " does not exist.");
         return false;
      }
      
      public function isPurchased(param1:String) : Boolean
      {
         if(dlcContentDataDict[param1] != null)
         {
            return DLCContentData(this.dlcContentDataDict[param1]).purchased;
         }
         trace("DLCManager :: isPurchased : " + param1 + " does not exist.");
         return false;
      }
      
      public function requiresPurchase(param1:String) : Boolean
      {
         return !this.isFree(param1) && !this.isPurchased(param1);
      }
      
      public function getContentByStoreId(param1:String) : DLCContentData
      {
         var _loc2_:DLCContentData = null;
         for(var _loc3_:String in dlcContentDataDict)
         {
            _loc2_ = dlcContentDataDict[_loc3_];
            if(_loc2_.storeId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getDLCContentData(param1:String) : DLCContentData
      {
         return shellApi.profileManager.globalData.dlc[param1] as DLCContentData;
      }
      
      public function getStoreID(param1:String) : String
      {
         var _loc2_:DLCContentData = this.dlcContentDataDict[param1];
         if(_loc2_)
         {
            return _loc2_.storeId;
         }
         return null;
      }
      
      public function getDLCFileData(param1:String) : DLCFileData
      {
         return shellApi.profileManager.globalData.dlcFiles[param1] as DLCFileData;
      }
      
      private function get dlcFileDataDict() : Dictionary
      {
         return shellApi.profileManager.globalData.dlcFiles;
      }
      
      private function get dlcContentDataDict() : Dictionary
      {
         return shellApi.profileManager.globalData.dlc;
      }
      
      private function saveDLCData() : void
      {
         shellApi.profileManager.saveGlobalData();
      }
      
      public function deleteContent(param1:String, param2:Function) : void
      {
      }
      
      public function removeDLCFromGlobalProfile(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:DLCContentData = null;
         var _loc3_:String = null;
         var _loc2_:Boolean = false;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = param1[_loc4_];
            _loc6_ = this.dlcContentDataDict[_loc3_];
            if(_loc6_)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc6_.files.length)
               {
                  delete this.dlcFileDataDict[_loc6_.files[_loc5_]];
                  _loc5_++;
               }
               _loc6_.destroy();
               delete this.dlcContentDataDict[_loc3_];
            }
            _loc2_ = true;
            _loc4_++;
         }
         if(_loc2_)
         {
            saveDLCData();
         }
      }
      
      public function removeAllDLCFromGlobalProfile() : void
      {
         var _loc1_:int = 0;
         for each(var _loc2_:DLCContentData in shellApi.profileManager.globalData.dlc)
         {
            _loc1_ = 0;
            while(_loc1_ < _loc2_.files.length)
            {
               delete this.dlcFileDataDict[_loc2_.files[_loc1_]];
               _loc1_++;
            }
            _loc2_.destroy();
            delete this.dlcContentDataDict[_loc2_.contentId];
         }
         saveDLCData();
      }
      
      public function setContentValid(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:DLCContentData = getDLCContentData(param1);
         if(_loc3_ != null)
         {
            _loc3_.isValid = param2;
            _loc3_.checkValidity = false;
            saveDLCData();
         }
      }
      
      public function blockInvalidContent(param1:String) : Boolean
      {
         var _loc2_:DLCContentData = getDLCContentData(param1);
         if(_loc2_ != null)
         {
            if(!_loc2_.checkValidity)
            {
               return !_loc2_.isValid;
            }
         }
         return false;
      }
      
      public function needsValidation(param1:String) : Boolean
      {
         var _loc2_:DLCContentData = getDLCContentData(param1);
         if(_loc2_ != null)
         {
            return _loc2_.checkValidity;
         }
         return true;
      }
      
      public function forceValidation() : void
      {
         var _loc2_:DLCContentData = null;
         for(var _loc1_:String in this.dlcContentDataDict)
         {
            _loc2_ = this.dlcContentDataDict[_loc1_];
            if(_loc2_ && _loc2_.validationRequired)
            {
               _loc2_.checkValidity = true;
            }
         }
         saveDLCData();
      }
      
      public function isStoreSupported() : Boolean
      {
         return _storeSupported;
      }
   }
}

