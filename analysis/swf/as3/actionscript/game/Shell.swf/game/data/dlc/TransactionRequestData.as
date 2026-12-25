package game.data.dlc
{
   public class TransactionRequestData
   {
      
      public static var TYPE_PURCHASE:String = "purchase";
      
      public static var TYPE_RESTORE:String = "restore";
      
      public static var TYPE_DETAILS:String = "details";
      
      public static var STATE_FAILED:String = "failed";
      
      public static var STATE_CANCELLED:String = "cancelled";
      
      public static var STATE_COMPLETED:String = "completed";
      
      public static var STATE_RESTORED_ALL:String = "restored_all";
      
      public var type:String;
      
      public var productId:String;
      
      public var productIds:Vector.<String>;
      
      public var host:String;
      
      public var state:String;
      
      public var productDetails:Array;
      
      public var errorType:String;
      
      public var message:String;
      
      public var transactionData:Object;
      
      public var transactionComplete:Function;
      
      public var completeCallback:Function;
      
      public var cancelCallback:Function;
      
      public var failCallback:Function;
      
      public var restoredAllCallback:Function;
      
      public function TransactionRequestData()
      {
         super();
      }
      
      public static function requestPurchase(param1:String = "", param2:Function = null, param3:Function = null, param4:Function = null, param5:Function = null, param6:String = "") : TransactionRequestData
      {
         var _loc7_:TransactionRequestData = new TransactionRequestData();
         _loc7_.type = TransactionRequestData.TYPE_PURCHASE;
         _loc7_.productId = param1;
         _loc7_.transactionComplete = param2;
         _loc7_.failCallback = param5;
         _loc7_.completeCallback = param3;
         _loc7_.cancelCallback = param4;
         _loc7_.host = param6;
         return _loc7_;
      }
      
      public static function requestRestoreAll(param1:Function = null, param2:Function = null, param3:Function = null, param4:Function = null, param5:String = "") : TransactionRequestData
      {
         var _loc6_:TransactionRequestData = new TransactionRequestData();
         _loc6_.type = TransactionRequestData.TYPE_RESTORE;
         _loc6_.transactionComplete = param1;
         _loc6_.restoredAllCallback = param2;
         _loc6_.failCallback = param3;
         _loc6_.completeCallback = param4;
         _loc6_.host = param5;
         _loc6_.productIds = new Vector.<String>();
         return _loc6_;
      }
      
      public static function requestDetails(param1:Vector.<String> = null, param2:Function = null, param3:Function = null, param4:Function = null, param5:String = "") : TransactionRequestData
      {
         var _loc6_:TransactionRequestData = new TransactionRequestData();
         _loc6_.type = TransactionRequestData.TYPE_DETAILS;
         _loc6_.transactionComplete = param2;
         _loc6_.productIds = param1;
         _loc6_.failCallback = param4;
         _loc6_.completeCallback = param3;
         _loc6_.host = param5;
         return _loc6_;
      }
      
      public function sendState(param1:String) : void
      {
         this.state = param1;
         if(Boolean(transactionComplete))
         {
            transactionComplete(this,this.state);
         }
      }
      
      public function failed() : void
      {
         this.state = STATE_FAILED;
         if(Boolean(transactionComplete))
         {
            transactionComplete(this,STATE_FAILED);
         }
         if(Boolean(failCallback))
         {
            failCallback(this);
         }
      }
      
      public function cancelled() : void
      {
         this.state = STATE_CANCELLED;
         if(Boolean(transactionComplete))
         {
            transactionComplete(this,STATE_CANCELLED);
         }
         if(Boolean(cancelCallback))
         {
            cancelCallback(this);
         }
      }
      
      public function completed() : void
      {
         this.state = STATE_COMPLETED;
         if(Boolean(transactionComplete))
         {
            transactionComplete(this,STATE_COMPLETED);
         }
         if(Boolean(completeCallback))
         {
            completeCallback(this,this.productId);
         }
      }
      
      public function restoredAll() : void
      {
         this.state = STATE_RESTORED_ALL;
         if(Boolean(transactionComplete))
         {
            transactionComplete(this,STATE_RESTORED_ALL);
         }
         if(Boolean(restoredAllCallback))
         {
            restoredAllCallback(this);
         }
      }
      
      public function toString() : String
      {
         var _loc1_:String = "[TransactionRequestData";
         _loc1_ += " type:" + type + " state:" + state + " productId:" + productId;
         _loc1_ += " errorType:" + errorType + " message:" + message + " host:" + host;
         return _loc1_ + "]";
      }
   }
}

