class PopStore
{
   var _parent;
   var _ymouse;
   var answer;
   var base;
   var cardInfo;
   var cardView;
   var charLook;
   var charView;
   var costumeInfo;
   var curBtn;
   var curView;
   var gotoAndStop;
   var listView;
   var prefix;
   var sort1;
   var sort2;
   static var INST;
   static var MEMBERS_ONLY_ITEMS;
   static var LIMITED_ID = 3058;
   static var CARD_CAT = "2001";
   static var COSTUME_CAT = "2002";
   static var LOOK_GETS = 11;
   static var CLOTHES = 6;
   var CONFIRMATION_CLIP_MEMBERSONLY_ASSET = "ConfirmClip-Mem";
   var CONFIRMATION_CLIP_ASSET = "ConfirmClip";
   function PopStore(mc)
   {
      MEMBERS_ONLY_ITEMS = [3184,3226,3227,3058,3135,3059,3066,3111,3112,3176,3177,3121,3158,3242,3253,3254,3255,3256,3257,3258,3259,3260,3263,3264,3265,3266,3275,3276,3277,3278,3281,3282,3283,3284,3285,3286,3287,3288,3290,3291,3292,3248,3296,3297,3298,3299,3308,3309,3311,3312,3313,3314,3315,3316,3317,3319,3320,3321,3323,3324,3325,3329,3334,3336,3340,3341,3342,3343,3344,3345,3347,3348,3349,3350,3351,3352,3353,3354,3357,3359,3360,3362,3363,3364,3365,3372,3373,3374,3375,3376,3377,3378,3379,3380,3382,3383,3386,3393,3394,3447,3478];
      this.base = mc;
      this.charView = mc.charView;
      this.cardView = mc.cardView;
      this.listView = mc.list_mc;
      this.listView.tabChildren = false;
      this.cardView.tabChildren = false;
      this.charView.tabChildren = false;
      this.prefix = com.poptropica.models.PopModelConst.prefix;
      var _loc2_ = com.poptropica.models.PopModelConst.avatar;
      this.charLook = [_loc2_.gender,_loc2_.skinColor,_loc2_.hairColor,_loc2_.lineColor,_loc2_.eyelidsPos,_loc2_.eyesFrame];
      this.base.curView = null;
      INST = this;
   }
   function checkMouse()
   {
      this.base.onEnterFrame = function()
      {
         if(this._ymouse > 335 && this._ymouse < 450)
         {
            if(this.curView != this.charView)
            {
               this.curView.doLeave();
               this.curView = this.charView;
               this.curView.doEnter();
            }
         }
         else if(this._ymouse > 160 && this._ymouse < 300)
         {
            if(this.curView != this.cardView)
            {
               this.curView.doLeave();
               this.curView = this.cardView;
               this.curView.doEnter();
            }
         }
         else if(this.curView != null)
         {
            this.curView.doLeave();
            this.curView = null;
         }
      };
   }
   function itemsLoaded(costumes, cards)
   {
      trace("PopStore::initChars() costumes=" + costumes.length + " cards=" + cards.length);
      this.cardInfo = cards;
      this.costumeInfo = costumes;
      this.initChars();
      this.cardView.initItems(cards);
      if(com.poptropica.models.PopModelConst.gameplayMC.loadStoreCard == true)
      {
         this.doVendCard(com.poptropica.models.PopModelConst.gameplayMC.loadStoreCardNum);
         com.poptropica.models.PopModelConst.gameplayMC.loadStoreCard = false;
      }
   }
   function initChars()
   {
      trace("PopStore::initChars()");
      var _loc5_ = com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.StoreCostumeLooks;
      var _loc3_;
      var _loc4_ = 0;
      var _loc2_;
      while(_loc4_ < this.costumeInfo.length)
      {
         _loc3_ = this.costumeInfo[_loc4_];
         _loc3_.pri = Number(_loc3_.pri);
         _loc3_.pop = Number(_loc3_.pop);
         _loc2_ = 0;
         while(_loc2_ < _loc5_.length)
         {
            if(_loc5_[_loc2_].id == _loc3_.id)
            {
               this.costumeInfo[_loc4_].look = _loc5_[_loc2_].look.slice(CLOTHES);
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      this.findLooks();
      this.charView.itemsReady(this.costumeInfo.length);
      this.initBtns();
   }
   function findLooks()
   {
      var _loc4_ = new Array();
      var _loc3_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < this.costumeInfo.length)
      {
         if(!this.costumeInfo[_loc2_].look)
         {
            _loc4_.push(this.costumeInfo[_loc2_].id);
            _loc3_ = _loc3_ + 1;
            if(_loc3_ >= LOOK_GETS)
            {
               break;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc3_ > 0)
      {
         this.loadLooks(_loc4_);
      }
   }
   function loadLooks(ids)
   {
      var me = this;
      var _loc3_ = new LoadVars();
      _loc3_.onLoad = function()
      {
         me.setLooks(this.answer.split("|"));
         me.findLooks();
      };
      var _loc2_ = new LoadVars();
      _loc2_.ids = ids.join("|");
      _loc2_.sendAndLoad(this.prefix + "/get_looks.php",_loc3_,"POST");
   }
   function setLooks(looksList)
   {
      if(!com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.StoreCostumeLooks)
      {
         com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.StoreCostumeLooks = new Array();
      }
      var _loc9_ = looksList.length;
      var _loc8_;
      var _loc6_ = 0;
      var _loc5_ = 0;
      var _loc4_ = 0;
      var _loc3_;
      var _loc2_;
      while(_loc4_ < _loc9_)
      {
         _loc3_ = looksList[_loc4_].split(":");
         _loc2_ = 0;
         while(_loc2_ < this.costumeInfo.length)
         {
            if(_loc3_[0] == this.costumeInfo[_loc2_].id)
            {
               _loc8_ = _loc3_[1].split(",");
               this.costumeInfo[_loc2_].look = _loc8_.slice(CLOTHES);
               com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.StoreCostumeLooks.push({id:this.costumeInfo[_loc2_].id,look:_loc8_});
               if(_loc2_ < _loc6_)
               {
                  _loc6_ = _loc2_;
               }
               else if(_loc2_ > _loc5_)
               {
                  _loc5_ = _loc2_;
               }
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      if(this.base.curView != this.listView)
      {
         this.charView.looksReady(_loc6_,_loc5_);
      }
   }
   function doVendCard(id)
   {
      trace("doVendCard");
      var _loc3_ = this.costumeInfo.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.costumeInfo[_loc2_].id == id)
         {
            this.doConfirm(_loc2_,COSTUME_CAT);
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = this.cardInfo.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.cardInfo[_loc2_].id == id)
         {
            this.doConfirm(_loc2_,CARD_CAT);
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function doConfirm(ind, cat)
   {
      var _loc4_;
      var _loc3_;
      var _loc5_ = false;
      if(cat == CARD_CAT)
      {
         com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("","StoreEvent","ItemViewed");
         _loc4_ = this.cardInfo[ind];
      }
      else
      {
         com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("","StoreEvent","CostumeViewed");
         _loc4_ = this.costumeInfo[ind];
      }
      _loc3_ = _loc4_.id;
      if(utils.ArrayUtils.searchArray(_loc3_,MEMBERS_ONLY_ITEMS))
      {
         _loc5_ = true;
      }
      this.doPause();
      var _loc2_;
      if(_loc5_)
      {
         com.poptropica.models.PopModelConst.gameplayMC.trackCampaign("MembersOnlyCard","ShowCardDetail");
         _loc2_ = this.base.attachMovie(this.CONFIRMATION_CLIP_MEMBERSONLY_ASSET,"PopupClip",10);
      }
      else
      {
         _loc2_ = this.base.attachMovie(this.CONFIRMATION_CLIP_ASSET,"PopupClip",10);
      }
      _loc2_.tabChildren = false;
      _loc2_.id = _loc3_;
      if(_loc3_ == LIMITED_ID)
      {
         _loc2_.limited._visible = true;
      }
      else
      {
         _loc2_.limited._visible = false;
      }
      if(_loc5_ && !com.poptropica.models.PopModelConst.gameplayMC.isActiveMember())
      {
         _loc2_.btnBuy._alpha = 50;
      }
      _loc2_.price = _loc4_.price;
      _loc2_.card.id = _loc3_;
      _loc2_.itemType = cat;
      _loc2_.btnClose.onRollOver = com.poptropica.models.PopModelConst.gameplayMC.useArrow;
      _loc2_.btnClose.onRelease = function()
      {
         this._parent.removeMovieClip();
         INST.unpause();
      };
      _loc2_.btnCancel.onRollOver = com.poptropica.models.PopModelConst.gameplayMC.useArrow;
      _loc2_.btnCancel.onRelease = function()
      {
         this._parent.removeMovieClip();
         INST.unpause();
      };
   }
   function doList()
   {
      this.doPause();
      this.base.curView = this.listView;
      this.charView.setSpeed(0);
      var _loc2_ = new QSort();
      _loc2_.doSort(this.costumeInfo,"name");
      if(this.listView.ready == false)
      {
         this.listView.initItems(this.costumeInfo);
      }
      this.listView.doShow();
   }
   function endList()
   {
      var _loc2_ = new QSort();
      _loc2_.revsort(this.costumeInfo,this.sort1,this.sort2);
      this.base.curView = null;
      this.checkMouse();
   }
   function sortBy(prop, prop2, all)
   {
      var _loc2_ = new QSort();
      _loc2_.revsort(this.costumeInfo,prop,prop2);
      if(all != true)
      {
         this.charView.redisplay(6);
      }
      else
      {
         this.charView.redisplay(this.costumeInfo.length);
      }
      this.sort1 = prop;
      this.sort2 = prop2;
   }
   function initBtns()
   {
      function doOver()
      {
         this.gotoAndStop(2);
         com.poptropica.models.PopModelConst.gameplayMC.useArrow();
      }
      function doOut()
      {
         this.gotoAndStop(1);
      }
      var _loc2_ = this.base;
      _loc2_.btnNew.onRollOver = _loc2_.btnPop.onRollOver = _loc2_.btnPick.onRollOver = _loc2_.btnAll.onRollOver = _loc2_.btnList.onRollOver = doOver;
      _loc2_.btnNew.onRollOut = _loc2_.btnPop.onRollOut = _loc2_.btnPick.onRollOut = _loc2_.btnAll.onRollOut = _loc2_.btnList.onRollOut = doOut;
      _loc2_.btnNew.onReleaseOutside = _loc2_.btnPop.onReleaseOutside = _loc2_.btnPick.onReleaseOutside = _loc2_.btnAll.onReleaseOutside = _loc2_.btnList.onReleaseOutside = doOut;
      _loc2_.btnNew.tabEnabled = _loc2_.btnPop.tabEnabled = _loc2_.btnPick.tabEnabled = _loc2_.btnAll.tabEnabled = _loc2_.btnList.tabEnabled = false;
      _loc2_.btnAll.onRelease = function()
      {
         INST.selBtn(this);
         INST.sortBy("pri",null,true);
      };
      _loc2_.btnList.onRelease = function()
      {
         INST.doList();
      };
      _loc2_.btnNew.onRelease = function()
      {
         INST.selBtn(this);
         INST.sortBy("pri");
      };
      _loc2_.btnPop.onRelease = function()
      {
         INST.selBtn(this);
         INST.sortBy("pop","pri");
      };
      _loc2_.btnPick.onRelease = function()
      {
         INST.selBtn(this);
         INST.sortBy("cpick","pri");
      };
      this.sort1 = "pri";
      this.selBtn(_loc2_.btnAll);
   }
   function selBtn(btn)
   {
      this.curBtn.enabled = true;
      this.curBtn.gotoAndStop(1);
      btn.enabled = false;
      btn.gotoAndStop(3);
      this.curBtn = btn;
   }
   function doPause()
   {
      delete this.base.onEnterFrame;
      this.base.curView.doLeave();
   }
   function unpause()
   {
      if(this.base.curView != this.listView)
      {
         this.base.curView = null;
         this.checkMouse();
      }
   }
   function getCardInfo(ind)
   {
      return this.cardInfo[ind];
   }
   function getFullLook(clothes)
   {
      return this.charLook.concat(clothes);
   }
   function getPrice(i)
   {
      return this.costumeInfo[i].price;
   }
   function getLook(i)
   {
      return this.charLook.concat(this.costumeInfo[i].look);
   }
}
