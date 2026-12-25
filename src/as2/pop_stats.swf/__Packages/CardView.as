class CardView extends MovieClip
{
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
      CardView.MAX_X = this.slider._x;
      this.price_mc = this.slider.attachMovie("PriceClip", "price", 1000);
      this.price_mc._visible = false;
      this.price_mc._y = 75;
      this.in_id = -1;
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
      var _loc3_ = CardView.MID_X - this._parent._xmouse;
      if(Math.abs(_loc3_) <= CardView.MIN_SCROLL)
      {
         return;
      }
      var _loc2_ = _loc3_ / CardView.MID_X;
      this.curSpeed = _loc2_ * CardView.SCROLL_SPEED;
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
      if(Math.abs(this.curSpeed) <= CardView.MIN_SPEED)
      {
         this.curSpeed = 0;
      }
      else if(this.curSpeed > 0)
      {
         this.slider._x += this.curSpeed;
         if(this.slider._x >= CardView.MAX_X)
         {
            this.slider._x = CardView.MAX_X;
         }
         else
         {
            _loc2_ = this.clips[this.clips.length - 1];
            if(_loc2_._x + this.slider._x > CardView.MAX_X + 8 * CardView.ITEM_SPACE)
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
            if(_loc2_._x + this.slider._x < CardView.MAX_X - 2 * CardView.ITEM_SPACE)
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
      this.itemPos--;
      mc._x = this.itemPos * CardView.ITEM_SPACE;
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
         return;
      }
      this.clips.push(this.clips.shift());
      mc.ind = this.itemPos + CardView.MAX_CLIPS;
      mc._x = mc.ind * CardView.ITEM_SPACE;
      this.itemPos++;
      var _loc3_ = PopStore.INST.getCardInfo(mc.ind);
      mc.id = _loc3_.id;
      mc.price = _loc3_.price;
      mc.gotoAndStop(1);
   }
   function initItems(myInfo)
   {
      trace("CardView::initItems() myInfo=" + myInfo.length);
      var _loc6_ = myInfo.length > CardView.MAX_CLIPS ? CardView.MAX_CLIPS : myInfo.length;
      this.clips = new Array(_loc6_);
      var _loc4_ = undefined;
      var me = this;
      var popController = com.poptropica.controllers.PopController.getInstance();
      for(var _loc3_ = 0; _loc3_ < _loc6_; _loc3_++)
      {
         _loc4_ = myInfo[_loc3_];
         _loc2_ = this.slider.attachMovie("RedeemCard", "c" + _loc3_, _loc3_);
         _loc2_.tabEnabled = false;
         _loc2_.id = _loc4_.id;
         _loc2_.ind = _loc3_;
         _loc2_.price = _loc4_.price;
         _loc2_._x = CardView.ITEM_SPACE * _loc3_;
         _loc2_._xscale = _loc2_._yscale = CardView.ITEM_SCALE;
         _loc2_.Type = PopStore.CARD_CAT;
         _loc2_.onPress = function()
         {
            PopStore.INST.doConfirm(this.ind, this.Type);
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
      }
      this.itemCount = myInfo.length;
      this.itemPos = 0;
      this.minx = CardView.MAX_X + (CardView.MAX_VIS - this.itemCount) * CardView.ITEM_SPACE;
      if(this.itemCount <= CardView.MAX_VIS)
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
         return;
      }
      if(com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.mem_status == "active-renew" || com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.mem_status == "active-norenew")
      {
         _loc2_ = 0;
      }
      this.price_mc._x = mc._x;
      this.price_mc.fld.text = _loc2_ + " Credits";
      this.price_mc._visible = true;
   }
}
