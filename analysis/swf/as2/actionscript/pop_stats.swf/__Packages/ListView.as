class ListView extends MovieClip
{
   var back;
   var btnClose;
   var fldTitle;
   var id;
   var itemPos;
   var myItems;
   var onEnterFrame;
   var popController;
   var ready;
   static var MIN_Y;
   static var START_X = 20;
   static var START_Y = 50;
   static var X_SPACE = 200;
   static var MAX_Y = 308.8;
   static var ROWS = 9;
   static var COLS = 3;
   var pages = 1;
   var curPage = 1;
   function ListView()
   {
      super();
      this._visible = false;
      this.tabChildren = false;
      this.popController = com.poptropica.controllers.PopController.getInstance();
      this.back.onRelease = function()
      {
      };
      this.back.onRollOver = com.poptropica.util.EventDelegate.create(this.popController,this.popController.setPointerDisplay,"click");
      this.back.tabEnabled = false;
      this.ready = false;
      MIN_Y = this._y;
   }
   function makeOpts(n)
   {
      function doOver()
      {
         controller.setPointerDisplay("click");
         this.fldTitle.textColor = 16777215;
      }
      function doOut()
      {
         controller.setPointerDisplay("arrow");
         this.fldTitle.textColor = 10868478;
      }
      function doSel()
      {
         PopStore.INST.doConfirm(me.itemPos + this.id);
      }
      var _loc2_;
      var _loc4_ = 0;
      var _loc5_ = 0;
      var _loc3_ = 0;
      while(_loc3_ < n)
      {
         _loc2_ = this.attachMovie("ListOpt","opt" + _loc3_,_loc3_);
         _loc2_.onRollOver = doOver;
         _loc2_.onRollOut = _loc2_.onReleaseOutside = doOut;
         _loc2_.onRelease = doSel;
         _loc2_._y = START_Y + _loc2_._height * _loc4_;
         _loc2_._x = START_X + X_SPACE * _loc5_;
         _loc2_.id = _loc3_;
         _loc4_ = _loc4_ + 1;
         if(_loc4_ == ROWS)
         {
            _loc4_ = 0;
            _loc5_ = _loc5_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      var controller = this.popController;
      var me = this;
   }
   function initItems(itemInfo)
   {
      var _loc2_ = ROWS * COLS;
      var _loc3_ = itemInfo.length;
      if(_loc3_ <= _loc2_)
      {
         _loc2_ = _loc3_;
      }
      this.myItems = itemInfo;
      this.makeOpts(_loc2_);
      this.pages = Math.ceil(_loc3_ / _loc2_);
      if(this.pages > 1)
      {
         this.makeBtns();
      }
      this.btnClose.onRollOver = com.poptropica.util.EventDelegate.create(this.popController,this.popController.setPointerDisplay,"click");
      this.btnClose.onRollOut = this.btnClose.onDragOut = this.btnClose.onReleaseOutside = com.poptropica.util.EventDelegate.create(this.popController,this.popController.setPointerDisplay,"arrow");
      this.btnClose.onRelease = function()
      {
         this._parent.doHide();
      };
      this.ready = true;
   }
   function makeBtns()
   {
      function doSel()
      {
         me.doPage(this.fldTitle.text);
      }
      function doOver()
      {
         controller.setPointerDisplay("click");
         this.fldTitle.textColor = 16777215;
      }
      function doOut()
      {
         controller.setPointerDisplay("arrow");
         this.fldTitle.textColor = 10868478;
      }
      var _loc5_ = this._height - 40;
      var _loc4_ = (this._width - 20 * this.pages) / 2;
      var _loc2_;
      var _loc3_ = 1;
      while(_loc3_ <= this.pages)
      {
         _loc2_ = this.attachMovie("ListOpt","p" + _loc3_,1000 + _loc3_);
         _loc2_.fldTitle.text = _loc3_;
         _loc2_.onRollOver = doOver;
         _loc2_.onRollOut = _loc2_.onReleaseOutside = doOut;
         _loc2_.onRelease = doSel;
         _loc2_._y = _loc5_;
         _loc2_._x = _loc4_;
         _loc4_ += 20;
         _loc3_ = _loc3_ + 1;
      }
      var me = this;
      var controller = this.popController;
   }
   function doPage(i)
   {
      var _loc3_ = this.myItems.length;
      var _loc4_ = ROWS * COLS;
      this.itemPos = (i - 1) * _loc4_;
      _loc3_ -= this.itemPos;
      if(_loc3_ < _loc4_)
      {
         this.setOpts(_loc3_);
      }
      else
      {
         this.setOpts(_loc4_);
      }
      var _loc2_ = this["p" + this.curPage];
      _loc2_.fldTitle.textColor = 10868478;
      _loc2_.enabled = true;
      this.curPage = i;
      _loc2_ = this["p" + this.curPage];
      _loc2_.fldTitle.textColor = 16776502;
      _loc2_.enabled = false;
   }
   function doShow()
   {
      this.doPage(1);
      this._alpha = 0;
      this._visible = true;
      this.onEnterFrame = function()
      {
         var _loc2_ = 100 - this._alpha;
         if(Math.abs(_loc2_) < 1)
         {
            this._alpha = 100;
            delete this.onEnterFrame;
         }
         else
         {
            this._alpha += _loc2_ / 3;
         }
      };
   }
   function doHide()
   {
      var va = -6;
      this.onEnterFrame = function()
      {
         this._alpha += va;
         va -= 4;
         if(this._alpha <= 0)
         {
            this._visible = false;
            delete this.onEnterFrame;
            PopStore.INST.endList();
         }
      };
   }
   function setOpts(n)
   {
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < n)
      {
         _loc3_ = this["opt" + _loc2_];
         _loc3_.fldTitle.text = this.trim(this.myItems[this.itemPos + _loc2_].name);
         _loc3_._visible = true;
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = ROWS * COLS - 1;
      while(_loc2_ >= n)
      {
         this["opt" + _loc2_]._visible = false;
         _loc2_ = _loc2_ - 1;
      }
   }
   function trim(s)
   {
      var _loc1_ = s.indexOf("Outfit");
      if(_loc1_ == -1)
      {
         return s;
      }
      return s.substring(0,_loc1_);
   }
}
