function init()
{
   stop();
   rentalActions._visible = false;
   BtnSortAlph._visible = false;
   BtnSortNum._visible = false;
   BtnSortType._visible = false;
   sortBy._visible = false;
   memIcon._visible = false;
   removeSpecialAbilitiesLabel._visible = false;
   removeSpecialAbilitiesButton._visible = false;
   BtnSortType.swapDepths(60000);
   checkMembership();
   getDropDownList();
}
function checkMembership()
{
   var _loc3_;
   var _loc4_;
   if(_root.camera.scene.char.avatar.isRegistred())
   {
      _loc3_ = new LoadVars();
      _loc4_ = new LoadVars();
      _loc4_.onLoad = function(success)
      {
         if(success)
         {
            if(this.status != "nologin" && this.status != "badpass" && this.status != "dberror")
            {
               gLSO.data.mem_status = this.memstatus;
               gLSO.data.mem_date = this.memdate;
               gLSO.data.mem_timestamp = new Date().getTime();
            }
         }
         startup();
      };
      _loc3_.login = _root.camera.scene.char.avatar.loadLogin();
      _loc3_.pass_hash = gLSO.data.password;
      _loc3_.dbid = gLSO.data.dbid;
      _loc3_.sendAndLoad(_root.getPrefix() + "/get_mem_status.php",_loc4_,"POST");
   }
   else
   {
      startup();
   }
}
function getDropDownList()
{
   var _loc10_ = new LoadVars();
   var _loc13_ = new LoadVars();
   _loc13_.onLoad = function(success)
   {
      var _loc10_;
      var _loc6_;
      var _loc3_;
      var _loc8_;
      var _loc7_;
      var _loc2_;
      if(success)
      {
         if(this.answer == "ok")
         {
            _loc10_ = new asLib.JSON();
            _loc6_ = _loc10_.parse(this.json);
            for(var _loc5_ in _loc6_)
            {
               if(_loc5_ == "Tribal" || _loc5_ == "Poptropolis" || _loc5_ == "Poptropolis_as3")
               {
                  delete _loc6_[_loc5_];
                  break;
               }
            }
            dropDownMenuData = [];
            for(var _loc9_ in _loc6_)
            {
               if(_loc6_[_loc9_].indexOf("&var") != -1)
               {
                  _loc3_ = _loc6_[_loc9_].split("&");
                  _loc8_ = _loc3_[0].substr(5);
                  _loc7_ = true;
                  for(var _loc4_ in _loc3_)
                  {
                     if(_loc3_[_loc4_].substr(5) != _loc8_)
                     {
                        _loc7_ = false;
                        break;
                     }
                  }
                  if(_loc7_)
                  {
                     for(_loc4_ in _loc3_)
                     {
                        dropDownMenuData.push([_loc9_,_loc3_[_loc4_].substr(5),0]);
                     }
                  }
                  else
                  {
                     for(_loc4_ in _loc3_)
                     {
                        dropDownMenuData.push([_loc9_,_loc3_[_loc4_].substr(5),Number(_loc4_) + 1]);
                     }
                  }
               }
               else
               {
                  dropDownMenuData.push([_loc9_,_loc6_[_loc9_],0]);
               }
            }
            _loc5_ = dropDownMenuData.length - 1;
            while(_loc5_ != -1)
            {
               _loc2_ = dropDownMenuData.length - 1;
               while(_loc2_ != -1)
               {
                  if(dropDownMenuData[_loc5_][1] == dropDownMenuData[_loc2_][1] && _loc5_ != _loc2_)
                  {
                     dropDownMenuData[_loc5_][0] = String(dropDownMenuData[_loc5_][0]) + String(dropDownMenuData[_loc2_][0]);
                     dropDownMenuData.splice(_loc2_,1);
                     break;
                  }
                  _loc2_ = _loc2_ - 1;
               }
               _loc5_ = _loc5_ - 1;
            }
            deckDropDown.setupButtons();
         }
      }
   };
   var _loc12_;
   if(this._url.substr(0,4) == "file")
   {
      _loc12_ = testURL;
   }
   else
   {
      _loc12_ = _root.getPrefix();
   }
   if(gLSO.data.gender == "1")
   {
      _loc10_.gender = "M";
   }
   else
   {
      _loc10_.gender = "F";
   }
   _loc10_.country = _level0.country;
   _loc10_.age = gLSO.data.age;
   _loc10_.sendAndLoad(_loc12_ + "/get_inventory_menu.php",_loc13_,"POST");
}
function startup()
{
   if(gLSO.data.islandCompletions == undefined)
   {
      _root.camera.scene.char.avatar.updateIslandCompletions();
   }
   switch(gLSO.data.mem_status)
   {
      case "active-renew":
         memDescFrame = 1;
         memIcon.gotoAndStop(2);
         break;
      case "active-norenew":
         memDescFrame = 1;
         memIcon.gotoAndStop(2);
         break;
      case "expired":
      case "notmember":
      default:
         rentalActions.onEnterFrame = function()
         {
            if(100 - activeCard._xscale < 0.5 && activeCard.rental)
            {
               if(!rentalActions._visible)
               {
                  rentalActions._visible = true;
                  rentalActions.swapDepths(10000);
               }
            }
            else
            {
               rentalActions._visible = false;
            }
         };
         rentalActions.btnRemove.onRollOver = _root.useArrow;
         rentalActions.btnPurchase.onRollOver = _root.useArrow;
         rentalActions.btnRenew.onRollOver = _root.useArrow;
         rentalActions.btnRemove.onRelease = function()
         {
            _root.camera.scene.char.avatar.deleteItemFromIslands(activeCard.item_id,new Array("Store","Rental"));
            var _loc2_ = 0;
            while(_loc2_ < gLSO.data.StoreItemsDetails.length)
            {
               if(gLSO.data.StoreItemsDetails[_loc2_].item_id == activeCard.item_id)
               {
                  gLSO.data.StoreItemsDetails.splice(_loc2_,1);
                  gLSO.data.flush();
                  showItems("Store");
                  return undefined;
               }
               _loc2_ = _loc2_ + 1;
            }
         };
         rentalActions.btnPurchase.onRelease = function()
         {
            _root.openStoreMemRenewAgain = true;
            _root.popup("stats.swf",true);
         };
         rentalActions.btnRenew.onRelease = function()
         {
            _root.loadStoreCardNum = activeCard.item_id;
            _root.loadStore = true;
            _root.loadStoreCard = true;
            _root.popup("stats.swf",true);
         };
         memDescFrame = 3;
         memIcon.gotoAndStop(1);
   }
   memIcon.onRollOver = function()
   {
      _root.useArrow();
      showMemDesc(memDescFrame);
   };
   if(memDescFrame == 3)
   {
      memIcon._visible = true;
      memIcon.onRelease = Delegate.create(this,gotoMembershipTour);
   }
   _root.useArrow();
   if(islandName == "Haunted" || islandName == "Party" || islandName == "LegendarySwords" || islandName == undefined || _root.jumpToPurchasedItems || islandName.indexOf("TribalCommon") != -1)
   {
      _root.jumpToPurchasedItems = false;
      islandName = "Store";
   }
   if(_root.island == "FactMonster")
   {
      deckDropDown._visible = false;
   }
   deckDropDown.swapDepths(50000);
   showItems(islandName);
}
function gotoMembershipTour()
{
   var _loc2_ = this._parent.createEmptyMovieClip("send_mc",1);
   _loc2_.login = com.poptropica.models.PopModelConst.avatar.loadLogin();
   _loc2_.pass_hash = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.password;
   _loc2_.logged_in = !com.poptropica.models.PopModelConst.avatar.isRegistred() ? 0 : 1;
   _loc2_.getURL(com.poptropica.models.PopModelConst.prefix + "/store/buy-membership.html","_blank","POST");
}
function specialAbilitiesActive()
{
   return _root.camera.scene.char.avatar.activeAbilities.length > 1 || _root.camera.scene.char.avatar.activeAbilities.length > 0 && _root.camera.scene.char.avatar.activeAbilities[0].length > 0;
}
function updateDropdownText()
{
   function niceName(s)
   {
      var _loc1_ = s.split(" ");
      if("Island" == _loc1_[_loc1_.length - 1])
      {
         _loc1_.pop();
      }
      return _loc1_.join(" ");
   }
   var _loc3_;
   if(gSelectedIsland != undefined)
   {
      _loc3_ = niceName(_root.ClusterName);
      if(deckDropDown.box["name" + gSelectedIsland + gSelectedPos])
      {
         _loc3_ = deckDropDown.box["name" + gSelectedIsland + gSelectedPos].text;
      }
      deckDropDown.selectedIsland.text = _loc3_;
   }
}
function showItems(island, autocardPos)
{
   if(autocardPos == undefined)
   {
      autocardPos = 0;
   }
   gSelectedIsland = island;
   gSelectedPos = autocardPos;
   var _loc5_ = !isNaN(Number(island.substr(0,8)));
   _root.trackCampaign("","InventoryOpened",island);
   if(island == "Games")
   {
      displayItems(island);
   }
   else if(island == "Store")
   {
      if(specialAbilitiesActive())
      {
         removeSpecialAbilitiesButton.onRelease = Delegate.create(this,removeSpecialAbilitiesDialog);
         removeSpecialAbilitiesLabel._visible = true;
         removeSpecialAbilitiesButton._visible = true;
      }
      _root.camera.scene.char.avatar.updateIslandData(["Store","Rental"],Delegate.create(this,loadStoreItemDetails));
   }
   else
   {
      delete removeSpecialAbilitiesButton.onRelease;
      removeSpecialAbilitiesLabel._visible = false;
      removeSpecialAbilitiesButton._visible = false;
      if(!_loc5_)
      {
         _root.camera.scene.char.avatar.updateIslandData(island,Delegate.create(this,displayItems,island));
      }
   }
}
function getCampaignList(campaignIDS, autocardPos)
{
   var _loc2_ = Math.floor(campaignIDS.length / 8);
   campaignCount = _loc2_;
   campaignList = [];
   campaignID = campaignIDS;
   var _loc1_ = 0;
   while(_loc1_ != _loc2_)
   {
      getSingleCampaign(campaignIDS.substr(_loc1_ * 8,8),autocardPos);
      _loc1_ = _loc1_ + 1;
   }
}
function getSingleCampaign(aID, autocardPos)
{
   var _loc3_ = new LoadVars();
   var _loc5_ = new LoadVars();
   _loc5_.onLoad = function(success)
   {
      var _loc2_;
      if(success)
      {
         if(this.answer == "ok")
         {
            _loc2_ = new asLib.JSON();
            fnGotCampaigns(_loc2_.parse(this.json),autocardPos);
         }
      }
   };
   var _loc4_;
   if(this._url.substr(0,4) == "file")
   {
      _loc4_ = testURL;
   }
   else
   {
      _loc4_ = _root.getPrefix();
   }
   _loc3_.campaign_id = aID;
   _loc3_.sendAndLoad(_loc4_ + "/get_campaign_items.php",_loc5_,"POST");
}
function fnGotCampaigns(aList, autocardPos)
{
   var _loc2_;
   if(autocardPos != 0)
   {
      _loc2_ = aList[autocardPos - 1];
      aList = [_loc2_];
   }
   campaignCount--;
   campaignList = campaignList.concat(aList);
   var _loc3_;
   var _loc5_;
   var _loc4_;
   var _loc1_;
   if(campaignCount == 0)
   {
      _loc3_ = [];
      if(gLSO.data.inventory != undefined)
      {
         for(var _loc9_ in campaignList)
         {
            _loc2_ = campaignList[_loc9_];
            _loc5_ = false;
            for(var _loc8_ in gLSO.data.inventory)
            {
               _loc4_ = gLSO.data.inventory[_loc8_];
               for(var _loc7_ in _loc4_)
               {
                  if(_loc4_[_loc7_] == _loc2_)
                  {
                     _loc5_ = true;
                     _loc1_ = false;
                     for(var _loc6_ in _loc3_)
                     {
                        if(_loc3_[_loc6_] == _loc2_)
                        {
                           _loc1_ = true;
                           break;
                        }
                     }
                     if(!_loc1_)
                     {
                        _loc3_.push(_loc2_);
                     }
                     break;
                  }
               }
               if(_loc5_)
               {
                  break;
               }
            }
         }
      }
      trace("inventory campaign list filtered: " + _loc3_);
      displayItems(campaignID,_loc3_);
   }
}
function displayItems(island, aList)
{
   var _loc17_ = new Array();
   var _loc20_ = !isNaN(Number(island.substr(0,8)));
   var _loc21_ = false;
   if(gLSO.data.StorePage == "Nan" || gLSO.data.StorePage == undefined)
   {
      gLSO.data.StorePage = 0;
   }
   if(gLSO.data.mem_status != "expired" && gLSO.data.mem_status != "notmember" && _root.camera.scene.char.avatar.isRegistred())
   {
      memIcon._visible = false;
   }
   var _loc26_;
   var _loc28_;
   if(island == "Games")
   {
      _loc17_ = [7,8,9,17,37,501,502,503,505,506];
   }
   else if(aList != undefined)
   {
      _loc17_ = aList;
   }
   else if(island == "Store")
   {
      memIcon._visible = true;
      _loc26_ = _root.camera.scene.char.avatar.loadInventory("Store");
      _loc28_ = _root.camera.scene.char.avatar.loadInventory("Rental");
   }
   else
   {
      _loc17_ = _root.camera.scene.char.avatar.loadInventory(island);
      _loc21_ = true;
   }
   Inventory = _loc17_.slice();
   var _loc19_ = _loc17_.length;
   var _loc14_;
   var _loc8_;
   var _loc3_;
   var _loc9_;
   if(!_loc20_)
   {
      _loc14_ = Inventory.length;
      _loc8_ = [2489,2490];
      _loc3_ = _loc14_;
      while(_loc3_ != -1)
      {
         _loc9_ = Inventory[_loc3_];
         for(var _loc13_ in _loc8_)
         {
            if(_loc8_[_loc13_] == _loc9_)
            {
               Inventory.splice(_loc3_,1);
               break;
            }
         }
         _loc3_ = _loc3_ - 1;
      }
      _loc19_ = Inventory.length;
   }
   _loc14_ = Inventory.length;
   _loc3_ = _loc14_;
   while(_loc3_ != -1)
   {
      _loc9_ = Inventory[_loc3_];
      if(_loc9_ >= 6000 && _loc9_ < 7000)
      {
         Inventory.splice(_loc3_,1);
      }
      _loc3_ = _loc3_ - 1;
   }
   _loc19_ = Inventory.length;
   var _loc7_;
   if(_loc21_)
   {
      _loc7_ = gLSO.data.currentcampaigns;
      if(_loc7_ != undefined)
      {
         _loc14_ = Inventory.length;
         _loc3_ = _loc14_;
         while(_loc3_ != -1)
         {
            _loc9_ = Inventory[_loc3_];
            for(_loc13_ in _loc7_)
            {
               if(_loc7_[_loc13_] == _loc9_)
               {
                  Inventory.splice(_loc3_,1);
                  break;
               }
            }
            _loc3_ = _loc3_ - 1;
         }
      }
      _loc19_ = Inventory.length;
   }
   trace("inventory list in lso: " + _loc17_);
   trace("inventory list to display: " + Inventory);
   if(deckDropDown.box["name" + island + gSelectedPos].text != undefined)
   {
      deckDropDown.selectedIsland.text = deckDropDown.box["name" + island + gSelectedPos].text;
   }
   for(var _loc18_ in this)
   {
      if(this[_loc18_] != deckDropDown && this[_loc18_] != rentalActions && this[_loc18_] != BtnSortType)
      {
         removeMovieClip(_loc18_);
      }
   }
   BtnSortAlph._visible = false;
   BtnSortNum._visible = false;
   BtnSortType._visible = false;
   sortBy._visible = false;
   var _loc4_;
   var _loc31_;
   var _loc5_;
   var _loc10_;
   var _loc0_;
   var _loc22_;
   var _loc11_;
   var _loc6_;
   var _loc24_;
   var _loc25_;
   var _loc23_;
   if(_loc19_ > 0)
   {
      if(island == "Store")
      {
         if(!gLSO.data.StoreSortBy)
         {
            gLSO.data.StoreSortBy = "date";
         }
         _loc4_ = gLSO.data.StoreItemsDetails.concat();
         if(_loc4_.length > 0)
         {
            BtnSortAlph._visible = true;
            BtnSortNum._visible = true;
            BtnSortType._visible = true;
            sortBy._visible = true;
            if(gLSO.data.StoreSortBy == "alph")
            {
               BtnSortNum.onRelease = function()
               {
                  gLSO.data.StoreSortBy = "date";
                  gLSO.data.StorePage = 0;
                  showItems("Store");
               };
               BtnSortNum.gotoAndStop(1);
               BtnSortType.gotoAndStop(1);
               BtnSortAlph.gotoAndStop(2);
               _loc4_.sortOn("item_name");
            }
            else if(gLSO.data.StoreSortBy == "date")
            {
               BtnSortAlph.onRelease = function()
               {
                  gLSO.data.StoreSortBy = "alph";
                  gLSO.data.StorePage = 0;
                  showItems("Store");
               };
               BtnSortAlph.gotoAndStop(1);
               BtnSortType.gotoAndStop(1);
               BtnSortNum.gotoAndStop(2);
               _loc4_.sortOn("added_date");
            }
            else if(gLSO.data.StoreSortBy == "type_store" || gLSO.data.StoreSortBy == "type_rental")
            {
               BtnSortAlph.onRelease = function()
               {
                  gLSO.data.StoreSortBy = "alph";
                  gLSO.data.StorePage = 0;
                  showItems("Store");
               };
               BtnSortNum.onRelease = function()
               {
                  gLSO.data.StoreSortBy = "date";
                  gLSO.data.StorePage = 0;
                  showItems("Store");
               };
               if(gLSO.data.StoreSortBy == "type_rental")
               {
                  _loc4_.sortOn("item_name",Array.DESCENDING);
                  _loc4_.sortOn("rental",Array.DESCENDING);
               }
               else
               {
                  _loc4_.sortOn("rental");
               }
               BtnSortAlph.gotoAndStop(1);
               BtnSortNum.gotoAndStop(1);
               BtnSortType.gotoAndStop(2);
            }
            Inventory = new Array();
            Rental = new Array();
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               _loc5_ = _loc4_[_loc3_].item_id;
               if(_loc5_ < 6000 || _loc5_ >= 7000)
               {
                  Inventory.push(_loc5_);
               }
               if(gLSO.data.mem_status == "expired" || gLSO.data.mem_status == "notmember")
               {
                  _loc10_ = getItemPriceByID(_loc4_[_loc3_].item_id);
                  if(_loc10_ == 0)
                  {
                     Rental.push(false);
                     if(_loc4_[_loc3_].rental == true)
                     {
                        _root.camera.scene.char.avatar.getItem(_loc4_[_loc3_].item_id,"Store",true);
                     }
                  }
                  else
                  {
                     Rental.push(_loc4_[_loc3_].rental);
                  }
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         if(Inventory.length > 10)
         {
            storeGroup = gLSO.data.StorePage;
            _loc22_ = numGroups = Math.ceil(Inventory.length / 10);
            currentPage = Math.floor(storeGroup / numPerPage);
            numPages = Math.ceil(_loc22_ / numPerPage);
            if(currentPage + 1 == numPages)
            {
               _loc11_ = _loc22_ - currentPage * numPerPage;
            }
            else
            {
               _loc11_ = numPerPage;
            }
            _loc3_ = 0;
            while(_loc3_ < _loc11_)
            {
               _loc6_ = this.attachMovie("GroupButton","groupButton" + _loc3_,20 + _loc3_,{_x:stageWidth / 2 - _loc11_ * 26 / 2 + 13 + 26 * _loc3_,_y:460});
               _loc6_.txt.text = currentPage * numPerPage + _loc3_ + 1;
               _loc6_.id = currentPage * numPerPage + _loc3_;
               _loc6_.onPress = function()
               {
                  selectedGroupBtn.gotoAndStop(1);
                  selectedGroupBtn = this;
                  selectedGroupBtn.gotoAndStop(2);
                  gLSO.data.StorePage = this.id;
                  storeGroup = this.id;
                  showItems("Store");
               };
               _loc3_ = _loc3_ + 1;
            }
            _loc24_ = this.attachMovie("PageText","pageText",this.getNextHighestDepth(),{_x:stageWidth / 2 - _loc11_ * 26 / 2 - 40,_y:462});
            if(numPages > currentPage + 1)
            {
               var _this = this;
               _loc25_ = this.attachMovie("MoreButton","moreButton",this.getNextHighestDepth(),{_x:stageWidth / 2 - _loc11_ * 26 / 2 + 13 + 26 * _loc11_,_y:460});
               _loc25_.onPress = function()
               {
                  nextGroup = (_this.currentPage + 1) * _this.numPerPage;
                  gLSO.data.StorePage = nextGroup;
                  storeGroup = nextGroup;
                  showItems("Store");
               };
            }
            if(currentPage > 0)
            {
               var _this = this;
               _loc23_ = this.attachMovie("LessButton","lessButton",this.getNextHighestDepth(),{_x:_loc24_._x + 28,_y:460});
               _loc23_.onPress = function()
               {
                  lastGroup = (_this.currentPage - 1) * _this.numPerPage;
                  gLSO.data.StorePage = lastGroup;
                  storeGroup = lastGroup;
                  showItems("Store");
               };
            }
            if(!gLSO.data.StorePage)
            {
               gLSO.data.StorePage = 0;
            }
            storeGroup = gLSO.data.StorePage;
            selectedGroupBtn = this["groupButton" + storeGroup];
            selectedGroupBtn.gotoAndStop(2);
            Inventory = Inventory.splice(storeGroup * 10,10);
         }
      }
      else
      {
         selectedGroupBtn = null;
      }
      numCards = Inventory.length;
      if(!numCards)
      {
         numCards = 0;
      }
   }
   else
   {
      if(island == "Store")
      {
         this.attachMovie("_nostore","item1",1,{_x:68.5,_y:208});
      }
      else if(_loc20_)
      {
         this.attachMovie("_noaditems","item1",1,{_x:49,_y:208});
      }
      else
      {
         this.attachMovie("_noitems","item1",1,{_x:68.5,_y:208});
      }
      numCards = 0;
   }
   cardNum = 0;
   border = 70;
   spacing = 140;
   stack = (stageHeight - 2 * border) / numCards;
   if(stack > 50)
   {
      stack = 50;
   }
   slow = 4;
   leftMove = true;
   rightMove = true;
   activeCardId = 0;
   profileOver = false;
   flipping = false;
   flipStep = -35;
   card._visible = false;
   bg.onRollOver = function()
   {
      if(gSelectedIsland == "Store" && specialAbilitiesActive())
      {
         removeSpecialAbilitiesButton.onRelease = Delegate.create(_root.popupClip,removeSpecialAbilitiesDialog);
         removeSpecialAbilitiesLabel._visible = true;
         removeSpecialAbilitiesButton._visible = true;
      }
      activeCardId = 0;
      j = 1;
      while(j <= numCards)
      {
         curCard = this._parent["card" + j];
         if(curCard.container.card.outfitBitmap)
         {
            curCard.container.card.outfitBitmap._visible = true;
            curCard.container.card.outfit._visible = false;
         }
         curCard.onEnterFrame = moveCards;
         curCard.hit.onPress = cardPress;
         j++;
      }
   };
   bg.useHandCursor = false;
   var _loc15_ = gLSO.data.StorePage * 10;
   _loc3_ = 1;
   var _loc12_;
   while(_loc3_ <= numCards)
   {
      curCard = this.attachMovie("Item","card" + _loc3_,_loc3_);
      curCard.id = _loc3_;
      curCard.scaleStart = curCard._xscale = curCard._yscale = 25;
      curCard.xStart = border;
      curCard.yStart = stageHeight / 2 + stack * (numCards - 1) / 2 - (_loc3_ - 1) * stack;
      curCard._x = stageWidth - border;
      curCard._y = stageHeight - curCard.yStart;
      curCard.xPos = curCard._x + _loc3_ * spacing;
      curCard.active = false;
      curCard.replace = false;
      curCard.onEnterFrame = moveCards;
      curCard.hit.onPress = cardPress;
      if(Rental[_loc3_ - 1 + _loc15_])
      {
         curCard.rental = true;
         curCard.onRelease = function()
         {
         };
         delete curCard.hit.onPress;
         curCard.onPress = Delegate.create(curCard.hit,cardPress);
         curCard.useHandCursor = false;
         _loc12_ = new flash.geom.Transform(curCard);
         _loc12_.colorTransform = new flash.geom.ColorTransform(0.5,0.5,0.5,1,0,0,0,0);
      }
      else
      {
         _loc12_ = new flash.geom.Transform(curCard);
         _loc12_.colorTransform = new flash.geom.ColorTransform();
      }
      _loc3_ = _loc3_ + 1;
   }
   activeCardTrackerClip = this.createEmptyMovieClip("activeCardTrackerClipInstance",this.getNextHighestDepth());
   activeCardTrackerClip.onEnterFrame = checkActiveCard;
}
function checkActiveCard()
{
   var _loc5_ = 0;
   var _loc4_;
   var _loc3_;
   i = 1;
   while(i <= Inventory.length)
   {
      _loc3_ = this._parent["card" + i];
      if(_loc4_ == undefined || _loc3_._xscale > _loc5_)
      {
         _loc5_ = _loc3_._xscale;
         _loc4_ = _loc3_;
      }
      i++;
   }
   if(currentActiveCard == _loc4_)
   {
      if(currentActiveCardTime >= CURRENT_ACTIVE_CARD_TIME_TRACKED || checkForTrackingEvent("CardSeen",currentActiveCard.container.card.gCampaignName,currentActiveCard.container.card.gItemDescription) || currentActiveCard.container.card.gCampaignName == undefined || currentActiveCard.container.card.gItemDescription == undefined)
      {
         return undefined;
      }
      currentActiveCardTime++;
      if(currentActiveCardTime == CURRENT_ACTIVE_CARD_TIME_TRACKED)
      {
         _root.camera.scene.inventoryCardTrackingHistory.push(new Array("CardSeen",currentActiveCard.container.card.gCampaignName,currentActiveCard.container.card.gItemDescription));
         _root.trackCampaign(currentActiveCard.container.card.gCampaignName,"CardSeen","Card",currentActiveCard.container.card.gItemDescription);
      }
   }
   else
   {
      currentActiveCard = _loc4_;
      currentActiveCardTime = 0;
   }
}
function checkForTrackingEvent(eventName, campaignName, cardName)
{
   var _loc2_ = 0;
   while(_loc2_ < _root.camera.scene.inventoryCardTrackingHistory.length)
   {
      if(_root.camera.scene.inventoryCardTrackingHistory[_loc2_][0] == eventName && _root.camera.scene.inventoryCardTrackingHistory[_loc2_][1] == campaignName && _root.camera.scene.inventoryCardTrackingHistory[_loc2_][2] == cardName)
      {
         return true;
      }
      _loc2_ = _loc2_ + 1;
   }
   return false;
}
function resetCards()
{
   var _loc3_;
   var _loc2_;
   i = 1;
   while(i <= numCards)
   {
      _loc3_ = this["card" + i];
      _loc2_ = new flash.geom.Transform(_loc3_);
      _loc2_.colorTransform = new flash.geom.ColorTransform();
      i++;
   }
}
function cardPress()
{
   if(gSelectedIsland == "Store")
   {
      delete removeSpecialAbilitiesButton.onRelease;
      removeSpecialAbilitiesLabel._visible = false;
      removeSpecialAbilitiesButton._visible = false;
   }
   var _loc3_;
   if(activeCardId == this._parent.id)
   {
      if(this._parent.container.card.outfit)
      {
         this._parent.container.card.outfitBitmap._visible = true;
         this._parent.container.card.outfit._visible = false;
      }
      delete this.onPress;
   }
   else if(this._parent._x > stageWidth / 2 - 150 && this._parent._x < stageWidth / 2 + 150)
   {
      if(this._parent.container.card.outfit)
      {
         this._parent.container.card.outfitBitmap._visible = false;
         this._parent.container.card.outfit._visible = true;
      }
      activeCardId = this._parent.id;
      activeCard = this._parent;
      j = 1;
      while(j <= numCards)
      {
         curCard = this._parent._parent["card" + j];
         curCard.onEnterFrame = replace;
         j++;
      }
      this._parent.onEnterFrame = select;
      if(this._parent.container.card.gCampaignName != undefined && this._parent.container.card.gItemDescription != undefined)
      {
         _root.trackCampaign(this._parent.container.card.gCampaignName,"CardEnlarged","Card",this._parent.container.card.gItemDescription);
         if(this._parent.container.card.gTrackingPixel != undefined)
         {
            _loc3_ = this._parent.container.card.gTrackingPixel;
            if(_loc3_.indexOf("[RANDOM]") != -1)
            {
               _loc3_ = stringReplace(_loc3_,"[RANDOM]",String(random(1000000000)));
            }
            if(_loc3_.indexOf("[timestamp]") != -1)
            {
               _loc3_ = stringReplace(_loc3_,"[timestamp]",String(random(1000000000)));
            }
            trace("ads : Sending tracking pixel : " + _loc3_);
            getURL("javascript: loadTrackingPixel(\'" + _loc3_ + "\')","");
         }
      }
   }
}
function stringReplace(block, find, replace)
{
   return block.split(find).join(replace);
}
function moveCards()
{
   delX = _xmouse - stageWidth / 2;
   this.speed = (- delX * Math.abs(delX)) / 1000;
   if(_ymouse < 40)
   {
      this.speed = 0;
   }
   if(this.speed > 0)
   {
      leftMove = true;
      if(rightMove)
      {
         this.xPos += this.speed;
      }
   }
   if(this.xPos < this.xStart)
   {
      this._x += (this.xStart - this._x) / 4;
      this._y += (this.yStart - this._y) / 4;
      this._rotation += (- this._rotation) / 4;
      this._xscale = this._yscale += (this.scaleStart - this._xscale) / 4;
      if(this.id == numCards)
      {
         leftMove = false;
      }
   }
   else if(this.xPos > stageWidth - border)
   {
      this._x += (stageWidth - border - this._x) / 4;
      this._y += (stageHeight - this.yStart - this._y) / 4;
      this._rotation += (- this._rotation) / 4;
      this._xscale = this._yscale += (this.scaleStart - this._xscale) / 4;
      if(this.id == 1)
      {
         rightMove = false;
      }
   }
   else
   {
      this._x += (this.xPos - this._x) / 4;
      this._y += (this.yStart + (stageHeight - 2 * this.yStart) * ((this._x - border) / (stageWidth - 2 * border)) - this._y) / 4;
      this._rotation += (this.speed / 1.5 - this._rotation) / 8;
      this._xscale = this._yscale += ((200 - 100 * Math.abs(stageWidth / 2 - this._x) / (stageWidth / 2 - border)) / 4 - this._xscale) / 4;
   }
   if(this.speed < 0)
   {
      rightMove = true;
      if(leftMove)
      {
         this.xPos += this.speed;
      }
   }
   if(this._x < stageWidth / 2)
   {
      this.swapDepths(this.id);
   }
   else if(this._x > stageWidth / 2)
   {
      this.swapDepths(1000 - this.id);
   }
}
function replace()
{
   if(this._x <= stageWidth / 2)
   {
      this._x += (this.xStart - this._x) / 4;
      this._y += (this.yStart - this._y) / 4;
      this._rotation += (- this._rotation) / 4;
      this._xscale = this._yscale += (this.scaleStart - this._xscale) / 4;
   }
   else if(this._x > stageWidth / 2)
   {
      this._x += (stageWidth - border - this._x) / 4;
      this._y += (stageHeight - this.yStart - this._y) / 4;
      this._rotation += (- this._rotation) / 4;
      this._xscale = this._yscale += (this.scaleStart - this._xscale) / 4;
   }
}
function select()
{
   this._x += (stageWidth / 2 - this._x) / 4;
   this._y += (stageHeight / 2 - this._y) / 4;
   this._xscale = this._yscale += (100 - this._xscale) / 4;
   this._rotation += (- this._rotation) / 4;
}
function showMemDesc(frame)
{
   memDesc = attachMovie("Mem_desc","memDesc",10001,{_x:9,_y:42.5});
   memDesc.gotoAndStop(frame);
   yPos = 103;
   if(frame == 2)
   {
      yPos = 130;
   }
   else if(frame == 3)
   {
      yPos = 175;
   }
   onMouseMove = function()
   {
      if(_xmouse > 550 || _ymouse > yPos)
      {
         delete onMouseMove;
         hideMemDesc();
      }
   };
}
function hideMemDesc()
{
   memDesc.removeMovieClip();
}
function loadStoreItemDetails()
{
   var _loc5_ = _root.camera.scene.char.avatar.loadInventory("Store");
   var _loc3_ = _loc5_.length - 1;
   var _loc6_;
   while(_loc3_ != -1)
   {
      _loc6_ = _loc5_[_loc3_].item_id;
      if(_loc6_ >= 6000 && _loc6_ < 7000)
      {
         _loc5_.splice(_loc3_,1);
      }
      _loc3_ = _loc3_ - 1;
   }
   var rentalInventory = _root.camera.scene.char.avatar.loadInventory("Rental");
   _loc5_ = _loc5_.concat(rentalInventory);
   var _loc9_ = gLSO.data.StoreItemsDetails;
   var _loc8_;
   var _loc4_;
   var _loc10_;
   var _loc12_;
   if(_loc5_.length > 0 && (_loc9_ == undefined || _loc9_.length != _loc5_.length))
   {
      _loc8_ = [];
      if(_loc9_)
      {
         _loc4_ = 0;
         while(_loc4_ < _loc5_.length)
         {
            if(_loc3_ == _loc9_.length)
            {
               _loc8_.push(_loc5_[_loc4_]);
            }
            _loc4_ = _loc4_ + 1;
         }
      }
      else
      {
         _loc8_ = _loc5_;
      }
      _loc10_ = new LoadVars();
      _loc12_ = new LoadVars();
      _loc12_.onLoad = function(success)
      {
         var _loc5_;
         var _loc4_;
         var _loc2_;
         var _loc3_;
         if(success)
         {
            if(!this.error)
            {
               if(this.items_info)
               {
                  _loc5_ = new asLib.JSON();
                  _loc4_ = _loc5_.parse(this.items_info);
                  if(!gLSO.data.StoreItemsDetails)
                  {
                     gLSO.data.StoreItemsDetails = new Array();
                  }
                  if(_loc4_.length > 0 && _loc4_[0])
                  {
                     gLSO.data.StoreItemsDetails = gLSO.data.StoreItemsDetails.concat(_loc4_);
                     _loc2_ = 0;
                     while(_loc2_ < gLSO.data.StoreItemsDetails.length)
                     {
                        _loc3_ = gLSO.data.StoreItemsDetails[_loc2_].item_id;
                        gLSO.data.StoreItemsDetails[_loc2_].rental = false;
                        if(utils.ArrayUtils.searchArray(_loc3_,rentalInventory))
                        {
                           gLSO.data.StoreItemsDetails[_loc2_].rental = true;
                        }
                        _loc2_ = _loc2_ + 1;
                     }
                  }
                  gLSO.data.flush();
               }
            }
         }
         displayItems("Store");
      };
      if(_loc8_.length > 0)
      {
         _loc10_.login = _root.camera.scene.char.avatar.loadLogin();
         _loc10_.pass_hash = gLSO.data.password;
         _loc10_.dbid = gLSO.data.dbid;
         _loc10_.island = "Store";
         _loc10_.items = trunc(_loc8_.join("|"),"|");
         _loc10_.sendAndLoad(_root.getPrefix() + "/list_items.php",_loc12_,"POST");
      }
      else
      {
         displayItems("Store");
      }
   }
   else
   {
      displayItems("Store");
   }
}
function trunc(s, c)
{
   if(s.charAt(0) == c)
   {
      s = s.substr(1,s.length);
   }
   if(s.charAt(s.length - 1) == c)
   {
      s = s.substr(0,s.length - 1);
   }
   return s;
}
function removeSpecialAbilitiesDialog()
{
   gResetDialog = this.attachMovie("removeAbilitiesPopup","removeAbilitiesPopup",this.getNextHighestDepth());
   gResetDialog.label.htmlText = "Click \'ok\' to remove all special effects from item cards.  You can turn them on again from each card anytime.";
   gResetDialog.resetButton.onRelease = function()
   {
      removeSpecialAbilities();
      gResetDialog.removeMovieClip();
      _root.closePopup();
   };
   gResetDialog.cancelButton.onRelease = function()
   {
      gResetDialog.removeMovieClip();
   };
}
function removeSpecialAbilities()
{
   _root.camera.scene.char.avatar.removeAllSpecialAbilities();
   _root.camera.scene.char.avatar.activeAbilities = new Array();
   _root.camera.scene.char.avatar.specialAbility = new Array();
   _root.camera.scene.char.avatar.specialAbilityParams = new Array();
   _root.camera.scene.char.avatar.savePartsToSO();
}
function getItemPriceByID(item_id)
{
   var _loc3_ = com.poptropica.models.PopModelConst.avatar.FunBrain_so;
   var _loc1_ = 0;
   var _loc2_;
   while(_loc1_ < _loc3_.data.cardInfo.length)
   {
      _loc2_ = _loc3_.data.cardInfo[_loc1_];
      if(_loc2_.id == item_id)
      {
         return _loc2_.price;
      }
      _loc1_ = _loc1_ + 1;
   }
   return null;
}
var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
var colors = [16768981,16764057,16108912,14193168,9321734,3394560,3381504,39372,3355596,13743099,10053324,16776960,16763955,16724736,16751052,16724889,52428,13421772];
var islandName = _root.island;
var Inventory = new Array();
var Rental = new Array();
var gLSO = SharedObject.getLocal("Char","/");
var gResetDialog;
var gSelectedIsland;
var gSelectedPos = 0;
var numGroups;
var numPerPage = 20;
var numPages;
var currentPage = 1;
var testing;
var testURL = "http://dev.poptropica.com";
var dropDownMenuData;
var campaignCount;
var campaignList;
var campaignID;
init();
_root.camera.scene.inventoryCardTrackingHistory = new Array();
var activeCardTrackerClip;
var currentActiveCard;
var currentActiveCardTime = 0;
var CURRENT_ACTIVE_CARD_TIME_TRACKED = 62;
