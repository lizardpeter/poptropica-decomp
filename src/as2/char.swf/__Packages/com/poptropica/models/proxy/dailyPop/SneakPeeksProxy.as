class com.poptropica.models.proxy.dailyPop.SneakPeeksProxy extends com.poptropica.models.proxy.supportClasses.ProxyBase
{
   function SneakPeeksProxy()
   {
      super();
      this._errorMessage = "SneakPeeksProxy::(), ERROR LOADING SNEAK PEEK PROXY";
   }
   function loadData(pCallBackFunction)
   {
      this._callBackFunction = pCallBackFunction;
      if(this._model.__get__SNEAK_PEEKS_QUANTITY() != null && this._model.__get__SNEAK_PEEKS_QUANTITY() != undefined)
      {
         this._sender.quantity = this._model.SNEAK_PEEKS_QUANTITY;
      }
      if(this._model.__get__offsetSneakPeeks() != null && this._model.__get__offsetSneakPeeks() != undefined)
      {
         this._sender.offset = this._model.offsetSneakPeeks;
      }
      super.doConnect("creatorClips/get_creator_clips.php");
   }
}
