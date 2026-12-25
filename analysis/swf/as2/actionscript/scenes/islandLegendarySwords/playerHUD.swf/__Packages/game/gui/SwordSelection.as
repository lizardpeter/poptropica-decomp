class game.gui.SwordSelection extends MovieClip
{
   var scroll;
   static var __instance;
   static var selectedID;
   static var swords = [];
   static var swordsShown = [];
   static var ownedSwords = [];
   static var storeSwords = [];
   static var selectedSword = {};
   var scrollY = 14;
   function SwordSelection()
   {
      super();
      this.scroll = this._parent.scroll;
      this.scroll._visible = false;
      __instance = this;
      this._parent.allSwordsTXT._visible = false;
      selectedID = 0;
      trace("SwordSelection :: sword selection initialized!");
      TestReceiveSwords();
      _root.camera.scene.char.avatar.updateIslandData(["Store","Rental"],mx.utils.Delegate.create(this,this.loadStoreItemDetails));
      this.InitButtons();
   }
   function loadStoreItemDetails()
   {
      this.SortAndDisplay();
      if(checkItem(3245))
      {
         trace("SwordSelection :: SWORD FOUND SHOWING HUD");
         game.gui.PlayerHUD.ShowHUD();
         game.entities.EntityManager.player.EquipSword();
      }
   }
   function CheckSelection()
   {
      trace("SwordSelection ::  ****************** CHECK SELECTION ***************");
      if(_root.camera.scene.char.avatar.FunBrain_so.data.LSSword)
      {
         trace("SwordSelection :: Shared Object Found: " + _root.camera.scene.char.avatar.FunBrain_so.data.LSSword);
         SelectSwordByName(_root.camera.scene.char.avatar.FunBrain_so.data.LSSword);
      }
      else
      {
         trace("SwordSelection :: No Shared Object Found Selecting Default Sword");
         SelectSwordByName("pSwish01");
         _root.camera.scene.char.avatar.FunBrain_so.data.LSSword = "pSwish01";
      }
      trace("SwordSelection ::  ** end check selection");
   }
   function SortAndDisplay()
   {
      trace("SwordSelection ::  *************** SORT AND DISPLAY ****************" + SortSwords);
      if(checkItem(3245))
      {
         _root.trc("----pSwish01 OWNED---");
      }
      SortSwords();
      this._parent.gotoAndStop("mySwords");
      DisplaySwords(ownedSwords);
   }
   function InitButtons()
   {
      this._parent.BTN_mySwords.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
      };
      this._parent.BTN_mySwords.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
      this._parent.BTN_mySwords.onRelease = function()
      {
         this._parent.gotoAndStop("mySwords");
         this._parent.powerTXT._visible = true;
         DisplaySwords(ownedSwords);
      };
      this._parent.BTN_storeSwords.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
      };
      this._parent.BTN_storeSwords.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
      this._parent.BTN_storeSwords.onRelease = function()
      {
         this._parent.gotoAndStop("store");
         this._parent.swordNameTXT.text = "Get New Swords in the Store!";
         this._parent.descriptionTXT.text = "Mouse over them for info!";
         this._parent.stars._visible = false;
         this._parent.powerTXT._visible = false;
         DisplaySwords(storeSwords);
      };
   }
   static function TestReceiveSwords()
   {
      swords.push({sword:"pSwish01",name:"Rusty Relic",description:"A well used sword.",rating:2,itemNum:3245,lsOnly:true});
      swords.push({sword:"pSwish02",name:"The Bolt",description:"Feel the power!",rating:4,itemNum:3246,lsOnly:true});
      swords.push({sword:"pKnight1",name:"Templar Knight Sword",description:"A knight\'s sword!",rating:3,itemNum:3003});
      swords.push({sword:"pZorro",name:"Masked Hero Sword",description:"Zzz!",rating:3,itemNum:3017});
      swords.push({sword:"pSamurai",name:"Ninja Sword",description:"Silent but deadly.",rating:3,itemNum:3018});
      if(_root.char.avatar.gender == 1)
      {
         swords.push({sword:"pPirateSword",name:"Pirate Sword Swashbuckler",description:"Yarr, take that!!",rating:3,itemNum:3032});
      }
      else
      {
         swords.push({sword:"pPirateSword",name:"Pirate Sword Swashbuckler",description:"Yarr, take that!!",rating:3,itemNum:3031});
      }
      swords.push({sword:"pRobot4",name:"Laser Sword",description:"Cuts like butter!",rating:3,itemNum:3044});
      if(_root.char.avatar.gender == 1)
      {
         swords.push({sword:"pEarthKnight",name:"Earth Knight Sword",description:"Defend the trees!",rating:3,itemNum:3104});
         swords.push({sword:"pDarkKnight_boy",name:"Dark Knight Sword",description:"An evil alternative.",rating:3,itemNum:3106});
      }
      else
      {
         swords.push({sword:"pGirlKnight",name:"Earth Knight Sword",description:"Defend the trees!",rating:3,itemNum:3105});
         swords.push({sword:"pDarkKnight_girl",name:"Dark Knight Sword",description:"An evil alternative.",rating:3,itemNum:3107});
      }
      if(_root.char.avatar.gender == 1)
      {
         swords.push({sword:"pSkullPirate1",name:"Skullduggery Sword",description:"Avaste ye matey!",rating:3,itemNum:3111,memberOnly:true});
      }
      else
      {
         swords.push({sword:"pSkullPirate1",name:"Skullduggery Sword",description:"Avaste ye matey!",rating:3,itemNum:3112,memberOnly:true});
      }
   }
   static function checkItem(item, location)
   {
      return _root.char.avatar.checkItem(item,"Store") || _root.char.avatar.checkItem(item,"Rental");
   }
   static function SortSwords()
   {
      ownedSwords = [];
      storeSwords = [];
      trace("SwordSelection :: SortSwords");
      var _loc2_ = 0;
      while(_loc2_ < swords.length)
      {
         if(swords[_loc2_].sword == "pSwish01" && checkItem(3245))
         {
            ownedSwords.push(swords[_loc2_]);
         }
         else if(swords[_loc2_].sword == "pSwish01")
         {
         }
         if(swords[_loc2_].sword == "pSwish02" && checkItem(3246))
         {
            ownedSwords.push(swords[_loc2_]);
         }
         else if(swords[_loc2_].sword == "pSwish02")
         {
         }
         trace("SwordSelection :: checking sword : " + swords[_loc2_].itemNum + " : " + checkItem(swords[_loc2_].itemNum));
         if(checkItem(swords[_loc2_].itemNum) && swords[_loc2_].lsOnly != true)
         {
            ownedSwords.push(swords[_loc2_]);
            _root.trc("Owned Sword: " + swords[_loc2_].sword);
         }
         else if(swords[_loc2_].lsOnly != true && swords[_loc2_].memberOnly != true)
         {
            storeSwords.push(swords[_loc2_]);
            _root.trc("Store Sword: " + swords[_loc2_].sword);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   static function DisplaySwords($swords)
   {
      __instance._parent.allSwordsTXT._visible = false;
      swordsShown = [];
      __instance.scroll._visible = false;
      __instance.scrollY = 14;
      __instance._y = __instance.scrollY;
      for(var _loc6_ in __instance)
      {
         __instance[_loc6_].removeMovieClip();
      }
      if($swords.length > 6)
      {
         __instance.scroll._visible = true;
         __instance.InitScroll();
      }
      var _loc1_ = 0;
      var _loc2_;
      while(_loc1_ < $swords.length)
      {
         _loc2_ = __instance.attachMovie("swordRow",String("sword" + _loc1_),__instance.getNextHighestDepth(),{_x:0,_y:_loc1_ * 42}).Init($swords[_loc1_]);
         _loc2_.id = _loc1_;
         if($swords == ownedSwords)
         {
            _loc2_.owned = true;
         }
         swordsShown.push(_loc2_);
         trace("SwordSelection :: Displaying: " + $swords[_loc1_].sword);
         _loc1_ = _loc1_ + 1;
      }
      if($swords == ownedSwords)
      {
         __instance.CheckSelection();
      }
      else if($swords == storeSwords && storeSwords.length <= 0)
      {
         __instance._parent.allSwordsTXT._visible = true;
      }
   }
   function InitScroll()
   {
      this.scroll.up.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
      };
      this.scroll.down.onRollOver = function()
      {
         _root.pointer.gotoAndStop("click");
      };
      this.scroll.up.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
      this.scroll.down.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
      this.scroll.up.onRelease = function()
      {
         __instance.ScrollUp();
      };
      this.scroll.down.onRelease = function()
      {
         __instance.ScrollDown();
      };
   }
   function ScrollUp()
   {
      if(this.scrollY < 14)
      {
         this.scrollY += 42;
         com.greensock.TweenLite.to(this,0.4,{_y:this.scrollY});
      }
      else
      {
         this._y += 4;
         com.greensock.TweenLite.to(this,0.2,{_y:this.scrollY});
      }
   }
   function ScrollDown()
   {
      if(this.scrollY > 14 - (swords.length - 6) * 42)
      {
         this.scrollY -= 42;
         com.greensock.TweenLite.to(this,0.4,{_y:this.scrollY});
      }
      else
      {
         this._y -= 4;
         com.greensock.TweenLite.to(this,0.2,{_y:this.scrollY});
      }
   }
   static function SelectSword($id)
   {
      _root.trc("SELECT SWORD:" + $id);
      var _loc2_ = 0;
      while(_loc2_ < swordsShown.length)
      {
         swordsShown[_loc2_].UnSelect();
         _loc2_ = _loc2_ + 1;
      }
      swordsShown[$id].Select();
      if(selectedID != $id)
      {
         _root.trc("DIFFERENT SWORD EQUIP:" + _root.camera.scene.swordType);
         _root.camera.scene.swordType = ownedSwords[$id].sword;
         _root.camera.scene.swordRating = ownedSwords[$id].rating;
         game.entities.Player.SwapSword();
      }
      selectedID = $id;
   }
   static function SelectSwordByName($sword)
   {
      _root.trc("*** selecting sword by name: " + $sword);
      var _loc2_ = 0;
      while(_loc2_ < swordsShown.length)
      {
         if(swordsShown[_loc2_].swordFrame == $sword)
         {
            _root.trc("*** found sword at: " + _loc2_);
            SelectSword(_loc2_);
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
