class com.poptropica.views.AdAutoCardView extends com.poptropica.mvc.AbstractView
{
   var _updateOnce = true;
   function AdAutoCardView(m, c, target) /*: 6 5 3 4 */
   {
      super(m, c);
      com.poptropica.util.Debug.trace("AdAutoCardView::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._target = target;
   }
   function update(o, pInfoObj)
   {
      switch(pInfoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.AUTOCARD_AD_RETRIEVED:
            if(this._updateOnce)
            {
               this._updateOnce = false;
               _loc2_ = <com.poptropica.models.vo.AdvertisementVO>(pInfoObj._data);
               com.poptropica.util.Debug.trace("AdMainStreetView info.campaign_name=" + _loc2_.__get__campaign_name() + " type : " + pInfoObj._type + " gameplay : " + com.poptropica.models.PopModelConst.__get__gameplayMC(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
               if(!utils.Utils.isNull(_loc2_.__get__campaign_name()))
               {
                  com.poptropica.util.Debug.trace("AdAutoCardView::update() " + com.poptropica.models.PopModelConst.__get__gameplayMC() + " type : " + pInfoObj._type, com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  com.poptropica.util.Debug.trace("AdAutoCardView info.click_through_URL=" + _loc2_.__get__click_through_URL(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  com.poptropica.util.Debug.trace("AdAutoCardView info.impression_URL=" + _loc2_.__get__impression_URL(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  com.poptropica.util.Debug.trace("AdAutoCardView info.campaign_file1=" + _loc2_.__get__campaign_file1(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  com.poptropica.util.Debug.trace("AdAutoCardView info.campaign_file2=" + _loc2_.__get__campaign_file2(), com.poptropica.util.Debug.VERBOSE_MESSAGE);
                  _loc5_ = this.parseAdDataSequence(_loc2_.__get__campaign_file1());
                  _loc4_ = this.parseAdDataSequence(_loc2_.__get__campaign_name());
                  this.getItemData(_loc5_, _loc4_);
               }
               this._ad_data = _loc2_;
            }
            break;
      }
   }
   function getAutoCard(cardNum, campaignName, islands)
   {
      trace("autocard :: giving item : " + cardNum + " campaignName : " + campaignName + " : " + islands + " popupClip : " + com.poptropica.models.PopModelConst.__get__gameplayMC().popupClip);
      if(!com.poptropica.models.PopModelConst.__get__gameplayMC().popupClip)
      {
         com.poptropica.models.PopModelConst.__get__gameplayMC().pickedItem = cardNum;
         if(Number(cardNum) > 2999)
         {
            com.poptropica.models.PopModelConst.__get__gameplayMC().avatar.getItem(cardNum, "Store");
         }
         else
         {
            com.poptropica.models.PopModelConst.__get__gameplayMC().avatar.getItemForIslands(cardNum, islands);
         }
         com.poptropica.models.PopModelConst.__get__gameplayMC().popup("getcard.swf");
         com.poptropica.controllers.PopController.getInstance().track(campaignName, "AdImpression", "AutoCard");
         com.poptropica.controllers.PopController.getInstance().track(campaignName, "ObjectCollected", "AutoCard", String(cardNum), true);
      }
   }
   function parseAdDataSequence(data, containsExtraVariable)
   {
      var _loc7_ = data.split("var").length - 1;
      var _loc6_ = new Array();
      if(_loc7_ == 0)
      {
         return [data];
      }
      for(var _loc2_ = 1; _loc2_ <= _loc7_; _loc2_++)
      {
         _loc4_ = "var" + _loc2_ + "=";
         _loc1_ = data.indexOf("&var" + String(Number(_loc2_ + 1)) + "=");
         if(_loc1_ == -1 && containsExtraVariable)
         {
            _loc1_ = _loc1_ == -1 ? data.lastIndexOf("&") : _loc1_;
         }
         else
         {
            _loc1_ = _loc1_ == -1 ? data.length : _loc1_;
         }
         _loc5_ = data.substring(data.indexOf(_loc4_) + _loc4_.length, _loc1_);
         _loc6_.push(_loc5_);
      }
      return _loc6_;
   }
   function getItemData(items, campaigns) /*: 4 3 2 */
   {
      if(com.poptropica.models.PopModelConst.__get__gameplayMC().avatar.isRegistred())
      {
         com.poptropica.models.PopModelConst.__get__gameplayMC().avatar.updateIslandData("Store", Delegate.create(this, this.getItems, items, campaigns));
      }
      else
      {
         this.getItems(items, campaigns);
      }
   }
   function getItems(items, campaigns)
   {
      trace("autocard :: get items : " + items + " campaigns : " + campaigns);
      var _loc9_ = false;
      var _loc8_ = 3500;
      var _loc6_ = 1000;
      var _loc5_ = undefined;
      for(var _loc3_ = 0; _loc3_ < items.length; _loc3_++)
      {
         if(!utils.Utils.isNull(items[_loc3_]) && !utils.Utils.isNull(campaigns[_loc3_]))
         {
            _loc5_ = String(items[_loc3_]).indexOf("m");
            if(_loc5_ > -1 && com.poptropica.models.PopModelConst.__get__gameplayMC().isActiveMember() || _loc5_ == -1)
            {
               if(_loc5_ > -1)
               {
                  items[_loc3_] = String(items[_loc3_]).substring(0, 4);
               }
               if(!com.poptropica.models.PopModelConst.__get__gameplayMC().avatar.checkItem(items[_loc3_]))
               {
                  _global.setTimeout(this.getAutoCard, _loc6_, items[_loc3_], campaigns[_loc3_]);
                  _loc6_ += _loc8_;
               }
            }
         }
      }
   }
}
