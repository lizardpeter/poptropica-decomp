package game.scene.template
{
   import com.poptropica.AppConfig;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import game.data.dlc.DLCContentData;
   import game.data.dlc.TransactionRequestData;
   import game.managers.DLCManager;
   import game.ui.elements.ProgressBox;
   import game.util.DataUtils;
   import org.assetloader.signals.ProgressSignal;
   import org.osflash.signals.Signal;
   
   public class ContentRetrievalGroup extends Group
   {
      
      public static const GROUP_ID:String = "contentRetrievalGroup";
      
      public var processComplete:Signal;
      
      private var _inProcess:Boolean = false;
      
      private var _currentContentId:String;
      
      private var _currentContentType:String;
      
      private var _hasPopup:Boolean = false;
      
      private var _progressPopup:ProgressBox;
      
      private var _popupParentGroup:DisplayGroup;
      
      private var _popupContainer:DisplayObjectContainer;
      
      public function ContentRetrievalGroup()
      {
         super();
         super.id = "contentRetrievalGroup";
         processComplete = new Signal(Boolean,String);
      }
      
      override public function destroy() : void
      {
         processComplete.removeAll();
         processComplete = null;
         super.destroy();
      }
      
      public function setupGroup(param1:Group, param2:Boolean = false, param3:DisplayObjectContainer = null, param4:DisplayGroup = null) : void
      {
         param1.addChildGroup(this);
         if(param2)
         {
            if(!param4)
            {
               if(!(param1 is DisplayGroup))
               {
                  trace("Error :: ContentRetrievalGroup :: setupGroup : " + param1 + " must extend DisplayGroup if creating a popup.");
                  return;
               }
               param4 = param1 as DisplayGroup;
            }
            if(param3 == null)
            {
               param3 = param4.groupContainer;
            }
            _hasPopup = param2;
            _popupParentGroup = param4;
            _popupContainer = param3;
         }
      }
      
      public function purchaseContent(param1:String, param2:String, param3:Boolean = false) : void
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc4_:Function = null;
         if(startProcess("content purchase"))
         {
            if(!AppConfig.iapOn)
            {
               _loc5_ = "none";
               _loc6_ = "Purchases have not been enabled.";
               _loc7_ = "Purchasing Disabled";
               if(_hasPopup)
               {
                  setProgressBox(_loc5_,_loc6_,_loc7_);
               }
               endProcess();
            }
            else if(super.shellApi.networkAvailable())
            {
               trace("ContentRetrievalGroup : attempt purchase for content: " + param1);
               _currentContentId = param1;
               _currentContentType = param2;
               _loc5_ = "waiting";
               _loc6_ = "Purchasing " + param2 + "...";
               _loc7_ = "Purchasing " + param2;
               if(_hasPopup)
               {
                  setProgressBox(_loc5_,_loc6_,_loc7_);
               }
               _loc4_ = param3 ? Command.create(this.purchaseCompleted,true) : this.purchaseCompleted;
               super.shellApi.dlcManager.attemptPurchase(param1,_loc4_,purchaseCancelled,purchaseFailed);
            }
            else
            {
               _loc5_ = "none";
               _loc6_ = "You must be connected to the internet\nfor " + param2 + " purchases";
               _loc7_ = "No Connection";
               if(_hasPopup)
               {
                  setProgressBox(_loc5_,_loc6_,_loc7_);
               }
               endProcess();
            }
         }
      }
      
      protected function purchaseCompleted(param1:DLCContentData = null, param2:TransactionRequestData = null, param3:Boolean = false) : void
      {
         if(!param3)
         {
            if(_hasPopup)
            {
               if(param2 && AppConfig.debug)
               {
                  setProgressBox("none",param2.message,param2.errorType);
               }
               else
               {
                  setProgressBox("none","Your purchase was made!","Purchase Completed");
               }
            }
            endProcess(true);
         }
         else
         {
            trace(this," :: onContentPurchased : will now begin download process.");
            _inProcess = false;
            downloadContent(param1.contentId,_currentContentType,param1);
         }
      }
      
      protected function purchaseCancelled(param1:DLCContentData = null, param2:TransactionRequestData = null) : void
      {
         if(_hasPopup)
         {
            setProgressBox("none","You have cancelled the purchase.","Purchase Cancelled");
         }
         endProcess();
      }
      
      protected function purchaseFailed(param1:DLCContentData = null, param2:TransactionRequestData = null) : void
      {
         if(_hasPopup)
         {
            if(param2 && AppConfig.debug)
            {
               setProgressBox("none",param2.message,param2.errorType);
            }
            else
            {
               setProgressBox("none","The purchase process has failed,\nplease try again later.","Purchase Failed");
            }
         }
         endProcess();
      }
      
      public function downloadContent(param1:String = "", param2:String = "", param3:DLCContentData = null) : void
      {
         var _loc4_:DLCManager = null;
         var _loc6_:Boolean = false;
         var _loc5_:String = null;
         if(startProcess("content download"))
         {
            if(DataUtils.validString(param1))
            {
               _currentContentId = param1;
            }
            if(DataUtils.validString(param2))
            {
               _currentContentType = param2;
            }
            _loc4_ = super.shellApi.dlcManager;
            _loc6_ = _loc4_.getPackagedFileState(_currentContentId) == "localCompressed";
            if(_loc4_.blockInvalidContent(param1))
            {
               _loc5_ = "Errors found, unable to load content.\rTry updating to latest version of App.";
               setProgressBox("none",_loc5_,"Error");
               endProcess();
            }
            else if(super.shellApi.networkAvailable() || _loc6_)
            {
               if(param3 == null)
               {
                  super.shellApi.dlcManager.loadContentById(_currentContentId,onContentDownloaded,onContentProgress,onContentError,onContentUpdate);
               }
               else
               {
                  super.shellApi.dlcManager.loadContentByData(param3,onContentDownloaded,onContentProgress,onContentError,onContentUpdate);
               }
               if(_hasPopup)
               {
                  _loc5_ = "Downloading " + _currentContentType + "...";
                  setProgressBox("loading",_loc5_,_currentContentType + " Setup","Cancel",cancelDownload,_loc6_);
               }
            }
            else
            {
               _loc5_ = "You must be connected to the internet to download the required update for this " + _currentContentType + ".";
               setProgressBox("none",_loc5_,"No Connection");
               endProcess();
            }
         }
      }
      
      private function cancelDownload(... rest) : void
      {
         super.shellApi.dlcManager.cancelAllContentDownloads();
         endProcess();
      }
      
      protected function onContentProgress(param1:ProgressSignal) : void
      {
         if(_progressPopup)
         {
            _progressPopup.progressPercent = param1.progress / 100;
         }
      }
      
      protected function onContentDownloaded(... rest) : void
      {
         if(_progressPopup)
         {
            _progressPopup.disableButton();
            _progressPopup.message = "Loading " + _currentContentType + "...";
         }
         endProcess(true);
      }
      
      protected function onContentError(param1:Boolean = false, param2:Boolean = false) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc3_:String = null;
         if(param2)
         {
            trace(this,"onContentError cancel:",param2);
            if(_progressPopup)
            {
               _progressPopup.close();
            }
         }
         else
         {
            if(super.shellApi.networkAvailable())
            {
               _loc3_ = param1 ? "retrieving" : "downloading";
               _loc4_ = "Error " + _loc3_ + " this " + _currentContentType + ".\rPlease try again later.";
               _loc5_ = "Sorry";
            }
            else
            {
               _loc4_ = "You must be connected to the internet to download the required update for this " + _currentContentType + ".";
               _loc5_ = "Network Unavailable";
            }
            if(_hasPopup)
            {
               setProgressBox("none",_loc4_,_loc5_);
            }
         }
         endProcess();
      }
      
      private function onContentUpdate(param1:DLCContentData) : void
      {
         trace(this," : onContentUpdate : " + param1.state);
         switch(param1.state)
         {
            case DLCManager.CONTENT_LOADING:
               downloadStarted(param1.fileIndex,param1.files.length);
               break;
            case DLCManager.CONTENT_LOADED:
               break;
            case DLCManager.CONTENT_INSTALLING:
               installStarted(param1.fileIndex,param1.files.length);
               break;
            case DLCManager.CONTENT_INSTALLED:
         }
      }
      
      protected function setProgressBox(param1:String = "none", param2:String = "", param3:String = "", param4:String = "", param5:Function = null, param6:Boolean = false) : void
      {
         if(_progressPopup == null)
         {
            _progressPopup = new ProgressBox(_popupContainer);
            _progressPopup.setup(param1,param3,param2,true,true,param4);
            _popupParentGroup.addChildGroup(_progressPopup);
         }
         else
         {
            if(DataUtils.validString(param2))
            {
               _progressPopup.message = param2;
            }
            if(DataUtils.validString(param3))
            {
               _progressPopup.title = param3;
            }
            if(DataUtils.validString(param4))
            {
               _progressPopup.buttonText = param4;
            }
            _progressPopup.setState(param1,true);
         }
         _progressPopup.disableButton(param6);
         _progressPopup.popupRemoved.removeAll();
         if(Boolean(param5))
         {
            _progressPopup.popupRemoved.addOnce(param5);
         }
         _progressPopup.popupRemoved.addOnce(removePopupReference);
      }
      
      protected function removePopupReference() : void
      {
         _progressPopup = null;
      }
      
      public function closePopup() : void
      {
         if(_progressPopup)
         {
            _progressPopup.close();
            _progressPopup = null;
         }
      }
      
      private function downloadStarted(param1:int, param2:int) : void
      {
         if(_progressPopup)
         {
            _progressPopup.resetProgressBar();
            _progressPopup.disableButton(false);
            _progressPopup.message = "Downloading update " + param1 + " of " + param2;
         }
      }
      
      private function installStarted(param1:int, param2:int) : void
      {
         if(_progressPopup)
         {
            _progressPopup.disableButton(true);
            _progressPopup.message = "Installing update " + param1 + " of " + param2;
         }
      }
      
      private function startProcess(param1:String = "") : Boolean
      {
         if(!_inProcess)
         {
            trace(this,"startProcess : " + param1);
            _inProcess = true;
            return true;
         }
         trace(this,"startProcess : denied, already in process");
         return false;
      }
      
      private function endProcess(param1:Boolean = false) : void
      {
         if(_inProcess)
         {
            processComplete.dispatch(param1,_currentContentId);
         }
         _inProcess = false;
      }
   }
}

