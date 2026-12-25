function init()
{
   card.bitmapCard = Delegate.create(this, bitmapCard);
   if(card.outfit && card._parent._parent._parent.deckDropDown)
   {
      card.count = 0;
      card.recolorBitmapChar = Delegate.create(this, recolorBitmapChar);
      card.bitmapChar = Delegate.create(this, bitmapChar);
      card.onEnterFrame = Delegate.create(this, enterFrameEvent);
   }
}
function bitmapCard()
{
   var _loc1_ = new flash.geom.Matrix();
   var _loc2_ = new flash.display.BitmapData(280, 400, false, 16777215);
   _loc1_.translate(140, 200);
   _loc2_.draw(card.backVector, _loc1_);
   card.back.attachBitmap(_loc2_, card.back.getNextHighestDepth());
   card.back._x -= 140;
   card.back._y -= 200;
   card.backVector._visible = false;
}
function recolorBitmapChar()
{
   var bitmapVisible = card.outfitBitmap._visible;
   var outfitVisible = card.outfit._visible;
   card.outfitBitmap._visible = false;
   card.outfit._visible = true;
   card.onEnterFrame = function()
   {
      if(card.outfit.model.loadingFinished && card.outfit.model.avatar.partsLoading <= 0)
      {
         if(bitmapWait < 1)
         {
            bitmapChar();
            card.outfit._visible = outfitVisible;
            card.outfitBitmap._visible = bitmapVisible;
            bitmapWait = 10;
            delete card.onEnterFrame;
         }
         else
         {
            bitmapWait--;
         }
      }
   };
}
function bitmapChar()
{
   var _loc1_ = new flash.geom.Matrix();
   var _loc2_ = new flash.display.BitmapData(280, 400, true, 16777215);
   _loc1_.translate(140, 200);
   _loc2_.draw(card.outfit, _loc1_);
   card.outfitBitmap.removeMovieClip();
   card.createEmptyMovieClip("outfitBitmap", 5000);
   card.outfitBitmap._x = card.outfit._x;
   card.outfitBitmap._y = card.outfit._y;
   card.outfitBitmap.attachBitmap(_loc2_, 5001);
   card.outfitBitmap._x -= 140;
   card.outfitBitmap._y -= 200;
   card.outfit._visible = false;
   false;
   false;
}
function enterFrameEvent()
{
   if(card.outfit.model.loadingFinished && card.outfit.model.avatar.partsLoading <= 0)
   {
      card.count++;
      if(card.count > 1)
      {
         bitmapChar();
         delete card.onEnterFrame;
      }
   }
}
function trackCardInInventory(campaignName, cardName) /*: 6 5 4 */
{
   var _loc3_ = "CardImpression";
   if(this._name == "container" && !checkForTrackingEvent(_loc3_, campaignName, cardName))
   {
      _root.camera.scene.inventoryCardTrackingHistory.push(new Array(_loc3_, campaignName, cardName));
      _root.trackCampaign(campaignName, _loc3_, "Card", cardName);
   }
}
function checkForTrackingEvent(eventName, campaignName, cardName) /*: 6 4 5 3 */
{
   for(var _loc2_ = 0; _loc2_ < _root.camera.scene.inventoryCardTrackingHistory.length; _loc2_++)
   {
      if(_root.camera.scene.inventoryCardTrackingHistory[_loc2_][0] == eventName && _root.camera.scene.inventoryCardTrackingHistory[_loc2_][1] == campaignName && _root.camera.scene.inventoryCardTrackingHistory[_loc2_][2] == cardName)
      {
         return true;
      }
   }
   return false;
}
function getClickURL(campaignName, cardName, clickURL)
{
   var _loc5_ = SharedObject.getLocal("ActiveCampaigns", "/");
   var _loc1_ = _loc5_.data[campaignName];
   var _loc2_ = "NoCampaignData";
   if(_loc1_ != undefined)
   {
      if(_loc1_.clickUrls[cardName] != undefined)
      {
         clickURL = _loc1_.clickUrls[cardName];
         _loc2_ = cardName;
      }
      else if(_loc1_.clickUrls.Card != undefined)
      {
         clickURL = _loc1_.clickUrls.Card;
         _loc2_ = "Card";
      }
      else if(_loc1_.clickUrls.Default != undefined)
      {
         clickURL = _loc1_.clickUrls.Default;
         _loc2_ = "Default";
      }
      else
      {
         _loc2_ = "NotFound";
      }
   }
   var _loc4_ = "AdManager.clickURL: using " + _loc2_ + " url: " + clickURL;
   trace(_loc4_);
   flash.external.ExternalInterface.call("dbug", _loc4_);
   return clickURL;
}
init();
var bitmapWait = 10;
