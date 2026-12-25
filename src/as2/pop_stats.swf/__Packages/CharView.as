class CharView extends MovieClip
{
   static var ITEM_SPACE = 90;
   static var ITEM_SCALE = 85;
   static var MAX_VIS = 6;
   static var MAX_CLIPS = 10;
   static var STAND = 0;
   static var LEFT = 1;
   static var RIGHT = -1;
   static var SCROLL_SPEED = 20;
   static var MIN_SPEED = 0.4;
   static var MIN_SCROLL = 40;
   static var MID_X = 320;
   function CharView()
   {
      super();
      trace("CharView::()");
      this.myState = CharView.STAND;
      CharView.MAX_X = this.slider._x;
      this.price_mc = this.slider.attachMovie("PriceClip", "price", 1000);
      this.price_mc._visible = false;
      this.price_mc._y = 7;
      this.in_id = -1;
   }
   function setSpeed(s)
   {
      this.curSpeed = s;
   }
   function doEnter()
   {
      if(this.in_id != -1)
      {
         return;
      }
      this.in_id = setInterval(this, "doMouse", 30);
   }
   function doMouse()
   {
      var _loc3_ = CharView.MID_X - this._parent._xmouse;
      if(Math.abs(_loc3_) <= CharView.MIN_SCROLL)
      {
         return;
      }
      var _loc2_ = _loc3_ / CharView.MID_X;
      this.curSpeed = _loc2_ * CharView.SCROLL_SPEED;
      if(this.curSpeed > 0)
      {
         this.rightArrow.shape._alpha = 100;
         this.leftArrow.shape._alpha = 80 - _loc2_ * 100;
      }
      else
      {
         this.leftArrow.shape._alpha = 100;
         this.rightArrow.shape._alpha = 80 + _loc2_ * 100;
      }
   }
   function doLeave()
   {
      clearInterval(this.in_id);
      this.in_id = -1;
      this.leftArrow.shape._alpha = 100;
      this.rightArrow.shape._alpha = 100;
   }
   function tryScroll()
   {
      this.curSpeed *= 0.9;
      if(Math.abs(this.curSpeed) <= CharView.MIN_SPEED)
      {
         this.curSpeed = 0;
         if(this.myState != CharView.STAND)
         {
            this.stopWalks();
         }
      }
      else if(this.curSpeed > 0)
      {
         this.slider._x += this.curSpeed;
         if(this.slider._x >= CharView.MAX_X)
         {
            this.slider._x = CharView.MAX_X;
            if(this.myState != CharView.STAND)
            {
               this.stopWalks();
            }
         }
         else
         {
            if(this.myState != CharView.RIGHT)
            {
               this.myState = CharView.RIGHT;
               this.doWalks();
               this.flipScales();
            }
            _loc2_ = this.clips[this.clips.length - 1];
            if(_loc2_._x + this.slider._x > CharView.MAX_X + 8 * CharView.ITEM_SPACE)
            {
               this.moveBack(_loc2_);
            }
         }
      }
      else
      {
         this.slider._x += this.curSpeed;
         if(this.slider._x <= this.minx)
         {
            this.slider._x = this.minx;
            if(this.myState != CharView.STAND)
            {
               this.stopWalks();
            }
         }
         else
         {
            if(this.myState != CharView.LEFT)
            {
               this.myState = CharView.LEFT;
               this.doWalks();
               this.flipScales();
            }
            _loc2_ = this.clips[0];
            if(_loc2_._x + this.slider._x < CharView.MAX_X - 2 * CharView.ITEM_SPACE)
            {
               this.moveFront(_loc2_);
            }
         }
      }
   }
   function moveBack(mc)
   {
      if(this.itemPos == 0)
      {
         return;
      }
      if(mc.limit != null)
      {
         mc.limit.removeMovieClip();
      }
      this.itemPos--;
      mc._x = this.itemPos * CharView.ITEM_SPACE;
      this.clips.unshift(this.clips.pop());
      mc.ind = this.itemPos;
      if(mc.ind == PopStore.LIMITED_ID)
      {
         this.makeLimited(mc, this.itemPos);
      }
      mc.avatar.setLook(PopStore.INST.getLook(this.itemPos));
      mc.avatar.setParts();
   }
   function moveFront(mc)
   {
      if(this.itemPos + this.clips.length == this.itemCount)
      {
         return;
      }
      if(mc.limit != null)
      {
         mc.limit.removeMovieClip();
      }
      this.clips.push(this.clips.shift());
      mc.ind = this.itemPos + CharView.MAX_CLIPS;
      mc._x = mc.ind * CharView.ITEM_SPACE;
      this.itemPos++;
      if(mc.ind == PopStore.LIMITED_ID)
      {
         this.makeLimited(mc, mc.ind);
      }
      mc.avatar.setLook(PopStore.INST.getLook(mc.ind));
      mc.avatar.setParts();
   }
   function flipScales()
   {
      var _loc3_ = this.clips.length;
      var _loc4_ = this.myState * CharView.ITEM_SCALE;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.clips[_loc2_]._xscale = _loc4_;
      }
   }
   function doWalks()
   {
      var _loc5_ = this.clips.length;
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < _loc5_; _loc3_++)
      {
         _loc2_ = this.clips[_loc3_].avatar;
         if(_loc2_._currentframe == 1)
         {
         }
         else
         {
            _loc2_.gotoAndPlay("walk");
            _loc4_ = _loc2_._currentframe + 8 * (_loc3_ % 4);
            _loc2_.gotoAndPlay(_loc4_);
            _loc2_.walk(_loc2_.foot1, _loc2_.leg1);
            _loc2_.walk(_loc2_.foot2, _loc2_.leg2);
            _loc2_.swing(_loc2_.hand1, _loc2_.arm1);
            _loc2_.swing(_loc2_.hand2, _loc2_.arm2);
         }
      }
   }
   function stopWalks()
   {
      this.myState = CharView.STAND;
      var _loc4_ = this.clips.length;
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         _loc3_ = this.clips[_loc2_].avatar;
         if(_loc3_._currentframe == 1)
         {
         }
         else
         {
            _loc3_.gotoAndPlay("stand");
         }
      }
   }
   function looksReady(min, max)
   {
      trace("CharView::looksReady() min=" + min + " max=" + max);
      var _loc3_ = min > this.itemPos ? min - this.itemPos : 0;
      max = max + 1 - this.itemPos;
      max = max < this.clips.length ? max : this.clips.length;
      var _loc2_ = undefined;
      while(_loc3_ < max)
      {
         _loc2_ = this.clips[_loc3_];
         _loc2_.avatar.setLook(PopStore.INST.getLook(_loc2_.ind));
         _loc2_.avatar.setParts();
         _loc3_++;
      }
   }
   function itemsReady(totItems)
   {
      trace("CharView::itemsReady() totItems=" + totItems);
      this.itemCount = totItems;
      var _loc4_ = totItems > CharView.MAX_CLIPS ? CharView.MAX_CLIPS : totItems;
      this.clips = new Array(_loc4_);
      var _loc5_ = new MovieClipLoader();
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         _loc3_ = this.slider.attachMovie("CharHolder", "c" + _loc2_, _loc2_);
         _loc3_._x = CharView.ITEM_SPACE * _loc2_;
         _loc3_._xscale = _loc3_._yscale = CharView.ITEM_SCALE;
         _loc5_.loadClip("char.swf", _loc3_);
         this.clips[_loc2_] = _loc3_;
      }
      this.waitLoads();
      this.minx = CharView.MAX_X + (CharView.MAX_VIS - totItems) * CharView.ITEM_SPACE;
      if(totItems <= CharView.MAX_VIS)
      {
         this.leftArrow._visible = this.rightArrow._visible = false;
      }
      this.onEnterFrame = this.tryScroll;
   }
   function redisplay(limit)
   {
      this.itemCount = limit;
      this.itemPos = 0;
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.clips.length; _loc2_++)
      {
         _loc3_ = this.clips[_loc2_];
         if(_loc2_ >= limit)
         {
            _loc3_._visible = false;
         }
         else
         {
            _loc3_._visible = true;
            _loc3_._x = _loc2_ * CharView.ITEM_SPACE;
            _loc3_.ind = _loc2_;
            if(_loc3_.ind == PopStore.LIMITED_ID)
            {
               this.makeLimited(_loc3_, _loc2_);
            }
            _loc3_.avatar.setLook(PopStore.INST.getLook(_loc2_));
            _loc3_.avatar.setParts();
         }
      }
      this.slider._x = CharView.MAX_X;
      if(this.itemCount > CharView.MAX_VIS)
      {
         this.minx = CharView.MAX_X + (CharView.MAX_VIS - limit) * CharView.ITEM_SPACE;
         this.onEnterFrame = this.tryScroll;
         this.leftArrow._visible = this.rightArrow._visible = true;
      }
      else
      {
         this.leftArrow._visible = this.rightArrow._visible = false;
         delete this.onEnterFrame;
      }
      this.stopWalks();
   }
   function waitLoads()
   {
      trace("CharView::waitLoads()");
      var me = this;
      var _loc4_ = this.createEmptyMovieClip("waiter", 1000);
      _loc4_.onEnterFrame = function()
      {
         var _loc3_ = 0;
         for(var _loc2_ = 0; _loc2_ < me.clips.length; _loc2_++)
         {
            if(me.clips[_loc2_].loadingFinished)
            {
               _loc3_++;
            }
         }
         if(_loc3_ >= me.clips.length)
         {
            this.removeMovieClip();
            me.initChars();
         }
      };
   }
   function initChars()
   {
      trace("CharView::initChars()");
      this.itemPos = 0;
      var me = this;
      var _loc4_ = undefined;
      var _loc2_ = undefined;
      var popController = com.poptropica.controllers.PopController.getInstance();
      for(var _loc3_ = 0; _loc3_ < this.clips.length; _loc3_++)
      {
         _loc2_ = this.clips[_loc3_];
         _loc2_.ind = _loc3_;
         if(_loc2_.ind == PopStore.LIMITED_ID)
         {
            this.makeLimited(_loc2_, _loc3_);
         }
         _loc2_.charState = "stand";
         _loc2_.avatar.setLook(PopStore.INST.getLook(_loc3_));
         _loc2_.avatar.nextFrame();
         delete _loc2_.onPress;
         _loc2_.onRollOver = function()
         {
            popController.setPointerDisplay("click");
            me.doPrice(this);
         };
         _loc2_.onRollOut = function()
         {
            me.price_mc._visible = false;
         };
         _loc2_.onPress = function()
         {
            this.leftArrow.shape._alpha = this.rightArrow.shape._alpha = 100;
            PopStore.INST.doConfirm(this.ind, PopStore.COSTUME_CAT);
         };
      }
      this._parent.nextFrame();
   }
   function makeLimited(mc, i)
   {
      var _loc2_ = this.slider.attachMovie("LimitedMC", "limit", 500);
      mc.limit = _loc2_;
      _loc2_._y = mc._y + 5;
      _loc2_._x = mc._x;
   }
   function doPrice(mc)
   {
      var _loc2_ = PopStore.INST.getPrice(mc.ind);
      this.price_mc._x = mc._x;
      if(com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.mem_status == "active-renew" || com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.mem_status == "active-norenew")
      {
         _loc2_ = 0;
      }
      this.price_mc.fld.text = _loc2_ + " Credits";
      this.price_mc._visible = true;
   }
}
