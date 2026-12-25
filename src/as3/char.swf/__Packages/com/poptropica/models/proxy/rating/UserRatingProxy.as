class com.poptropica.models.proxy.rating.UserRatingProxy extends com.poptropica.models.proxy.supportClasses.ProxyBase
{
   function UserRatingProxy()
   {
      super();
      this._errorMessage = "UserRatingProxy::(), ERROR LOADING USER ITEMS RATING";
   }
   function loadData(pCallBackFunction, pArrayOfIds)
   {
      this._callBackFunction = pCallBackFunction;
      for(var _loc3_ = 0; _loc3_ < pArrayOfIds.length; _loc3_++)
      {
         this._sender["item_ids_array[" + _loc3_ + "]"] = pArrayOfIds[_loc3_];
      }
      this._sender.login = this._model.login;
      this._sender.pass_hash = this._model.password_hash;
      this._sender.dbid = this._model.db_id;
      super.doConnect("ratings/get_user_items_ratings.php");
   }
}
