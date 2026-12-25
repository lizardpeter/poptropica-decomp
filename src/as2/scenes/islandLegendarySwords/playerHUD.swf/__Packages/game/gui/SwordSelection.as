class game.gui.SwordSelection extends MovieClip
{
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
      game.gui.SwordSelection.__instance = this;
      this._parent.allSwordsTXT._visible = false;
      game.gui.SwordSelection.selectedID = 0;
      trace("SwordSelection :: sword selection initialized!");
      game.gui.SwordSelection.TestReceiveSwords();
      _root.camera.scene.char.avatar.updateIslandData(["Store", "Rental"], mx.utils.Delegate.create(this, this.loadStoreItemDetails));
      this.InitButtons();
   }
   function loadStoreItemDetails()
   {
      this.SortAndDisplay();
      if(game.gui.SwordSelection.checkItem(3245))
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
         game.gui.SwordSelection.SelectSwordByName(_root.camera.scene.char.avatar.FunBrain_so.data.LSSword);
      }
      else
      {
         trace("SwordSelection :: No Shared Object Found Selecting Default Sword");
         game.gui.SwordSelection.SelectSwordByName("pSwish01");
         _root.camera.scene.char.avatar.FunBrain_so.data.LSSword = "pSwish01";
      }
      trace("SwordSelection ::  ** end check selection");
   }
   function SortAndDisplay()
   {
      trace("SwordSelection ::  *************** SORT AND DISPLAY ****************" + game.gui.SwordSelection.SortSwords);
      if(game.gui.SwordSelection.checkItem(3245))
      {
         _root.trc("----pSwish01 OWNED---");
      }
      game.gui.SwordSelection.SortSwords();
      this._parent.gotoAndStop("mySwords");
      game.gui.SwordSelection.DisplaySwords(game.gui.SwordSelection.ownedSwords);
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
         game.gui.SwordSelection.DisplaySwords(game.gui.SwordSelection.ownedSwords);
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
         game.gui.SwordSelection.DisplaySwords(game.gui.SwordSelection.storeSwords);
      };
   }
   static function TestReceiveSwords() /*: 9 */
   {
      game.gui.SwordSelection.swords.push({sword: "pSwish01", name: "Rusty Relic", description: "A well used sword.", rating: 2, itemNum: 3245, lsOnly: true});
      game.gui.SwordSelection.swords.push({sword: "pSwish02", name: "The Bolt", description: "Feel the power!", rating: 4, itemNum: 3246, lsOnly: true});
      game.gui.SwordSelection.swords.push({sword: "pKnight1", name: "Templar Knight Sword", description: "A knight's sword!", rating: 3, itemNum: 3003});
      game.gui.SwordSelection.swords.push({sword: "pZorro", name: "Masked Hero Sword", description: "Zzz!", rating: 3, itemNum: 3017});
      game.gui.SwordSelection.swords.push({sword: "pSamurai", name: "Ninja Sword", description: "Silent but deadly.", rating: 3, itemNum: 3018});
      if(_root.char.avatar.gender == 1)
      {
         game.gui.SwordSelection.swords.push({sword: "pPirateSword", name: "Pirate Sword Swashbuckler", description: "Yarr, take that!!", rating: 3, itemNum: 3032});
      }
      else
      {
         game.gui.SwordSelection.swords.push({sword: "pPirateSword", name: "Pirate Sword Swashbuckler", description: "Yarr, take that!!", rating: 3, itemNum: 3031});
      }
      game.gui.SwordSelection.swords.push({sword: "pRobot4", name: "Laser Sword", description: "Cuts like butter!", rating: 3, itemNum: 3044});
      if(_root.char.avatar.gender == 1)
      {
         game.gui.SwordSelection.swords.push({sword: "pEarthKnight", name: "Earth Knight Sword", description: "Defend the trees!", rating: 3, itemNum: 3104});
         game.gui.SwordSelection.swords.push({sword: "pDarkKnight_boy", name: "Dark Knight Sword", description: "An evil alternative.", rating: 3, itemNum: 3106});
      }
      else
      {
         game.gui.SwordSelection.swords.push({sword: "pGirlKnight", name: "Earth Knight Sword", description: "Defend the trees!", rating: 3, itemNum: 3105});
         game.gui.SwordSelection.swords.push({sword: "pDarkKnight_girl", name: "Dark Knight Sword", description: "An evil alternative.", rating: 3, itemNum: 3107});
      }
      if(_root.char.avatar.gender == 1)
      {
         game.gui.SwordSelection.swords.push({sword: "pSkullPirate1", name: "Skullduggery Sword", description: "Avaste ye matey!", rating: 3, itemNum: 3111, memberOnly: true});
      }
      else
      {
         game.gui.SwordSelection.swords.push({sword: "pSkullPirate1", name: "Skullduggery Sword", description: "Avaste ye matey!", rating: 3, itemNum: 3112, memberOnly: true});
      }
   }
   static function checkItem(item, location)
   {
      return _root.char.avatar.checkItem(item, "Store") || _root.char.avatar.checkItem(item, "Rental");
   }
   static function SortSwords()
   {
      game.gui.SwordSelection.ownedSwords = [];
      game.gui.SwordSelection.storeSwords = [];
      trace("SwordSelection :: SortSwords");
      for(var _loc2_ = 0; _loc2_ < game.gui.SwordSelection.swords.length; _loc2_++)
      {
         if(game.gui.SwordSelection.swords[_loc2_].sword == "pSwish01" && game.gui.SwordSelection.checkItem(3245))
         {
            game.gui.SwordSelection.ownedSwords.push(game.gui.SwordSelection.swords[_loc2_]);
         }
         else if(game.gui.SwordSelection.swords[_loc2_].sword == "pSwish01")
         {
         }
         if(game.gui.SwordSelection.swords[_loc2_].sword == "pSwish02" && game.gui.SwordSelection.checkItem(3246))
         {
            game.gui.SwordSelection.ownedSwords.push(game.gui.SwordSelection.swords[_loc2_]);
         }
         else if(game.gui.SwordSelection.swords[_loc2_].sword == "pSwish02")
         {
         }
         trace("SwordSelection :: checking sword : " + game.gui.SwordSelection.swords[_loc2_].itemNum + " : " + game.gui.SwordSelection.checkItem(game.gui.SwordSelection.swords[_loc2_].itemNum));
         if(game.gui.SwordSelection.checkItem(game.gui.SwordSelection.swords[_loc2_].itemNum) && game.gui.SwordSelection.swords[_loc2_].lsOnly != true)
         {
            game.gui.SwordSelection.ownedSwords.push(game.gui.SwordSelection.swords[_loc2_]);
            _root.trc("Owned Sword: " + game.gui.SwordSelection.swords[_loc2_].sword);
         }
         else if(game.gui.SwordSelection.swords[_loc2_].lsOnly != true && game.gui.SwordSelection.swords[_loc2_].memberOnly != true)
         {
            game.gui.SwordSelection.storeSwords.push(game.gui.SwordSelection.swords[_loc2_]);
            _root.trc("Store Sword: " + game.gui.SwordSelection.swords[_loc2_].sword);
         }
      }
   }
   static function DisplaySwords($swords)
   {
      game.gui.SwordSelection.__instance._parent.allSwordsTXT._visible = false;
      game.gui.SwordSelection.swordsShown = [];
      game.gui.SwordSelection.__instance.scroll._visible = false;
      game.gui.SwordSelection.__instance.scrollY = 14;
      game.gui.SwordSelection.__instance._y = game.gui.SwordSelection.__instance.scrollY;
      for(var _loc6_ in game.gui.SwordSelection.__instance)
      {
         game.gui.SwordSelection.__instance[_loc6_].removeMovieClip();
      }
      if($swords.length > 6)
      {
         game.gui.SwordSelection.__instance.scroll._visible = true;
         game.gui.SwordSelection.__instance.InitScroll();
      }
      for(var _loc1_ = 0; _loc1_ < $swords.length; _loc1_++)
      {
         _loc2_ = game.gui.SwordSelection.__instance.attachMovie("swordRow", String("sword" + _loc1_), game.gui.SwordSelection.__instance.getNextHighestDepth(), {_x: 0, _y: _loc1_ * 42}).Init($swords[_loc1_]);
         _loc2_.id = _loc1_;
         if($swords == game.gui.SwordSelection.ownedSwords)
         {
            _loc2_.owned = true;
         }
         game.gui.SwordSelection.swordsShown.push(_loc2_);
         trace("SwordSelection :: Displaying: " + $swords[_loc1_].sword);
      }
      if($swords == game.gui.SwordSelection.ownedSwords)
      {
         game.gui.SwordSelection.__instance.CheckSelection();
      }
      else if($swords == game.gui.SwordSelection.storeSwords && game.gui.SwordSelection.storeSwords.length <= 0)
      {
         game.gui.SwordSelection.__instance._parent.allSwordsTXT._visible = true;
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
         game.gui.SwordSelection.__instance.ScrollUp();
      };
      this.scroll.down.onRelease = function()
      {
         game.gui.SwordSelection.__instance.ScrollDown();
      };
   }
   function ScrollUp() /*: 3 */
   {
      if(this.scrollY < 14)
      {
         this.scrollY += 42;
         com.greensock.TweenLite.to(this, 0.4, {_y: this.scrollY});
      }
      else
      {
         this._y += 4;
         com.greensock.TweenLite.to(this, 0.2, {_y: this.scrollY});
      }
   }
   function ScrollDown() /*: 3 */
   {
      if(this.scrollY > 14 - (game.gui.SwordSelection.swords.length - 6) * 42)
      {
         this.scrollY -= 42;
         com.greensock.TweenLite.to(this, 0.4, {_y: this.scrollY});
      }
      else
      {
         this._y -= 4;
         com.greensock.TweenLite.to(this, 0.2, {_y: this.scrollY});
      }
   }
   static function SelectSword($id)
   {
      _root.trc("SELECT SWORD:" + $id);
      for(var _loc2_ = 0; _loc2_ < game.gui.SwordSelection.swordsShown.length; _loc2_++)
      {
         game.gui.SwordSelection.swordsShown[_loc2_].UnSelect();
      }
      game.gui.SwordSelection.swordsShown[$id].Select();
      if(game.gui.SwordSelection.selectedID != $id)
      {
         _root.trc("DIFFERENT SWORD EQUIP:" + _root.camera.scene.swordType);
         _root.camera.scene.swordType = game.gui.SwordSelection.ownedSwords[$id].sword;
         _root.camera.scene.swordRating = game.gui.SwordSelection.ownedSwords[$id].rating;
         game.entities.Player.SwapSword();
      }
      game.gui.SwordSelection.selectedID = $id;
   }
   static function SelectSwordByName($sword)
   {
      _root.trc("*** selecting sword by name: " + $sword);
      for(var _loc2_ = 0; _loc2_ < game.gui.SwordSelection.swordsShown.length; _loc2_++)
      {
         if(game.gui.SwordSelection.swordsShown[_loc2_].swordFrame == $sword)
         {
            _root.trc("*** found sword at: " + _loc2_);
            game.gui.SwordSelection.SelectSword(_loc2_);
            break;
         }
      }
   }
}
