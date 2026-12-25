package com.poptropica.platformSpecific.android
{
   import com.milkmangames.nativeextensions.android.AndroidIAB;
   import com.milkmangames.nativeextensions.android.AndroidItemDetails;
   import com.milkmangames.nativeextensions.android.events.AndroidBillingErrorEvent;
   import com.milkmangames.nativeextensions.android.events.AndroidBillingEvent;
   import com.poptropica.interfaces.IProductStore;
   import flash.utils.Timer;
   import game.data.dlc.TransactionRequestData;
   
   public class AndroidProductStore implements IProductStore
   {
      
      private const TRANSACTION_TIMER_DELAY:int = 10000;
      
      private var _restoreCallback:Function;
      
      private var _restoreLength:int = 0;
      
      private var _productDetailsCallback:Function;
      
      private var _nonConsumableProductCallback:Function;
      
      private var _cancelCallback:Function;
      
      private var _failCallback:Function;
      
      private var _host:String;
      
      private var _vendorID:String;
      
      private var _transactionTimer:Timer;
      
      private var _request:TransactionRequestData;
      
      public function AndroidProductStore()
      {
         super();
         if(!this.isSupported())
         {
            trace(this,"AndroidProductStore purchasing is not supported on this platform");
            return;
         }
         trace(this,"initializing AndroidProductStore");
         AndroidIAB.create();
         trace(this,"AndroidProductStore Initialized");
         AndroidIAB.androidIAB.addEventListener("iabBillingServiceReady",onServiceReady);
         AndroidIAB.androidIAB.addEventListener("iabBillingServiceNotSupported",onServiceUnsupported);
         AndroidIAB.androidIAB.addEventListener("iabPurchaseSucceeded",purchaseTransactionSucceeded);
         AndroidIAB.androidIAB.addEventListener("iabPurchaseFailed",purchaseTransactionFailed);
         AndroidIAB.androidIAB.addEventListener("INVENTORY_LOADED",restoreTransactionSucceeded);
         AndroidIAB.androidIAB.addEventListener("INVENTORY_FAILED",restoreTransactionFailed);
         AndroidIAB.androidIAB.startBillingService("MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAmPnvDZ+hwL3QQNx+7W50XkmWfTgVBULPB5O+7CQQtIFXoy0PpmiYL7m20fVCk3nxhZHSgtSHcOxQ/dX1zMbTQJtltKiPDP4RrpNnDEZzUb+37UB8YZxH6Il9xR6nkI9oetmcUBWtGod4URMTdgVDDgBJhGNsNinV/cK29DKGUMeXJetY0pCl5RL/T2ezDvB0Tq+O2SBKjMlp4OfVYoBIoY++h3J3VuyKeaAHlfNZ2k1T3Qrz2EN+vDGYABtPBCJGbM4jrx7VrVaPGYXI63YXIxDt21Z7x+p4EFAbkpVBiCL1Pp3yC0aoSjeIyRZOxVC52czKVNSKxoxPJ63V7+aPRQIDAQAB");
      }
      
      public function requestTransaction(request:TransactionRequestData) : void
      {
         _request = request;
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
      
      private function onServiceReady(event:AndroidBillingEvent) : void
      {
         trace(this,"onServiceReady");
         if(!this.isAvailable())
         {
            trace(this,"App Store purchasing is disabled on this device.");
         }
         else
         {
            trace(this,"App store purchasing should work");
         }
      }
      
      private function onServiceUnsupported(event:AndroidBillingEvent) : void
      {
         trace(this,"onServiceUnsupported");
      }
      
      public function isSupported() : Boolean
      {
         trace(this,"isSupported()",AndroidIAB.isSupported());
         return AndroidIAB.isSupported();
      }
      
      public function isAvailable() : Boolean
      {
         trace(this,"isAvailable()",AndroidIAB.androidIAB.areSubscriptionsSupported());
         return AndroidIAB.androidIAB.areSubscriptionsSupported();
      }
      
      private function getProductDetails() : void
      {
         trace(this,"getProductDetails()");
         AndroidIAB.androidIAB.loadItemDetails(_request.productIds);
      }
      
      public function productDetailsSucceeded(event:AndroidBillingEvent) : void
      {
         trace(this,"productDetailsSucceeded()",event);
         _request.productDetails = [];
         for each(var item:AndroidItemDetails in event.itemDetails)
         {
            trace(productDetailsToString(item));
            _request.productDetails.push(item as Object);
         }
         _request.completed();
      }
      
      private function productDetailsToString(item:AndroidItemDetails) : String
      {
         var string:String = "";
         string += "item id:" + item.itemId;
         string += "\rtitle:" + item.title;
         string += "\rdescription:" + item.description;
         return string + ("\rprice:" + item.price);
      }
      
      public function productDetailsFailed(event:AndroidBillingErrorEvent) : void
      {
         trace(this,"productDetailsFailed()",event.errorID,event.text);
         _request.message = event.text + " " + event.errorID;
         _request.errorType = "GoogleStoreFailure";
         _request.failed();
      }
      
      private function getConsumableProduct(id:String, callback:Function, cancelCallback:Function, failCallback:Function, host:String) : void
      {
         trace(this,"getConsumableProduct()",id);
      }
      
      private function getNonConsumableProduct() : void
      {
         trace(this,"getNonConsumableProduct()",_request.productId);
         AndroidIAB.androidIAB.purchaseItem(_request.productId);
      }
      
      private function purchaseTransactionSucceeded(event:AndroidBillingEvent) : void
      {
         _request.productId = event.itemId;
         _request.completed();
      }
      
      private function purchaseTransactionFailed(event:AndroidBillingErrorEvent) : void
      {
         _request.productId = event.itemId;
         if(event.errorID == 7)
         {
            trace(this,"User already purchased this item, changing this to a purchase success",event,event.itemId);
            _request.completed();
            return;
         }
         trace(this,"purchaseTransactionFailed",event,event.itemId);
         _request.errorType = "GoogleStoreFailure";
         _request.message = event.text + " " + event.errorID;
         _request.failed();
      }
      
      private function restoreTransactions() : void
      {
         trace(this,"restoreTransactions");
         AndroidIAB.androidIAB.loadPlayerInventory();
      }
      
      private function restoreTransactionSucceeded(event:AndroidBillingEvent) : void
      {
         var i:int = 0;
         trace(this,"restoreTransactionSucceeded");
         for(i = 0; i < event.purchases.length; )
         {
            _request.productId = event.purchases[i].itemId;
            _request.completed();
            i++;
         }
         _request.message = "Purchases have been restored.";
         _request.restoredAll();
      }
      
      private function restoreTransactionFailed(event:AndroidBillingErrorEvent) : void
      {
         trace(this,"restoreTransactionFailed",event);
         _request.message = event.text + " " + event.errorID;
         _request.errorType = "ProductStoreFailure";
         _request.productId = event.itemId;
         _request.failed();
      }
      
      public function printTransaction(transaction:Object) : void
      {
      }
      
      public function useLowerCase() : Boolean
      {
         return true;
      }
   }
}

