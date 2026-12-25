function showTour()
{
   com.poptropica.controllers.PopController.getInstance().showFrameworkPopup("popups/membership_tour.swf", null);
}
function showMembersOnlyPopup()
{
   com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("MembersOnlyCard", "ShowMembersOnlyPopup");
   var clip = attachMovie("MembersOnlyPopup", "PopupClip", 11);
   clip.okButton.onRelease = function()
   {
      clip.removeMovieClip();
   };
   clip.getButton.onRelease = Delegate.create(this, getMembershipButtonPressed);
}
function getMembershipButtonPressed()
{
   com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("MembersOnlyCard", "GetMembershipClickedFromConfirm");
   PopupClip.removeMovieClip();
   showTour();
}
function buyButtonPressed() /*: 8 */
{
   if(btnBuy._alpha < 100)
   {
      showMembersOnlyPopup();
      return;
   }
   if(!popModel.__get__avatar().isRegistred())
   {
      var clip = this._parent.attachMovie("MessageClip", "PopupClip", 11);
      clip.messageFld.text = "Only users with saved games can purchase items with Poptropica credits.\nWould you like to save your game now?";
      clip.yesFld.text = "Save Game";
      clip.noFld.text = "No Thanks";
      clip.btnYes.onRelease = function()
      {
         com.poptropica.controllers.PopController.getInstance().returnToGameAndSave();
      };
      clip.btnNo.onRelease = function()
      {
         PopStore.INST.unpause();
         clip.removeMovieClip();
      };
      clip.swapDepths(10);
      this.removeMovieClip();
      return;
   }
   if(parseInt(price) > parseInt(popModel.__get__avatar().loadCredits()))
   {
      if(notEnoughCreditsToolTip._alpha == 0)
      {
         caurina.transitions.Tweener.addTween(notEnoughCreditsToolTip, {_alpha: 100, _xscale: 100, _yscale: 100, time: 0.25, transition: "linear"});
      }
      return;
   }
   takeClick._visible = true;
   sender.login = popModel.__get__avatar().loadLogin();
   sender.password_hash = gLSO.data.password;
   sender.dbid = gLSO.data.dbid;
   sender.item_id = id;
   sender.sendAndLoad(_root.getPrefix() + "/redeem_credits.php", receiver, "POST");
}
var popModel = com.poptropica.models.PopModel.getInstance();
var popController = com.poptropica.controllers.PopController.getInstance(popModel);
var gLSO = SharedObject.getLocal("Char", "/");
var sender = new LoadVars();
var receiver = new LoadVars();
takeClick.onRollOver = function()
{
   com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "loading");
};
notEnoughCreditsToolTip._alpha = 0;
notEnoughCreditsToolTip._xscale = notEnoughCreditsToolTip._yscale = 0;
takeClick._visible = false;
collectPopup._visible = false;
price = isNaN(price) ? 0 : price;
btnClose._visible = false;
if(popModel.__get__avatar().checkItem(id, "Store") || popModel.__get__avatar().checkItem(id, "Rental"))
{
   purchaseThisClip._visible = false;
   purchasedClip._visible = true;
   btnCollect._visible = false;
   btnBuy._visible = false;
   btnCancel._visible = false;
   btnClose._visible = true;
   if(popModel.__get__avatar().checkItemType(id) == "rental")
   {
      if(gLSO.data.mem_status != "active-renew" && gLSO.data.mem_status != "active-norenew")
      {
         btnBuy._visible = true;
         btnCancel._visible = true;
         purchasedClip._visible = false;
      }
      btnCollect._visible = false;
   }
   else if(popModel.__get__avatar().checkItemType(id) == "purchased")
   {
      btnBuy._visible = false;
      btnCollect._visible = false;
      collectedClip._visible = false;
      price = 0;
   }
}
else
{
   btnClose._visible = false;
   if(price <= 0)
   {
      btnBuy._visible = true;
      purchasedClip._visible = false;
      btnCollect._visible = false;
      btnCancel._visible = true;
      purchaseThisClip._visible = true;
   }
   else if(gLSO.data.mem_status == "active-renew" || gLSO.data.mem_status == "active-norenew")
   {
      purchaseThisClip._visible = false;
      btnBuy._visible = false;
      purchasedClip._visible = false;
      btnCollect._visible = true;
      btnCancel._visible = true;
   }
   else
   {
      purchaseThisClip._visible = true;
      btnBuy._visible = true;
      purchasedClip._visible = false;
      btnCollect._visible = false;
      btnCancel._visible = true;
   }
}
creditsTxt.htmlText = "You currently have <FONT color=\"#FFFFFF\">" + popModel.__get__avatar().loadCredits() + "</FONT> credits";
priceTxt.htmlText = "Cost: <FONT color=\"#FFFFFF\">" + price + " credits</FONT>";
if(gLSO.data.mem_status == "active-renew" || gLSO.data.mem_status == "active-norenew")
{
   priceTxt.htmlText = "Use with Membership!";
   creditsTxt.htmlText = "";
}
bg.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "arrow");
bg.useHandCursor = false;
receiver.onLoad = function()
{
   if(this.status == "true")
   {
      _loc8_ = parseInt(this.credits);
      popModel.__get__avatar().saveCredits(_loc8_);
      popModel.__get__avatar().getItem(id, "Store", true);
      _parent.memStatus.creditsTxt.htmlText = "You have <FONT color=\"#FFFD36\">" + popModel.__get__avatar().loadCredits() + "</FONT> credits";
      _parent.invOverlay.fadeIn();
      _parent.creditsStatus.creditsTxt.htmlText = "credits: <FONT color=\"#FFFD36\">" + popModel.__get__avatar().loadCredits() + "</FONT>";
      if(itemType == PopStore.CARD_CAT)
      {
         receiver.onLoad = function(success)
         {
            var _loc4_ = _root.camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-renew" || _root.camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-norenew";
            var _loc3_ = this.desc ? this.desc : "Item" + id;
            com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("", "StoreEvent", _loc4_ ? "ItemAccessedMember" : "ItemPurchased", _loc3_);
            com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("", "ObjectCollected", _loc3_);
         };
      }
      else
      {
         receiver.onLoad = function(success)
         {
            var _loc4_ = _root.camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-renew" || _root.camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-norenew";
            var _loc3_ = this.desc ? this.desc : "Item" + id;
            com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("", "StoreEvent", _loc4_ ? "CostumeAccessedMember" : "CostumePurchased", _loc3_);
            com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("", "ObjectCollected", _loc3_);
         };
      }
      _loc5_ = _root.camera.scene.char.avatar.loadInventory("Rental");
      _loc5_ = _loc5_.split(",");
      for(_loc4_ = 0; _loc4_ < gLSO.data.StoreItemsDetails.length; _loc4_++)
      {
         trace(id + " : " + gLSO.data.StoreItemsDetails[_loc4_].item_id);
         if(id == gLSO.data.StoreItemsDetails[_loc4_].item_id)
         {
            gLSO.data.StoreItemsDetails[_loc4_].rental = false;
            utils.ArrayUtils.removeElement(id, _loc5_);
            gLSO.data.inventory.Rental = _loc5_.join(",");
            gLSO.data.flush();
            break;
         }
      }
      sender.item_id = id;
      sender.sendAndLoad(_root.getPrefix() + "/get_item_desc.php", receiver, "POST");
   }
   else
   {
   }
   takeClick._visible = false;
   btnCancel.onRelease();
};
btnShowTour.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "click");
btnShowTour.onRelease = Delegate.create(this, showTour);
btnCollect.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "click");
btnCollect.onRelease = function() /*: 6 */
{
   if(itemType == PopStore.CARD_CAT)
   {
      receiver.onLoad = function(success)
      {
         var _loc4_ = _root.camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-renew" || _root.camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-norenew";
         var _loc3_ = this.desc ? this.desc : "Item" + id;
         com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("", "StoreEvent", _loc4_ ? "ItemAccessedMember" : "ItemPurchased", _loc3_);
         com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("", "ObjectRented", _loc3_);
      };
   }
   else
   {
      receiver.onLoad = function(success)
      {
         var _loc4_ = _root.camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-renew" || _root.camera.scene.char.avatar.FunBrain_so.data.mem_status == "active-norenew";
         var _loc3_ = this.desc ? this.desc : "Item" + id;
         com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("", "StoreEvent", _loc4_ ? "CostumeAccessedMember" : "CostumePurchased", _loc3_);
         com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("", "ObjectRented", _loc3_);
      };
   }
   sender.item_id = id;
   sender.sendAndLoad(_root.getPrefix() + "/get_item_desc.php", receiver, "POST");
   com.poptropica.models.PopModelConst.gameplayMC.avatar.rentItem(id);
   _parent.invOverlay.fadeIn();
   btnCancel.onRelease();
};
btnBuy.onRollOver = com.poptropica.util.EventDelegate.create(popController, popController.setPointerDisplay, "click");
btnBuy.onRelease = Delegate.create(this, buyButtonPressed);
