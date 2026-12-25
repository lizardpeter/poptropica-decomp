class com.poptropica.controllers.commands.StartUpCommand extends com.poptropica.controllers.commands.CommandDispatcher
{
   function StartUpCommand(pMvClip)
   {
      super();
      com.poptropica.util.Debug.trace("StartupCommand::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._rt_target = pMvClip;
   }
   function exec()
   {
      com.poptropica.util.Debug.trace("StartUpCommand::exec()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      var _loc2_ = com.poptropica.models.PopModel.getInstance();
      var _loc5_ = com.poptropica.controllers.PopController.getInstance(_loc2_);
      com.poptropica.util.Prototype.forceAllRelativeLoadClipCallsToUseAbsURLsBasedOnRootDomain();
      _loc2_.__set__isTestMode(!com.poptropica.util.PopUtils.isURLLive(this._rt_target._url));
      _loc2_.__set__rt_mc(this._rt_target);
      this.setUpRootJSFunction();
      com.poptropica.util.Debug.trace("_rt_target.state=" + this._rt_target.state, com.poptropica.util.Debug.VERBOSE_MESSAGE);
      if(!this._rt_target.state)
      {
         _loc2_.__set__state(com.poptropica.models.PopAppStates.RETURN_USER_STANDARD);
         if(flash.external.ExternalInterface.available)
         {
            flash.external.ExternalInterface.call("dbug", "no _rt_target.state. isle? " + this._rt_target.island);
         }
      }
      else
      {
         _loc2_.__set__state(this._rt_target.state);
      }
      var _loc3_ = this._rt_target.island;
      var _loc4_ = this._rt_target.desc;
      com.poptropica.util.Debug.trace("StartupCommand :: gets island " + _loc3_ + " : mIncomingFVarDesc : " + _loc4_, com.poptropica.util.Debug.WARNING);
      if(!this._rt_target.startup_path)
      {
         _loc2_.__set__startup_path("gameplay");
      }
      else
      {
         _loc2_.__set__startup_path(this._rt_target.startup_path);
      }
      if(_loc3_ == undefined)
      {
         _loc3_ = "Home";
      }
      if(_loc4_ == undefined)
      {
         _loc4_ = "Home";
      }
      if(_loc3_ == "Home")
      {
         _loc2_.cleanOutCampaignData();
      }
      _loc2_.__set__island(_loc3_);
      _loc2_.__set__desc(_loc4_);
      _loc2_.__set__gameplay_url("gameplay.swf");
      _loc5_.loadingSequenceComplete("startup");
   }
   function setUpRootJSFunction()
   {
      var _loc2_ = com.poptropica.models.PopModel.getInstance();
      var mPopController = com.poptropica.controllers.PopController.getInstance(_loc2_);
      this._rt_target.JSToAS2Bridge = function(pDataStr)
      {
         <com.poptropica.controllers.PopController>(mPopController).sendUpdateNotification(com.poptropica.models.PopUpdateNotificationTypes.JS_TO_AS2_BRIDGE_EVENT, pDataStr);
      };
   }
   function notifyCommandComplete()
   {
      this.dispatchEvent(new com.poptropica.controllers.events.CommandEvent(com.poptropica.controllers.events.CommandEvent.COMMAND_COMPLETE));
   }
}
