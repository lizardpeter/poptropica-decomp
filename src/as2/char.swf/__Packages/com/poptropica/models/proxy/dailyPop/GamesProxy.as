class com.poptropica.models.proxy.dailyPop.GamesProxy extends com.poptropica.models.proxy.supportClasses.ProxyBase
{
   function GamesProxy()
   {
      super();
      this._errorMessage = "GamesProxy::(), ERROR LOADING GAMES STREAM";
   }
   function loadData(pCallBackFunction, pPartnerId) /*: 5 4 3 */
   {
      this._callBackFunction = pCallBackFunction;
      this._sender.partner_id = pPartnerId;
      super.doConnect("games/interface/get_games.php");
   }
}
