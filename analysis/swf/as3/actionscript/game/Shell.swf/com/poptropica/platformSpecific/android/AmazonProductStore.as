package com.poptropica.platformSpecific.android
{
   import com.amazon.device.iap.cpt.AmazonIapV2;
   import com.amazon.device.iap.cpt.AmazonIapV2Event;
   import com.amazon.device.iap.cpt.GetProductDataResponse;
   import com.amazon.device.iap.cpt.GetPurchaseUpdatesResponse;
   import com.amazon.device.iap.cpt.GetUserDataResponse;
   import com.amazon.device.iap.cpt.NotifyFulfillmentInput;
   import com.amazon.device.iap.cpt.PurchaseReceipt;
   import com.amazon.device.iap.cpt.PurchaseResponse;
   import com.amazon.device.iap.cpt.ResetInput;
   import com.amazon.device.iap.cpt.SkuInput;
   import com.amazon.device.iap.cpt.SkusInput;
   import com.poptropica.interfaces.IProductStore;
   import flash.utils.Dictionary;
   import game.data.dlc.TransactionRequestData;
   
   public class AmazonProductStore implements IProductStore
   {
      
      public static const TYPE_USER_DATA:String = "userData";
      
      private static const NOT_SUPPORTED:String = "NOT_SUPPORTED";
      
      private static const SUCCESSFUL:String = "SUCCESSFUL";
      
      private static const FAILED:String = "FAILED";
      
      private static const FULFILLED:String = "FULFILLED";
      
      private static const UNAVAILABLE:String = "UNAVAILABLE";
      
      private static const INVALID_SKU:String = "INVALID_SKU";
      
      private static const ALREADY_PURCHASED:String = "ALREADY_PURCHASED";
      
      private var pendingRequests:Dictionary = new Dictionary();
      
      public function AmazonProductStore()
      {
         super();
         if(!AmazonIapV2.isSupported())
         {
            trace("Amazon Purchase is not supported on this platform");
            return;
         }
         AmazonIapV2.addEventListener("getUserDataResponse",onUserData);
         AmazonIapV2.addEventListener("purchaseResponse",onPurchase);
         AmazonIapV2.addEventListener("getProductDataResponse",onProductData);
         AmazonIapV2.addEventListener("getPurchaseUpdatesResponse",onPurchaseUpdate);
      }
      
      private function runSomeTests() : void
      {
         var trd:TransactionRequestData = new TransactionRequestData();
         trd.type = "userData";
         requestTransaction(trd);
         trd = TransactionRequestData.requestRestoreAll();
         requestTransaction(trd);
         trd = TransactionRequestData.requestDetails(new <String>["TestSKUSeptFourTwentyFifteen"]);
         requestTransaction(trd);
      }
      
      private function onUserData(e:AmazonIapV2Event) : void
      {
         trace("\nAmazonProductStore::onUserData()",e.toString());
         trace(JSON.stringify(e.getUserDataResponse));
         var theResponse:GetUserDataResponse = e.getUserDataResponse;
         var theRequest:TransactionRequestData = releasePendingRequest(theResponse.requestId);
         if(!theRequest)
         {
            trace("AmazonProductStore::onUserData() could not find TransactionRequestData for key",theResponse.requestId);
            return;
         }
         switch(theResponse.status)
         {
            case "SUCCESSFUL":
               theRequest.transactionData = {
                  "userId":theResponse.amazonUserData.userId,
                  "marketplace":theResponse.amazonUserData.marketplace
               };
               theRequest.completed();
               break;
            case "FAILED":
               theRequest.message = "failed to retrieve user data";
               theRequest.failed();
               break;
            case "NOT_SUPPORTED":
         }
      }
      
      private function onPurchase(e:AmazonIapV2Event) : void
      {
         trace("\nAmazonProductStore::onPurchase()",e.toString());
         trace(JSON.stringify(e.purchaseResponse));
         var theResponse:PurchaseResponse = e.purchaseResponse;
         var theRequest:TransactionRequestData = releasePendingRequest(theResponse.requestId);
         if(!theRequest)
         {
            trace("AmazonProductStore::onPurchase() could not find TransactionRequestData for key",theResponse.requestId);
            return;
         }
         switch(theResponse.status)
         {
            case "ALREADY_PURCHASED":
               theRequest.completed();
               break;
            case "SUCCESSFUL":
               theRequest.productId = theResponse.purchaseReceipt.sku;
               theRequest.transactionData = {
                  "userId":theResponse.amazonUserData.userId,
                  "marketplace":theResponse.amazonUserData.marketplace,
                  "receipt":{
                     "receiptId":theResponse.purchaseReceipt.receiptId,
                     "cancelDate":theResponse.purchaseReceipt.cancelDate,
                     "purchaseDate":theResponse.purchaseReceipt.purchaseDate,
                     "sku":theResponse.purchaseReceipt.sku,
                     "productType":theResponse.purchaseReceipt.productType
                  }
               };
               AmazonIapV2.notifyFulfillment(new NotifyFulfillmentInput(theResponse.purchaseReceipt.receiptId,"FULFILLED"));
               theRequest.completed();
               break;
            case "NOT_SUPPORTED":
               theRequest.message = "purchase not supported";
               theRequest.failed();
               break;
            case "FAILED":
               if(e.purchaseResponse.purchaseReceipt != null && e.purchaseResponse.purchaseReceipt.cancelDate != 0)
               {
                  theRequest.cancelled();
               }
               else
               {
                  theRequest.failed();
               }
               break;
            case "INVALID_SKU":
               theRequest.message = "invalid:" + theResponse.purchaseReceipt.sku;
               theRequest.failed();
         }
         if("SUCCESSFUL" != theResponse.status)
         {
            delete pendingRequests[theResponse.requestId];
         }
      }
      
      private function verifyReceipt(userID:String, receiptID:String, requestID:String) : void
      {
      }
      
      private function onReceiptVerification(someResponseContainer:Object) : void
      {
         var requestId:String = someResponseContainer.requestId;
         var theRequest:TransactionRequestData = releasePendingRequest(requestId);
         var receiptId:String = someResponseContainer.receiptId;
         if(someResponseContainer.succeeded)
         {
            AmazonIapV2.notifyFulfillment(new NotifyFulfillmentInput(receiptId,"FULFILLED"));
            theRequest.completed();
         }
         else
         {
            theRequest.message = "receipt verification failed";
            theRequest.failed();
         }
      }
      
      private function onProductData(e:AmazonIapV2Event) : void
      {
         var product:Object = null;
         trace("\nAmazonProductStore::onProductData()",e.toString());
         trace(JSON.stringify(e.getProductDataResponse));
         var theResponse:GetProductDataResponse = e.getProductDataResponse;
         var theRequest:TransactionRequestData = releasePendingRequest(theResponse.requestId);
         if(!theRequest)
         {
            trace("AmazonProductStore::onProductData() could not find TransactionRequestData for key",theResponse.requestId);
            return;
         }
         switch(theResponse.status)
         {
            case "SUCCESSFUL":
               theRequest.productDetails = [];
               for(var sku:String in theResponse.productDataMap)
               {
                  product = theResponse.productDataMap[sku];
                  theRequest.productDetails.push({
                     "icon":product.smallIconUrl,
                     "itemId":product.sku,
                     "itemType":product.productType,
                     "price":product.price,
                     "title":product.title,
                     "description":product.description
                  });
               }
               theRequest.transactionData = {"unavailableSkus":theResponse.unavailableSkus};
               theRequest.completed();
               break;
            case "NOT_SUPPORTED":
               theRequest.message = "product data not supported";
               theRequest.failed();
               break;
            case "FAILED":
               theRequest.failed();
         }
      }
      
      private function onPurchaseUpdate(e:AmazonIapV2Event) : void
      {
         var numReceipts:uint = 0;
         var i:int = 0;
         var theReceipt:PurchaseReceipt = null;
         trace("\nAmazonProductStore::onPurchaseUpdate()",e.toString());
         trace(JSON.stringify(e.getPurchaseUpdatesResponse));
         var theResponse:GetPurchaseUpdatesResponse = e.getPurchaseUpdatesResponse;
         var theRequest:TransactionRequestData = releasePendingRequest(theResponse.requestId);
         if(!theRequest)
         {
            trace("AmazonProductStore::onPurchaseUpdate() could not find TransactionRequestData for key",theResponse.requestId);
            return;
         }
         switch(theResponse.status)
         {
            case "SUCCESSFUL":
               numReceipts = uint(theResponse.receipts.length);
               for(i = 0; i < numReceipts; )
               {
                  theReceipt = theResponse.receipts[i];
                  trace("receipt SKU:",theReceipt.sku);
                  theRequest.productId = theReceipt.sku;
                  theRequest.transactionData = {
                     "receiptId":theReceipt.receiptId,
                     "cancelDate":theReceipt.cancelDate,
                     "purchaseDate":theReceipt.purchaseDate,
                     "productType":theReceipt.productType
                  };
                  trace("calling completed callback",theRequest.completed,"for",theRequest);
                  theRequest.completed();
                  i++;
               }
               theRequest.message = "Purchases have been restored";
               theRequest.restoredAll();
               break;
            case "NOT_SUPPORTED":
               theRequest.message = "purchase receipts not supported";
               theRequest.failed();
               break;
            case "FAILED":
               theRequest.failed();
         }
      }
      
      private function releasePendingRequest(theID:String) : TransactionRequestData
      {
         trace("\nAmazonProductStore::releasePendingRequest() gets id",theID,"will delete",pendingRequests[theID]);
         var theRequest:TransactionRequestData = pendingRequests[theID];
         delete pendingRequests[theID];
         return theRequest;
      }
      
      public function isSupported() : Boolean
      {
         return AmazonIapV2.isSupported();
      }
      
      public function isAvailable() : Boolean
      {
         return true;
      }
      
      public function requestTransaction(request:TransactionRequestData) : void
      {
         var pendingID:String = null;
         switch(request.type)
         {
            case "userData":
               pendingID = AmazonIapV2.getUserData().requestId;
               trace("A call to getUserData() returns a requestID:",pendingID);
               break;
            case TransactionRequestData.TYPE_DETAILS:
               pendingID = AmazonIapV2.getProductData(new SkusInput(request.productIds)).requestId;
               trace("Call 2 getProductData() returns a requestID:",pendingID);
               break;
            case TransactionRequestData.TYPE_PURCHASE:
               pendingID = AmazonIapV2.purchase(new SkuInput(request.productId)).requestId;
               trace("That call to purchase() returns a requestID:",pendingID);
               break;
            case TransactionRequestData.TYPE_RESTORE:
               pendingID = AmazonIapV2.getPurchaseUpdates(new ResetInput(true)).requestId;
               trace("To getPurchaseUpdates() returns a requestID:",pendingID);
         }
         if(pendingID)
         {
            pendingRequests[pendingID] = request;
         }
      }
      
      public function printTransaction(transaction:Object) : void
      {
         trace("No printing of transactions");
      }
      
      public function useLowerCase() : Boolean
      {
         return true;
      }
   }
}

