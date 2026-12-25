function firstStartup()
{
   statsBtn.navFrame = "stats_page";
   storeBtn.navFrame = "store_page";
   stuffBtn.navFrame = "stuff_page";
   statsBtn._visible = stuffBtn._visible = storeBtn._visible = closeBtn._visible = false;
   statsBtn.onRollOver = stuffBtn.onRollOver = storeBtn.onRollOver = closeBtn.onRollOver = com.poptropica.util.EventDelegate.create(this,handPointer);
   statsBtn.onPress = stuffBtn.onPress = storeBtn.onPress = doNavBtn;
   _root.avatar.updateIslandData(["Store","Rental"],Delegate.create(this,storeItemDataUpdated));
}
function arrowPointer()
{
   popController.setPointerDisplay("arrow");
}
function handPointer()
{
   popController.setPointerDisplay("click");
}
function storeItemDataUpdated()
{
   gStoreItemDataUpdated = true;
}
function loadChars()
{
   delete this.onEnterFrame;
   delete sender;
   delete recent_lv;
   delete credits_lv;
   com.poptropica.models.PopModelConst.gameplayMC.pointer.gotoAndStop("arrow");
   if(com.poptropica.models.PopModelConst.gameplayMC.loadStore)
   {
      com.poptropica.models.PopModelConst.gameplayMC.loadStore = false;
      gotoAndStop("store_page");
   }
   else if(com.poptropica.models.PopModelConst.gameplayMC.openStoreMemRenewAgain)
   {
      gotoAndStop("stats_page");
      com.poptropica.models.PopModelConst.gameplayMC.openStoreMemRenewAgain = false;
      buyMembership();
   }
   else
   {
      gotoAndStop("store_page");
      if(com.poptropica.models.PopModelConst.gameplayMC.openStoreMemRenew)
      {
         com.poptropica.models.PopModelConst.gameplayMC.openStoreMemRenew = false;
         trace(" ---------- ");
         trace("openStoreMemRenew");
         buyCredits();
      }
   }
   stats_char.createBackPlayer();
   stats_char.avatar.setParts();
   stats_char._alpha = 100;
}
function doNavBtn()
{
   com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("","StoreEvent","StatsTabClicked");
   gotoAndStop(this.navFrame);
}
function setNavBtns(stats, store, stuff)
{
   if(stats == true)
   {
      statsBtn._visible = true;
   }
   else
   {
      statsBtn._visible = false;
   }
   if(store == true)
   {
      storeBtn._visible = true;
   }
   else
   {
      storeBtn._visible = false;
   }
   if(stuff == true)
   {
      stuffBtn._visible = true;
   }
   else
   {
      stuffBtn._visible = false;
   }
}
function showMustRegister(type)
{
   var clip = attachMovie("MessageClip","PopupClip",11);
   clip.messageFld.text = "Only users with saved games\ncan purchase Poptropica " + type + ".\nWould you like to save your game now?";
   clip.yesFld.text = "Save Game";
   clip.noFld.text = "No Thanks";
   clip.btnYes.onRelease = function()
   {
      com.poptropica.controllers.PopController.getInstance().returnToGameAndSave();
   };
   clip.btnNo.onRelease = function()
   {
      clip.removeMovieClip();
   };
   clip.swapDepths(10);
}
function buyMembership()
{
   com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("BuyMembership","Click","Store");
   com.poptropica.controllers.PopController.getInstance().showFrameworkPopup("popups/membership_tour.swf",null);
}
function buyCredits()
{
   var _loc1_ = attachMovie("PurchaseCreditsPopup","PopupClip",11);
}
function checkMembership()
{
   trace("************ CHECKING MEMBERSHIP ****************");
   trace("isRegistered : " + com.poptropica.models.PopModelConst.avatar.isRegistred());
   var _loc2_;
   var _loc3_;
   if(com.poptropica.models.PopModelConst.avatar.isRegistred())
   {
      _loc2_ = new LoadVars();
      _loc3_ = new LoadVars();
      _loc3_.onLoad = function(success)
      {
         trace("MEMBERSHIP LOAD : success : " + success + " status : " + this.status + " memstatus : " + this.memstatus + " memdate : " + this.memdate);
         if(success)
         {
            if(this.status != "nologin" && this.status != "badpass" && this.status != "dberror")
            {
               com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.mem_status = this.memstatus;
               com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.mem_date = this.memdate;
               com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.mem_timestamp = new Date().getTime();
            }
         }
         loadChars();
      };
      _loc2_.login = com.poptropica.models.PopModelConst.avatar.loadLogin();
      _loc2_.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
      _loc2_.dbid = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.dbid;
      _loc2_.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/get_mem_status.php",_loc3_,"POST");
   }
   else
   {
      loadChars();
   }
}
function buyMemPopup()
{
   var _loc3_;
   var _loc2_;
   if(com.poptropica.models.PopModelConst.avatar.isRegistred())
   {
      _loc3_ = ["","Membership","IslandAccess","Costumes","GoldCards","BuyorAsk"];
      trace("CURRENT FRAME : " + PopupClip._currentframe);
      com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("","MembershipEvent","BuyCreditsOrMembership");
      com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("","StoreEvent","GetMembership",_loc3_[PopupClip._currentframe]);
      _loc2_ = this._parent.createEmptyMovieClip("send_mc",1);
      _loc2_.login = com.poptropica.models.PopModelConst.avatar.loadLogin();
      _loc2_.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
      _loc2_.logged_in = !com.poptropica.models.PopModelConst.avatar.isRegistred() ? 0 : 1;
      _loc2_.getURL(com.poptropica.models.PopModelConst.prefix + "/store/buy-membership.html","_blank","POST");
      com.poptropica.controllers.PopController.getInstance().returnToGame();
   }
   else
   {
      showMustRegister("membership");
   }
}
function buyCreditsPopup()
{
   var _loc2_;
   if(com.poptropica.models.PopModelConst.avatar.isRegistred())
   {
      com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("","MembershipEvent","BuyCreditsOrMembership");
      _loc2_ = this._parent.createEmptyMovieClip("send_mc",1);
      _loc2_.login = com.poptropica.models.PopModelConst.avatar.loadLogin();
      _loc2_.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
      _loc2_.logged_in = !com.poptropica.models.PopModelConst.avatar.isRegistred() ? 0 : 1;
      _loc2_.getURL(com.poptropica.models.PopModelConst.prefix + "/store/buy-membership.html","_blank","POST");
      com.poptropica.controllers.PopController.getInstance().returnToGame();
   }
   else
   {
      showMustRegister("credits");
   }
}
function buyMobilePopup()
{
   var _loc2_;
   if(com.poptropica.models.PopModelConst.avatar.isRegistred())
   {
      com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("","MembershipEvent","BuyCreditsMobile");
      _loc2_ = this._parent.createEmptyMovieClip("send_mc",1);
      _loc2_.login = com.poptropica.models.PopModelConst.avatar.loadLogin();
      _loc2_.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
      _loc2_.logged_in = !com.poptropica.models.PopModelConst.avatar.isRegistred() ? 0 : 1;
      _loc2_.getURL(com.poptropica.models.PopModelConst.prefix.split("https").join("http") + "/store/buy-mobile.html","_blank","POST");
      com.poptropica.controllers.PopController.getInstance().returnToGame();
   }
   else
   {
      showMustRegister("credits");
   }
}
function doActiveCardAction()
{
   trace("DO active card Action : " + PopupClip);
   PopupClip.card.container.card.outfit.model.avatar.item.action();
   PopupClip.card.container.card.outfit.model.avatar.head.action();
   PopupClip.card.container.card.outfit.model.avatar.pack.action();
   PopupClip.card.container.card.outfit.model.avatar.body.action();
   PopupClip.card.container.card.outfit.model.avatar.hair.action();
}
var stats = new com.poptropica.sections.Stats(this);
var popController = stats.controller;
var sender = new LoadVars();
var credits_lv = new LoadVars();
var recent_lv = new LoadVars();
var gStoreItemDataUpdated = false;
stop();
firstStartup();
onEnterFrame = function()
{
   if(this._framesloaded < this._totalframes || !gStoreItemDataUpdated)
   {
      return undefined;
   }
   delete this.onEnterFrame;
   if(com.poptropica.models.PopModelConst.avatar.isRegistred())
   {
      sender.name = com.poptropica.models.PopModelConst.avatar.loadLogin();
      sender.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
      sender.dbid = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.dbid;
      sender.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/get_credits.php",credits_lv,"POST");
   }
   else
   {
      loadChars();
   }
};
credits_lv.onLoad = function(success)
{
   if(success)
   {
      com.poptropica.models.PopModelConst.avatar.saveCredits(this.credits);
      com.poptropica.models.PopModelConst.avatar.saveCreditChange(this.credit_change);
   }
   checkMembership();
};
