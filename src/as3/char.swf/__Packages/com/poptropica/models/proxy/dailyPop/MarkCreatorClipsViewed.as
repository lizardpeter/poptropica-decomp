class com.poptropica.models.proxy.dailyPop.MarkCreatorClipsViewed extends com.poptropica.models.proxy.supportClasses.ProxyBase
{
   function MarkCreatorClipsViewed()
   {
      super();
      this._errorMessage = "MarkCreatorClipsViewed::(), ERROR LOADING mark_clips_viewed.php STREAM";
   }
   function sendData(pCallBackFunction, pArrayOfIds)
   {
      this._callBackFunction = pCallBackFunction;
      this._sender.login = this._model.__get__poptropica_user().login;
      this._sender.pass_hash = this._model.__get__poptropica_user().password_hash;
      this._sender.dbid = this._model.db_id;
      for(var _loc3_ = 0; _loc3_ < pArrayOfIds.length; _loc3_++)
      {
         this._sender["creator_clip_ids_array[" + _loc3_ + "]"] = pArrayOfIds[_loc3_];
      }
      super.doConnect("creatorClips/mark_clips_viewed.php");
   }
}
