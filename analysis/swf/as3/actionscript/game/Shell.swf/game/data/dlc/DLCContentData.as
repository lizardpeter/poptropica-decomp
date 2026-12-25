package game.data.dlc
{
   import game.managers.interfaces.IDLCValidator;
   import org.osflash.signals.Signal;
   
   public class DLCContentData
   {
      
      public var contentId:String = "";
      
      public var free:Boolean = false;
      
      public var purchased:Boolean = false;
      
      public var storeId:String;
      
      public var type:String;
      
      public var validationRequired:Boolean = false;
      
      public var checkValidity:Boolean = false;
      
      public var isValid:Boolean = true;
      
      public var errorSignal:Signal = new Signal(DLCContentData);
      
      public var stateSignal:Signal = new Signal(DLCContentData);
      
      private var _state:String = "";
      
      public var files:Array;
      
      public var packagedFileState:String;
      
      public var networkPath:String = "";
      
      public var fileIndex:int = 0;
      
      public var currentFile:String;
      
      public var onContentComplete:Function;
      
      public var onLoadProgress:Function;
      
      public var onDownloadCancel:Function;
      
      public var validatorDelegate:IDLCValidator;
      
      public var onPurchaseComplete:Function;
      
      public var onPurchaseCancel:Function;
      
      public var onPurchaseFail:Function;
      
      public function DLCContentData()
      {
         super();
      }
      
      public function get state() : String
      {
         return _state;
      }
      
      public function set state(param1:String) : void
      {
         if(_state != param1)
         {
            _state = param1;
            if(stateSignal != null)
            {
               stateSignal.dispatch(this);
            }
         }
      }
      
      public function reset() : void
      {
         onLoadProgress = null;
         onDownloadCancel = null;
         onPurchaseComplete = null;
         onPurchaseCancel = null;
         onPurchaseFail = null;
         fileIndex = 0;
         currentFile = "";
         if(stateSignal != null)
         {
            stateSignal.removeAll();
         }
         if(errorSignal != null)
         {
            errorSignal.removeAll();
         }
      }
      
      public function destroy() : void
      {
         reset();
         validatorDelegate = null;
         onContentComplete = null;
         files = null;
         stateSignal = null;
         errorSignal = null;
      }
   }
}

