class CardView extends MovieClip
{
   var Type;
   var clips;
   var curSpeed;
   var in_id;
   var ind;
   var itemCount;
   var itemPos;
   var leftArrow;
   var minx;
   var onEnterFrame;
   var price_mc;
   var rightArrow;
   var slider;
   static var MAX_X;
   static var ITEM_SPACE = 113;
   static var ITEM_SCALE = 50;
   static var MAX_VIS = 5;
   static var MAX_CLIPS = 10;
   static var SCROLL_SPEED = 20;
   static var MIN_SPEED = 0.4;
   static var MIN_SCROLL = 40;
   static var MID_X = 320;
   function CardView()
   {
      super();
      MAX_X = this.slider._x;
      this.price_mc = this.slider.attachMovie("PriceClip","price",1000);
      this.price_mc._visible = false;
      this.price_mc._y = 75;
      this.in_id = -1;
   }
   function doEnter()
   {
      if(this.in_id != -1)
      {
         return undefined;
      }
      this.in_id = setInterval(this,"doMouse",30);
   }
   function doMouse()
   {
      var _loc3_ = MID_X - this._parent._xmouse;
      if(Math.abs(_loc3_) <= MIN_SCROLL)
      {
         return undefined;
      }
      var _loc2_ = _loc3_ / MID_X;
      this.curSpeed = _loc2_ * SCROLL_SPEED;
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
      var _loc2_;
      if(Math.abs(this.curSpeed) <= MIN_SPEED)
      {
         this.curSpeed = 0;
      }
      else if(this.curSpeed > 0)
      {
         this.slider._x += this.curSpeed;
         if(this.slider._x >= MAX_X)
         {
            this.slider._x = MAX_X;
         }
         else
         {
            _loc2_ = this.clips[this.clips.length - 1];
            if(_loc2_._x + this.slider._x > MAX_X + 8 * ITEM_SPACE)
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
         }
         else
         {
            _loc2_ = this.clips[0];
            if(_loc2_._x + this.slider._x < MAX_X - 2 * ITEM_SPACE)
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
         return undefined;
      }
      this.itemPos = this.itemPos - 1;
      mc._x = this.itemPos * ITEM_SPACE;
      this.clips.unshift(this.clips.pop());
      mc.ind = this.itemPos;
      var _loc3_ = PopStore.INST.getCardInfo(this.itemPos);
      mc.id = _loc3_.id;
      mc.price = _loc3_.price;
      mc.gotoAndStop(1);
   }
   function moveFront(mc)
   {
      if(this.itemPos + this.clips.length == this.itemCount)
      {
         return undefined;
      }
      this.clips.push(this.clips.shift());
      mc.ind = this.itemPos + MAX_CLIPS;
      mc._x = mc.ind * ITEM_SPACE;
      this.itemPos = this.itemPos + 1;
      var _loc3_ = PopStore.INST.getCardInfo(mc.ind);
      mc.id = _loc3_.id;
      mc.price = _loc3_.price;
      mc.gotoAndStop(1);
   }
   function initItems(myInfo)
   {
      trace("CardView::initItems() myInfo=" + myInfo.length);
      var _loc6_ = myInfo.length <= MAX_CLIPS ? myInfo.length : MAX_CLIPS;
      this.clips = new Array(_loc6_);
      var _loc4_;
      var me = this;
      var popController = com.poptropica.controllers.PopController.getInstance();
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc6_)
      {
         _loc4_ = myInfo[_loc3_];
         _loc2_ = this.slider.attachMovie("RedeemCard","c" + _loc3_,_loc3_);
         _loc2_.tabEnabled = false;
         _loc2_.id = _loc4_.id;
         _loc2_.ind = _loc3_;
         _loc2_.price = _loc4_.price;
         _loc2_._x = ITEM_SPACE * _loc3_;
         _loc2_._xscale = _loc2_._yscale = ITEM_SCALE;
         _loc2_.Type = PopStore.CARD_CAT;
         _loc2_.onPress = function()
         {
            PopStore.INST.doConfirm(this.ind,this.Type);
         };
         _loc2_.onRollOver = function()
         {
            popController.setPointerDisplay("click");
            me.doPrice(this);
         };
         _loc2_.onRollOut = function()
         {
            me.price_mc._visible = false;
         };
         this.clips[_loc3_] = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
      this.itemCount = myInfo.length;
      this.itemPos = 0;
      this.minx = MAX_X + (MAX_VIS - this.itemCount) * ITEM_SPACE;
      if(this.itemCount <= MAX_VIS)
      {
         this.leftArrow._visible = this.rightArrow._visible = false;
      }
      this.onEnterFrame = this.tryScroll;
   }
   function doPrice(mc)
   {
      var _loc2_ = mc.price;
      if(_loc2_ == null)
      {
         return undefined;
      }
      if(com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.mem_status == "active-renew" || com.poptropica.models.PopModelConst.avatar.FunBrain_so.data.mem_status == "active-norenew")
      {
         _loc2_ = 0;
      }
      this.price_mc._x = mc._x;
      this.price_mc.fld.text = _loc2_ + " Credits";
      this.price_mc._visible = true;
   }
}
