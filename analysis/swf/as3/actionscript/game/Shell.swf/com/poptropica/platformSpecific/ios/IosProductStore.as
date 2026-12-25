package com.poptropica.platformSpecific.ios
{
   import com.milkmangames.nativeextensions.ios.StoreKit;
   import com.milkmangames.nativeextensions.ios.StoreKitProduct;
   import com.milkmangames.nativeextensions.ios.events.StoreKitErrorEvent;
   import com.milkmangames.nativeextensions.ios.events.StoreKitEvent;
   import com.poptropica.AppConfig;
   import com.poptropica.interfaces.IProductStore;
   import engine.util.Command;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.utils.Timer;
   import game.data.dlc.TransactionRequestData;
   import game.util.Base64;
   
   public class IosProductStore implements IProductStore
   {
      
      private const RECEIPT_VERIFICATION_CALL:String = "/interface/call.php?class=PopAppPurchase&method=VerifyReceipt";
      
      private const TRANSACTION_TIMER_DELAY:int = 10000;
      
      private const _verifyReceipt:Boolean = false;
      
      private var _restoreCount:int = 0;
      
      private var _host:String;
      
      private var _vendorID:String;
      
      private var _transactionTimer:Timer;
      
      private var _transactionCount:Array;
      
      private var _onTransactionFailed:Function;
      
      private var _onTransactionFinished:Function;
      
      private var _request:TransactionRequestData;
      
      public function IosProductStore()
      {
         super();
         if(!this.isSupported())
         {
            trace(this,"IosProductStore purchases is not supported on this platform");
            return;
         }
         trace(this,"initializing IosProductStore");
         StoreKit.create();
         trace(this,"IosProductStore Initialized");
         if(!this.isAvailable())
         {
            trace(this,"App Store purchasing is disabled on this device.");
         }
         StoreKit.storeKit.setManualTransactionMode(false);
         trace(this," :: PoptropicaANE vendorId: " + _vendorID);
         this._transactionCount = [];
      }
      
      public function isSupported() : Boolean
      {
         trace(this,"isSupported()",StoreKit.isSupported());
         return StoreKit.isSupported();
      }
      
      public function isAvailable() : Boolean
      {
         trace(this,"isAvailable()",StoreKit.storeKit.isStoreKitAvailable());
         return StoreKit.storeKit.isStoreKitAvailable();
      }
      
      public function requestTransaction(request:TransactionRequestData) : void
      {
         _request = request;
         trace(this," :: requestTransaction : " + request.toString());
         switch(request.type)
         {
            case TransactionRequestData.TYPE_DETAILS:
               getProductDetails();
               break;
            case TransactionRequestData.TYPE_PURCHASE:
               getNonConsumableProduct();
               break;
            case TransactionRequestData.TYPE_RESTORE:
               restoreTransactions();
         }
      }
      
      private function getProductDetails() : void
      {
         trace(this,"getProductDetails()");
         StoreKit.storeKit.addEventListener("skProductDetailsLoaded",productDetailsSucceeded);
         StoreKit.storeKit.addEventListener("skProductDetailsFailed",productDetailsFailed);
         StoreKit.storeKit.loadProductDetails(_request.productIds);
      }
      
      public function productDetailsSucceeded(event:StoreKitEvent) : void
      {
         var product:StoreKitProduct = null;
         trace(this,"productDetailsSucceeded()",event);
         _request.productDetails = [];
         var i:uint = 0;
         while(event.validProducts && i < event.validProducts.length)
         {
            product = event.validProducts[i];
            trace(productDetailsToString(product));
            _request.productDetails.push(product as Object);
            i++;
         }
         removeProductDetailListeners();
         _request.completed();
      }
      
      private function productDetailsToString(product:StoreKitProduct) : String
      {
         var string:String = "";
         string += "title : " + product.title;
         string += "\rdescription: " + product.description;
         string += "\ridentifier: " + product.productId;
         string += "\rpriceLocale: " + product.localizedPrice;
         string += "\rlocalizedPrice  " + product.localizedPrice;
         return string + ("\rprice :" + product.price);
      }
      
      public function productDetailsFailed(event:StoreKitErrorEvent) : void
      {
         trace(this,"productDetailsFailed()",event.errorId,event.text);
         removeProductDetailListeners();
         _request.message = event.text;
         _request.failed();
      }
      
      private function removeProductDetailListeners() : void
      {
         StoreKit.storeKit.removeEventListener("skProductDetailsLoaded",productDetailsSucceeded);
         StoreKit.storeKit.removeEventListener("skProductDetailsFailed",productDetailsFailed);
      }
      
      public function getConsumableProduct(id:String, callback:Function, cancelCallback:Function, failCallback:Function, host:String) : void
      {
         trace(this,"getConsumableProduct()",id);
      }
      
      private function getNonConsumableProduct() : void
      {
         trace(this,"getNonConsumableProduct : for product id:",_request.productId);
         _onTransactionFailed = onPurchaseFailed;
         _onTransactionFinished = onPurchaseFinished;
         addPurchaseListeners();
         StoreKit.storeKit.purchaseProduct(_request.productId);
      }
      
      private function onPurchaseFinished(productId:String) : void
      {
         trace(this," :: onPurchaseFinished : for product id: " + productId);
         removePurchaseListener();
         _request.productId = productId;
         _request.errorType = "Purchase Completed";
         _request.message = "Purchase has successfully completed";
         _request.completed();
      }
      
      private function onPurchaseFailed(productId:String, type:String = "", message:* = "") : void
      {
         trace(this," :: onPurchaseFailed : for product id:",productId,"type:",type,"message:",message);
         removePurchaseListener();
         _request.productId = productId;
         _request.errorType = type;
         _request.message = message;
         _request.failed();
      }
      
      private function addPurchaseListeners() : void
      {
         trace(this,":: addPurchaseListeners()");
         StoreKit.storeKit.addEventListener("skPurchaseSucceeded",this.purchaseSucceeded);
         StoreKit.storeKit.addEventListener("skPurchaseCancelled",this.purchaseCancelled);
         StoreKit.storeKit.addEventListener("skPurchaseFailed",this.purchaseFailed);
      }
      
      private function removePurchaseListener() : void
      {
         trace(this,":: removePurchaseListeners()");
         StoreKit.storeKit.removeEventListener("skPurchaseSucceeded",this.purchaseSucceeded);
         StoreKit.storeKit.removeEventListener("skPurchaseCancelled",this.purchaseCancelled);
         StoreKit.storeKit.removeEventListener("skPurchaseFailed",this.purchaseFailed);
      }
      
      private function purchaseSucceeded(storeKitEvent:StoreKitEvent) : void
      {
         trace(this," :: purchaseTransactionSucceeded : storeKitEvent: ",storeKitEvent);
         if(false)
         {
            this._transactionCount.length = 0;
            startVerificationTimer();
            verifyReceipt(storeKitEvent);
         }
         else
         {
            manuallyFinishTransactions([storeKitEvent.transactionId]);
            _onTransactionFinished(storeKitEvent.productId);
         }
      }
      
      private function purchaseFailed(errorEvent:StoreKitErrorEvent) : void
      {
         trace(this," :: purchaseFailed : storeKitEvent:",errorEvent);
         manuallyFinishTransactions([errorEvent.transactionId]);
         var message:String = errorEvent.text;
         if(!AppConfig.production)
         {
            message += "\nError id " + errorEvent.errorId;
         }
         _onTransactionFailed(errorEvent.productId,"Apple Store Failure",message);
      }
      
      private function purchaseCancelled(storeKitEvent:StoreKitEvent) : void
      {
         trace(this,"purchaseTransactionCanceled : storeKitEvent:",storeKitEvent);
         removePurchaseListener();
         manuallyFinishTransactions([storeKitEvent.transactionId]);
         _request.errorType = "Purchase Cancelled";
         _request.message = "Purchase was cancelled.";
         _request.cancelled();
      }
      
      private function restoreTransactions() : void
      {
         trace(this,"restoreTransactions()");
         _restoreCount = 0;
         _transactionCount.length = 0;
         _onTransactionFinished = onRestorePurchaseFinished;
         _onTransactionFailed = onRestorePurchaseFailed;
         addTransactionRestoreListeners();
         StoreKit.storeKit.restoreTransactions();
      }
      
      private function onRestorePurchaseFinished(productId:String) : void
      {
         trace(this," :: onRestorePurchaseFinished : productId:",productId);
         _request.productId = productId;
         _request.productIds.push(productId);
         _request.completed();
         if(false)
         {
            _restoreCount--;
            if(_restoreCount == 0)
            {
               removeTransactionRestoreListener();
               _request.errorType = "Purchases Restored";
               _request.message = "Purchases have been restored.";
               _request.restoredAll();
            }
         }
      }
      
      private function onRestorePurchaseFailed(productId:String = "", type:String = "", message:* = "") : void
      {
         trace(this," :: onRestorePurchaseFailed : for product id:",productId,"type:",type,"message:",message);
         removeTransactionRestoreListener();
         _request.productId = productId;
         _request.errorType = type;
         _request.message = message;
         _request.failed();
      }
      
      private function addTransactionRestoreListeners() : void
      {
         StoreKit.storeKit.addEventListener("skPurchaseSucceeded",restoreTransactionSucceeded);
         StoreKit.storeKit.addEventListener("skPurchaseFailed",restoreTransactionFailed);
         StoreKit.storeKit.addEventListener("skTransactionsRestored",restoreAllTransactionsSucceeded);
         StoreKit.storeKit.addEventListener("skTransactionRestoreFailed",restoreAllTransactionFailed);
      }
      
      private function removeTransactionRestoreListener() : void
      {
         StoreKit.storeKit.removeEventListener("skPurchaseSucceeded",restoreTransactionSucceeded);
         StoreKit.storeKit.removeEventListener("skPurchaseFailed",restoreTransactionFailed);
         StoreKit.storeKit.removeEventListener("skTransactionsRestored",restoreAllTransactionsSucceeded);
         StoreKit.storeKit.removeEventListener("skTransactionRestoreFailed",restoreAllTransactionFailed);
      }
      
      private function restoreTransactionSucceeded(storeKitEvent:StoreKitEvent) : void
      {
         trace(this," :: restoreTransactionSucceeded : storeKitEvent:",storeKitEvent);
         if(false)
         {
            _restoreCount++;
            verifyReceipt(storeKitEvent);
         }
         else
         {
            this.manuallyFinishTransactions([storeKitEvent.productId]);
            _onTransactionFinished(storeKitEvent.productId);
         }
      }
      
      private function restoreAllTransactionsSucceeded(storeKitEvent:StoreKitEvent) : void
      {
         trace(this," :: restoreAllTransactionsSucceeded : StoreKitEvent:",storeKitEvent.toString());
         if(false)
         {
            startVerificationTimer();
         }
         else
         {
            removeTransactionRestoreListener();
            _request.errorType = "Purchases Restored";
            _request.message = "Purchases have been restored.";
            _request.restoredAll();
         }
      }
      
      private function restoreAllTransactionFailed(storeKitErrorEvent:StoreKitErrorEvent) : void
      {
         trace(this,"restoreAllTransactionFailed",storeKitErrorEvent.toString());
         _onTransactionFailed(storeKitErrorEvent.productId,"AppleStore Failure",storeKitErrorEvent.text);
      }
      
      private function restoreTransactionFailed(storeKitErrorEvent:StoreKitErrorEvent) : void
      {
         trace(this,"restoreTransactionFailed : StoreKitErrorEvent:",storeKitErrorEvent.toString());
         manuallyFinishTransactions([storeKitErrorEvent.transactionId]);
      }
      
      private function startVerificationTimer() : void
      {
         trace(this," :: verifyReceipt : start timer for verification call");
         this._transactionTimer = new Timer(10000,1);
         this._transactionTimer.addEventListener("timerComplete",verificationTimedOut);
         this._transactionTimer.start();
      }
      
      private function stopVerificationTimer() : void
      {
         if(_transactionTimer)
         {
            this._transactionTimer.stop();
            this._transactionTimer.removeEventListener("timerComplete",verificationTimedOut);
            this._transactionTimer = null;
         }
      }
      
      private function verificationTimedOut(event:TimerEvent) : void
      {
         trace(this," :: transactionTimerComplete");
         stopVerificationTimer();
         manuallyFinishTransactions(_transactionCount);
         _transactionCount.length = 0;
         if(Boolean(_onTransactionFailed))
         {
            _onTransactionFailed("","Verification Timeout","Transaction Verification timed out.\rTry again later.");
         }
      }
      
      private function verifyReceipt(storeKitEvent:StoreKitEvent) : void
      {
         this._transactionCount.push(storeKitEvent.productId);
         trace(this,"purchaseTransactionSucceeded : verifying receipt at host: " + _host);
         var req:URLRequest = new URLRequest("https://" + _host + "/interface/call.php?class=PopAppPurchase&method=VerifyReceipt");
         req.method = "POST";
         var urlVars:URLVariables = new URLVariables();
         urlVars.receipt = Base64.encode(storeKitEvent.receipt);
         urlVars.id = _vendorID;
         urlVars["use"] = AppConfig.production ? "production" : "test";
         req.data = urlVars;
         var ldr:URLLoader = new URLLoader(req);
         ldr.addEventListener("ioError",Command.create(onVerificationError,storeKitEvent));
         ldr.addEventListener("complete",Command.create(onVerificationComplete,ldr,storeKitEvent));
         ldr.load(req);
      }
      
      private function onVerificationError(e:IOErrorEvent, storeKitEvent:StoreKitEvent) : void
      {
         trace(this," :: onVerificationError : server can\'t be reached, error: " + e);
         stopVerificationTimer();
         removeTransactionID(storeKitEvent.productId);
         manuallyFinishTransactions([storeKitEvent.transactionId]);
         if(Boolean(_onTransactionFailed))
         {
            _onTransactionFailed(storeKitEvent.productId,"Server Error","Can\'t reach server, try again later.");
         }
      }
      
      private function onVerificationComplete(e:Event, ldr:URLLoader, storeKitEvent:StoreKitEvent) : void
      {
         stopVerificationTimer();
         removeTransactionID(storeKitEvent.productId);
         var response:Object = JSON.parse(ldr.data);
         trace(this," :: onVerificationComplete : receipt validation success, status code: " + response.statusCode + " response anser: " + response.answer);
         switch(response.answer)
         {
            case "ok":
               trace(this,"purchaseTransactionSucceeded answer: ok, status code: " + response.statusCode);
               if(response.statusCode == 0)
               {
                  manuallyFinishTransactions([storeKitEvent.transactionId]);
                  _onTransactionFinished(storeKitEvent.productId);
               }
               else
               {
                  manuallyFinishTransactions([storeKitEvent.transactionId]);
                  _onTransactionFailed(storeKitEvent.productId,"Server Error",response.message);
               }
               break;
            case "missing":
               trace(this,"purchaseTransactionSucceeded answer: missing");
               manuallyFinishTransactions([storeKitEvent.transactionId]);
               _onTransactionFailed(storeKitEvent.productId,"Server Error",response.message);
               break;
            case "invalid":
               trace(this,"purchaseTransactionSucceeded answer: invalid");
               manuallyFinishTransactions([storeKitEvent.transactionId]);
               _onTransactionFailed(storeKitEvent.productId,"Server Error",response.message);
               break;
            default:
               trace(this,"purchaseTransactionSucceeded answer: " + response.answer + " is not a valid anser type.");
               manuallyFinishTransactions([storeKitEvent.transactionId]);
               _onTransactionFailed(storeKitEvent.productId,"Server Error",response.message);
         }
      }
      
      private function manuallyFinishTransactions(productIDArray:Array) : void
      {
         var i:int = 0;
         if(false)
         {
            if(productIDArray.length > 0)
            {
               for(i = 0; i < productIDArray.length; )
               {
                  StoreKit.storeKit.manualFinishTransaction(productIDArray[i]);
                  i++;
               }
            }
            else
            {
               trace(this," :: manuallyFinishTransactions : productIDArray is empty");
            }
         }
      }
      
      private function removeTransactionID(id:String) : void
      {
         var i:int = 0;
         if(_transactionCount.length > 0)
         {
            for(i = 0; i < _transactionCount.length; )
            {
               if(_transactionCount[i] == id)
               {
                  _transactionCount.splice(i,1);
               }
               i++;
            }
         }
      }
      
      public function printTransaction(transaction:Object) : void
      {
         trace(this,"printTransaction",transaction as StoreKitErrorEvent);
         trace("-------------------in Print Transaction----------------------");
         trace("identifier :" + transaction.productId);
         trace("productIdentifier: " + transaction.validProducts[0].title);
         trace("receipt: " + transaction.receipt);
         trace("originalTransaction: " + transaction.originalTransactionId);
         trace("---------end of print transaction----------------------------");
      }
      
      public function useLowerCase() : Boolean
      {
         return false;
      }
   }
}

