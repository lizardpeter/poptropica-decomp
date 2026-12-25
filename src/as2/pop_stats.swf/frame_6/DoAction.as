function startup()
{
   gKeyListener.onKeyDown = function()
   {
      if(Key.getCode() == 13)
      {
         okButtonPressed();
      }
   };
   Key.addListener(gKeyListener);
   OK_BUTTON.onRelease = Delegate.create(this, okButtonPressed);
   if(com.poptropica.models.PopModelConst._gameplayMC.submitPromoCode)
   {
      checkCode(com.poptropica.models.PopModelConst._gameplayMC.submitPromoCode);
      com.poptropica.models.PopModelConst._gameplayMC.submitPromoCode = undefined;
      gCodeInputLocation = "Welcome Back";
   }
}
function okButtonPressed()
{
   trace("press ok button");
   trace("status: gAwardingItem: " + gAwardingItem + ", dialogBox: " + gDialogBox);
   if(!gAwardingItem && gDialogBox == null)
   {
      checkCode(TEXT_INPUT.text);
   }
}
function checkCode(code)
{
   trace("promo :: check code : " + code);
   gPollName = null;
   if(com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.login == "" || !com.poptropica.models.PopModelConst.__get__avatar().isRegistred())
   {
      showSaveGameDialog();
      return;
   }
   if(utils.Utils.isNull(code))
   {
      showDialog("Please enter a promo code.");
      return;
   }
   else if(gCodeToCheck == code)
   {
      showDialog(gCachedError);
      return;
   }
   awardingItemsBegin();
   gCodeToCheck = code;
   var _loc2_ = new LoadVars();
   var _loc3_ = new LoadVars();
   _loc3_.onLoad = Delegate.create(this, handleCodeResponse, _loc3_);
   _loc2_.login = com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.login;
   _loc2_.pass_hash = com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.password;
   _loc2_.dbid = com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.dbid;
   _loc2_.promo_code = gCodeToCheck;
   _loc2_.sendAndLoad(com.poptropica.models.PopModelConst._gameplayMC.getPrefix() + "/use-promo-code.php", _loc3_, "POST");
}
function showSaveGameDialog()
{
   PopStore.INST.doPause();
   gDialogBox = this.attachMovie("MessageClip", "PopupClip", this.getNextHighestDepth());
   gDialogBox.messageFld.text = "Only users with saved games can redeeem promo codes for prizes.\nWould you like to save your game now?";
   gDialogBox.yesFld.text = "Save Game";
   gDialogBox.noFld.text = "No Thanks";
   gDialogBox.btnYes.onRelease = function()
   {
      com.poptropica.controllers.PopController.getInstance().returnToGameAndSave();
   };
   gDialogBox.btnNo.onRelease = function()
   {
      PopStore.INST.unpause();
      gDialogBox.removeMovieClip();
      gDialogBox = null;
   };
}
function handleCodeResponse(result, receiver)
{
   awardingItemsComplete();
   switch(receiver.answer)
   {
      case "ok":
         TEXT_INPUT.text = "";
         if(receiver.credits && Number(receiver.credits) > 0)
         {
            gPendingCreditMessage = "You got " + receiver.credits + " credits!";
            _loc9_ = Number(com.poptropica.models.PopModelConst.__get__avatar().loadCredits()) + Number(receiver.credits);
            creditsStatus.creditsTxt.htmlText = "credits: <FONT color=\"#FFFD36\">" + _loc9_ + "</FONT>";
            com.poptropica.models.PopModelConst.__get__avatar().saveCredits(_loc9_);
         }
         if(receiver.json)
         {
            _loc10_ = new asLib.JSON();
            _loc5_ = _loc10_.parse(receiver.json);
            _loc3_ = new Array();
            _loc2_ = undefined;
            _loc1_ = undefined;
            _loc11_ = false;
            _loc4_ = new Array();
            for(var _loc8_ in _loc5_)
            {
               _loc2_ = _loc5_[_loc8_];
               for(var _loc6_ in _loc2_)
               {
                  _loc1_ = new Object();
                  trace("promo :: adding item : " + _loc2_[_loc6_] + " id : " + _loc6_ + " island : " + _loc8_);
                  _loc1_.item = _loc6_;
                  _loc1_.name = _loc2_[_loc6_];
                  _loc1_.island = _loc8_;
                  _loc4_.push(_loc6_);
                  _loc3_.push(_loc1_);
               }
            }
         }
         if(_loc3_.length > 0)
         {
            getItems(_loc3_);
         }
         else if(gPendingCreditMessage != "")
         {
            showDialog(gPendingCreditMessage);
            gPendingCreditMessage = "";
         }
         gCachedError = "You've already used this code.";
         break;
      case "code-invalid":
      case "no-such-promo-code":
         receiver.error = "That code is invalid. Please try again.";
      default:
         com.poptropica.models.PopModelConst._gameplayMC.trackCampaign("PromoCode", "Error", receiver.answer, gCodeInputLocation);
         gCachedError = receiver.error;
         showDialog(receiver.error);
   }
}
function gotoToysPage()
{
   trace("promo :: goto toys page!");
   com.poptropica.models.PopModelConst._gameplayMC.trackCampaign("PromoCode", "ClickedToysURL", "", gCodeInputLocation);
   var _loc1_ = com.poptropica.models.PopModelConst.__get__prefix() + "/toys/poptropica-toys.html";
   getURL(_loc1_, "_blank");
}
function awardingItemsComplete()
{
   gAwardingItem = false;
   PopStore.INST.unpause();
   com.poptropica.controllers.PopController.getInstance().setPointerDisplay("arrow");
}
function awardingItemsBegin()
{
   gAwardingItem = true;
   PopStore.INST.doPause();
   com.poptropica.controllers.PopController.getInstance().setPointerDisplay("loading");
}
function getItems(items)
{
   if(items.length < 1)
   {
      awardingItemsComplete();
      return;
   }
   var _loc7_ = false;
   var _loc3_ = undefined;
   var _loc4_ = undefined;
   var _loc5_ = undefined;
   var _loc8_ = items.slice();
   if(items.length > 1)
   {
      _loc7_ = true;
   }
   for(var _loc1_ = 0; _loc1_ < items.length; _loc1_++)
   {
      _loc4_ = items[_loc1_].item;
      _loc3_ = items[_loc1_].island;
      _loc5_ = items[_loc1_].name;
      if(utils.Utils.isNull(_loc3_))
      {
         _loc3_ = "Store";
      }
      if(!com.poptropica.models.PopModelConst.__get__avatar().checkItem(_loc4_, _loc3_))
      {
         com.poptropica.models.PopModelConst.__get__avatar().getItem(_loc4_, _loc3_, true);
         com.poptropica.models.PopModelConst._gameplayMC.trackCampaign("PromoCode", "ObjectCollected", _loc5_, gCodeInputLocation);
      }
      else
      {
         items.splice(_loc1_, 1);
         _loc1_--;
      }
   }
   if(items.length > 0)
   {
      awardingItemsBegin();
      showSpinningCard(items);
   }
   else
   {
      _loc6_ = "";
      if(_loc7_)
      {
         _loc6_ = "You already have these items. Visit the inventory to use them!";
      }
      else
      {
         _loc6_ = "You already have the " + _loc8_[0].name + ". Visit the inventory to use it!";
      }
      showDialog(_loc6_);
      awardingItemsComplete();
   }
}
function showDialog(message) /*: 7 6 */
{
   if(gDialogBox != null)
   {
      gDialogBox.removeMovieClip();
   }
   PopStore.INST.doPause();
   gDialogBox = this.attachMovie(DIALOG_BOX_ASSET, "dialog", this.getNextHighestDepth(), {_x: 20, _y: 15});
   var _loc4_ = gDialogBox.okButton._y;
   var _loc2_ = gDialogBox.background._height;
   gDialogBox.gotoToysPage = Delegate.create(this, gotoToysPage);
   gDialogBox.gotoPoll = Delegate.create(this, gotoPoll);
   gDialogBox.okButton.onRelease = Delegate.create(this, dialogOkButtonPressed);
   gDialogBox.label.autoSize = true;
   gDialogBox.label.htmlText = message;
   gDialogBox.background._height = gDialogBox.label.textHeight + 50;
   gDialogBox.label._y += (_loc2_ - gDialogBox.background._height) * 0.5;
   gDialogBox.okButton._y = gDialogBox.background._y + gDialogBox.background._height * 0.5;
}
function dialogOkButtonPressed()
{
   if(gPendingCreditMessage != "")
   {
      showDialog(gPendingCreditMessage);
      gPendingCreditMessage = "";
   }
   else
   {
      gDialogBox.removeMovieClip();
      gDialogBox = null;
      PopStore.INST.unpause();
   }
}
function showSpinningCard(items) /*: 7 3 */
{
   var _loc2_ = {xPos: 185, yPos: 96.5, items: items, afterAnimation: Delegate.create(this, removeSpinningCard, items)};
   com.poptropica.controllers.PopController.getInstance().showFrameworkPopup("framework/popups/getcardStore.swf", _loc2_);
}
function removeSpinningCard(items)
{
   var _loc3_ = "";
   com.poptropica.controllers.PopController.getInstance().removeFrameworkPopup();
   if(items.length > 1)
   {
      for(_loc1_ = 0; _loc1_ < items.length; _loc1_++)
      {
         if(_loc1_ == items.length - 1)
         {
            _loc3_ += "' and '" + items[_loc1_].name + "' have been added to your inventory.";
         }
         else if(_loc1_ == 0)
         {
            _loc3_ = "'" + items[_loc1_].name;
         }
         else
         {
            _loc3_ += "', '" + items[_loc1_].name;
         }
      }
   }
   else if(items.length > 0)
   {
      _loc3_ = "'" + items[0].name + "' has been added to your inventory.";
   }
   awardingItemsComplete();
   showDialog(_loc3_);
}
function showBusyPopup() /*: 4 */
{
   var clip = this.attachMovie("PromoCodePopup", "GameBusy", this.getNextHighestDepth(), {_x: 20, _y: 15});
   clip.label.text = "You need to finish what you're doing in the game before you can open your inventory!";
   clip.okButton.onRelease = function()
   {
      clip.removeMovieClip();
   };
}
var TEXT_INPUT = promoCodeEntry.promoCodeEntryTxt;
var OK_BUTTON = promoCodeEntry.okButton;
var DIALOG_BOX_ASSET = "PromoCodePopup";
var gDialogBox = null;
var gSpinningCardContainer;
var gAwardingItem = false;
var gCodeToCheck;
var gKeyListener = new Object();
var gPendingCreditMessage = "";
var gCodeInputLocation = "Store";
var gCachedError = "You've already used this code.";
startup();
closeBtn._visible = true;
trace("[storePage.as] showSaveGameMessage:" + showSaveGameMessage);
trace("[storePage.as] PopModelConst.avatar.FunBrain_so.data.mem_status: " + com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.mem_status);
if(showSaveGameMessage)
{
   saveGameMessage._visible = true;
   memStatus._visible = false;
   creditsStatus._visible = false;
}
else
{
   saveGameMessage._visible = false;
   memStatus._visible = true;
   creditsStatus._visible = true;
   var cr = com.poptropica.models.PopModelConst.__get__avatar().loadCredits();
   creditsStatus.creditsTxt.htmlText = "credits: <FONT color=\"#FFFD36\">" + (isNaN(cr) ? 0 : cr) + "</FONT>";
   if(com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.mem_status == "active-renew" || com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.mem_status == "active-norenew")
   {
      creditsStatus._visible = false;
      memStatus.gotoAndStop(2);
   }
   else
   {
      memStatus.gotoAndStop(1);
   }
   memStatus.purchaseMembership.onRollOver = arrowPointer;
   memStatus.purchaseMembership.onRelease = buyMembership;
   creditsStatus.purchaseCredits.onRollOver = arrowPointer;
   creditsStatus.purchaseCredits.onRelease = buyCredits;
   memStatus.aboutMemBtn.onRollOver = handPointer;
   memStatus.aboutMemBtn.onPress = function()
   {
      var _loc2_ = this._parent.createEmptyMovieClip("send_mc", 1);
      _loc2_.getURL(com.poptropica.models.PopModelConst.__get__prefix() + "/store/about-membership.html", "_blank", "POST");
   };
   creditsStatus.aboutCreditsBtn.onRollOver = com.poptropica.models.PopModelConst.__get__gameplayMC().useArrow;
   creditsStatus.aboutCreditsBtn.onPress = function()
   {
      var _loc2_ = this._parent.createEmptyMovieClip("send_mc", 1);
      _loc2_.getURL(com.poptropica.models.PopModelConst.__get__prefix() + "/store/about-credits.html", "_blank", "POST");
   };
   btnInventory.onRollOver = com.poptropica.models.PopModelConst.__get__gameplayMC().useArrow;
   btnInventory.onRelease = function()
   {
      if(com.poptropica.models.PopModelConst.__get__gameplayMC().popupClip)
      {
         showBusyPopup();
      }
      else
      {
         com.poptropica.models.PopModelConst.__get__gameplayMC().jumpToPurchasedItems = true;
         com.poptropica.models.PopModelConst.__get__gameplayMC().popup("inventory.swf", true);
      }
   };
}
myStore.checkMouse();
