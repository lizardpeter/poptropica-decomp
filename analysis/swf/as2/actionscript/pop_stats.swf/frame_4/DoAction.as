function startup()
{
   closeBtn._visible = true;
   com.poptropica.models.PopModelConst.gameplayMC.pointer.gotoAndStop("arrow");
   setNavBtns(false,true,true);
   var _loc2_ = 0;
   while(_loc2_ < creditChanges.length)
   {
      if(!searchArray(creditChanges[_loc2_].id,newsIDs))
      {
         newsArray.push({news:creditChanges[_loc2_].txt,sort_date:creditChanges[_loc2_].sort_date});
         newsIDs.push(creditChanges[_loc2_].id);
         if(!creditChanges[_loc2_].marked)
         {
            listOfNews.push(creditChanges[_loc2_].id);
         }
      }
      else
      {
         trace("Duplicate news item found, ignoring : " + creditChanges[_loc2_].txt);
      }
      _loc2_ = _loc2_ + 1;
   }
   var _loc8_;
   var _loc9_;
   if(listOfNews.length > 0 && com.poptropica.models.PopModelConst.avatar.isRegistred())
   {
      _loc8_ = new LoadVars();
      _loc9_ = new LoadVars();
      _loc9_.onLoad = function()
      {
         var _loc3_;
         var _loc2_;
         if(this.answer == "ok")
         {
            _loc3_ = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.credit_change;
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               _loc3_[_loc2_].marked = true;
               _loc2_ = _loc2_ + 1;
            }
         }
      };
      _loc8_.login = com.poptropica.models.PopModelConst.avatar.loadLogin();
      _loc8_.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
      _loc8_.dbid = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.dbid;
      _loc8_.transid = listOfNews.join("|");
      _loc8_.sendAndLoad(com.poptropica.models.PopModelConst.prefix + "/mark_credits_read.php",_loc9_,"POST");
   }
   newsArray.sortOn("sort_date",Array.DESCENDING);
   _loc2_ = 0;
   while(_loc2_ < newsArray.length)
   {
      newsText += newsArray[_loc2_].news + "<br><br>";
      _loc2_ = _loc2_ + 1;
   }
   newsBox.addText(newsText);
   fldStoreBtn.text = storeClip.getButtonText();
   visitStoreBtn.onRollOver = function()
   {
      handPointer();
   };
   visitStoreBtn.onRelease = storeClip.getAction;
   var _loc3_ = com.poptropica.models.PopModelConst.avatar.loadRecent();
   _loc2_ = 0;
   var _loc4_;
   while(_loc2_ < _loc3_.length)
   {
      if(_loc3_[_loc2_])
      {
         _loc4_ = recentHolder.attachMovie("RecentItem","recentItem" + _loc2_,_loc2_,{_y:_loc2_ * 17});
         _loc4_.dateTxt.text = _loc3_[_loc2_].date;
         _loc4_.actionTxt.text = _loc3_[_loc2_].action;
      }
      _loc2_ = _loc2_ + 1;
   }
   if(com.poptropica.models.PopModelConst.avatar.isRegistred())
   {
      changePassBtn.onRelease = function()
      {
         com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("","StoreEvent","ChangePasswordClicked");
         attachMovie("ChangePassword","changePassword",11,{_y:0});
      };
      changePassBtn.onRollOver = handPointer;
   }
   else
   {
      changePassBtn._visible = false;
   }
   if(com.poptropica.models.PopModelConst.avatar.checkItem(130,"Counter") && !com.poptropica.models.PopModelConst.avatar.isRegistred())
   {
      showSaveGameMessage = true;
   }
   memStatus.buyCreditsBtn.onRollOver = handPointer;
   memStatus.buyCreditsBtn.onRelease = buyCredits;
   memStatus.buyMemBtn.onRollOver = handPointer;
   memStatus.buyMemBtn.onRelease = buyMembership;
   username = com.poptropica.models.PopModelConst.avatar.loadName(true).split(" ").join("\n");
   charName.text = username;
   userInfo = com.poptropica.models.PopModelConst.gameplayMC.getUserInfo();
   rankingBar.ranking._width = 131 * (userInfo.ranking / 100);
   updateMedallionButtons();
   if(com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.islandCompletions == undefined)
   {
      com.poptropica.models.PopModelConst.avatar.updateIslandCompletions(Delegate.create(this,updateMedallionsFromLSO));
   }
   else
   {
      updateMedallionsFromLSO();
   }
}
function updateMedallionsFromLSO()
{
   var _loc3_ = com.poptropica.models.PopModelConst.avatar.getIslandNames();
   var _loc4_;
   var _loc1_;
   for(var _loc2_ in com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.islandCompletions)
   {
      _loc1_ = com.poptropica.models.PopModelConst.avatar.getIslandMedallionID(_loc2_);
      updateMedallion(_loc1_,true,_loc2_);
      if(!com.poptropica.models.PopModelConst.avatar.isRegistred())
      {
         showSaveGameMessage = true;
      }
   }
   updateSaveGameMessage();
}
function updateMedallionButtons()
{
   var _loc4_ = com.poptropica.models.PopModelConst.avatar.getIslandNames();
   var _loc6_ = com.poptropica.models.PopModelConst.avatar.getIslandDescriptiveNames();
   var _loc3_;
   var _loc5_;
   var _loc2_ = 0;
   while(_loc2_ < _loc4_.length)
   {
      _loc3_ = _loc4_[_loc2_];
      _loc5_ = com.poptropica.models.PopModelConst.avatar.getIslandMedallionID(_loc3_);
      updateMedallionButton(this["item" + _loc5_],_loc3_,_loc6_[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
}
function updateMedallionButton(clip, island, islandName)
{
   clip.onRollOver = function()
   {
      handPointer();
      showIslandName(clip,islandName,island);
   };
   clip.onRollOut = function()
   {
      hideIslandName();
   };
}
function updateMedallion(id, obtained, islandName)
{
   var _loc3_ = this["item" + id];
   trace("perf : updateMedallion : " + arguments + " medallionClip : " + _loc3_ + " this : " + this);
   if(obtained)
   {
      _loc3_.filters = [];
   }
}
function updateSaveGameMessage()
{
   var _loc1_;
   var _loc2_;
   if(showSaveGameMessage)
   {
      saveGameMessage._visible = true;
      memStatus._visible = false;
   }
   else
   {
      saveGameMessage._visible = false;
      _loc1_ = com.poptropica.models.PopModelConst.avatar.loadCredits();
      memStatus._visible = true;
      if(com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.mem_status == "active-renew" || com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.mem_status == "active-norenew")
      {
         memStatus.gotoAndStop(2);
         memStatus.creditsTxt.textColor = 13224393;
         memStatus.creditsTxt.htmlText = (!isNaN(_loc1_) ? _loc1_ : 0) + " credits";
      }
      else
      {
         _loc2_ = "#FFFD36";
         memStatus.gotoAndStop(1);
         memStatus.creditsTxt.htmlText = "<FONT color=\"" + _loc2_ + "\">" + (!isNaN(_loc1_) ? _loc1_ : 0) + "</FONT> credits";
      }
   }
}
function showIslandName(item, islandName, island)
{
   var _loc1_ = attachMovie("Hint","hint",10,{_x:item._x,_y:item._y + 20});
   var _loc3_ = islandName;
   var _loc2_ = false;
   var _loc4_;
   if(com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.islandCompletions[island] > 0)
   {
      _loc4_ = "completion";
      if(com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.islandCompletions[island] > 1)
      {
         _loc4_ = "completions";
      }
      _loc3_ += "\n<FONT color=\"#ffe23d\">" + com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.islandCompletions[island] + " " + _loc4_ + "</FONT>";
      _loc2_ = true;
   }
   _loc1_.hintText.htmlText = _loc3_;
   if(_loc2_)
   {
      _loc1_.right_part._height = _loc1_.left_part._height = _loc1_.bubble._height = _loc1_.hintText.textHeight + 10;
   }
   _loc1_.bubble._width = _loc1_.hintText.textWidth + 17;
   _loc1_.left_part._x = _loc1_.bubble._x - _loc1_.bubble._width / 2 - 3.5;
   _loc1_.right_part._x = _loc1_.bubble._x + _loc1_.bubble._width / 2 + 3.5;
}
function hideIslandCompletions()
{
   completionTotal.removeMovieClip();
}
function hideIslandName()
{
   hint.removeMovieClip();
}
function searchArray(element, targetArray)
{
   var _loc1_ = 0;
   while(_loc1_ < targetArray.length)
   {
      if(targetArray[_loc1_] == element)
      {
         return true;
      }
      _loc1_ = _loc1_ + 1;
   }
   return false;
}
var newsText = "";
var creditChanges = com.poptropica.models.PopModelConst.avatar.loadCreditChange();
var listOfNews = new Array();
var newsIDs = new Array();
var username;
var userInfo;
var showSaveGameMessage = false;
var ITEM_TYPE_MEDALLION = 1000;
startup();
