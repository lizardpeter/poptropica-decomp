class com.poptropica.models.proxy.rating.ItemsRatingsProxy extends com.poptropica.models.proxy.supportClasses.ProxyBase
{
   function ItemsRatingsProxy()
   {
      super();
      this._errorMessage = "ItemsRatingsProxy::(), ERROR LOADING ITEMS RATING";
   }
   function loadData(pCallBackFunction, pArrayOfIds)
   {
      this._callBackFunction = pCallBackFunction;
      for(var _loc3_ = 0; _loc3_ < pArrayOfIds.length; _loc3_++)
      {
         this._sender["item_ids_array[" + _loc3_ + "]"] = pArrayOfIds[_loc3_];
      }
      super.doConnect("ratings/get_items_ratings.php");
   }
}
