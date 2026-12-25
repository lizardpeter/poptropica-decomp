class CardDisplay
{
   var base;
   var baseX;
   var bigCard;
   var cardClick;
   var cardWidth;
   var cards;
   var clickPadding;
   var curState;
   var onCardAdded;
   var Closed = 1;
   var Open = 2;
   var Opening = 4;
   var Closing = 8;
   var cardSpacing = 6;
   var baseRotate = 2;
   function CardDisplay(clip, cardIds, clickArea)
   {
      this.base = clip;
      this.cardClick = clickArea;
      this.curState = this.Closed;
      this.initVars();
      this.initCards(cardIds);
   }
   function collectCard(id, sample)
   {
      this.bigCard = this.base.attachMovie("BigCard","bigCard",100);
      var _loc6_ = this.bigCard._width;
      var _loc5_ = this.bigCard._height;
      this.bigCard._x = _root.camera._x + sample._x;
      this.bigCard._y = _root.camera._y + sample._y;
      this.bigCard._rotation = sample._rotation;
      this.bigCard._width = sample._width;
      this.bigCard._height = sample._height;
      this.bigCard.gotoAndStop(id);
      this.bigCard.cardId = id;
      var _loc3_ = new CardCtrl(this.bigCard);
      this.bigCard.ctrl = _loc3_;
      _loc3_.onCtrlDone = mx.utils.Delegate.create(this,this.zoomDone);
      _loc3_.doMove(320,240,_loc6_,_loc5_,0);
   }
   function zoomDone(ctrl)
   {
      ctrl.onCtrlDone = mx.utils.Delegate.create(this,this.waitDone);
      ctrl.doSpring();
      this.doOpen();
   }
   function waitDone(ctrl)
   {
      var _loc2_ = this.makeCard(this.bigCard.cardId);
      _loc2_._visible = false;
      ctrl.onCtrlDone = mx.utils.Delegate.create(this,this.addDone);
      ctrl.doMove(_loc2_._x,_loc2_._y,_loc2_._width,_loc2_._height,0);
   }
   function addDone(ctrl)
   {
      false;
      this.bigCard.removeMovieClip();
      this.cards[this.cards.length - 1]._visible = true;
      this.doClose();
      this.onCardAdded();
   }
   function doOpen()
   {
      var _loc3_;
      var _loc2_ = this.cards.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.cards[_loc2_];
         _loc3_.tx = this.baseX + _loc2_ * (this.cardSpacing + this.cardWidth);
         _loc2_ = _loc2_ - 1;
      }
      this.cardClick.onEnterFrame = mx.utils.Delegate.create(this,this._open);
   }
   function doClose()
   {
      var _loc3_;
      var _loc2_ = this.cards.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.cards[_loc2_];
         _loc3_.tRotate = this.baseRotate * (-1 + 2 * Math.random());
         _loc2_ = _loc2_ - 1;
      }
      this.cardClick.onEnterFrame = mx.utils.Delegate.create(this,this._close);
   }
   function _open()
   {
      var _loc2_;
      var _loc4_;
      var _loc5_;
      _loc2_ = this.cards[this.cards.length - 1];
      if(Math.abs(_loc2_._x - _loc2_.tx) < 1)
      {
         this.openDone();
         return undefined;
      }
      var _loc3_ = this.cards.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.cards[_loc3_];
         _loc4_ = (_loc2_.tx - _loc2_._x) / 8;
         _loc2_._x += _loc4_;
         _loc5_ = 0.8 * _loc4_;
         _loc2_._rotation += (_loc5_ - _loc2_._rotation) / 8;
         _loc3_ = _loc3_ - 1;
      }
      this.cardClick._width = this.cards[this.cards.length - 1]._x - this.cardClick._x + this.cardWidth + this.clickPadding;
   }
   function _close()
   {
      var _loc2_;
      var _loc4_;
      var _loc5_;
      if(Math.abs(this.cards[this.cards.length - 1]._x - this.baseX) <= 1)
      {
         this.closeDone();
         return undefined;
      }
      var _loc3_ = this.cards.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.cards[_loc3_];
         _loc4_ = (this.baseX - _loc2_._x) / 8;
         _loc2_._x += _loc4_;
         _loc5_ = 0.6 * _loc4_ + _loc2_.tRotate;
         _loc2_._rotation += (_loc5_ - _loc2_._rotation) / 8;
         _loc3_ = _loc3_ - 1;
      }
      this.cardClick._width = this.cards[this.cards.length - 1]._x - this.cardClick._x + this.cardWidth + this.clickPadding;
   }
   function openDone()
   {
      var _loc3_;
      var _loc4_ = this.cards.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = this.cards[_loc2_];
         _loc3_._x = _loc3_.tx;
         _loc3_._rotation = 0;
         _loc2_ = _loc2_ + 1;
      }
      this.cardClick._width = _loc3_._x - this.cardClick._x + this.cardWidth + this.clickPadding;
      delete this.cardClick.onEnterFrame;
   }
   function closeDone()
   {
      var _loc3_;
      var _loc2_ = this.cards.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_._x = this.baseX;
         _loc3_._rotation = _loc3_.tRotate;
         _loc2_ = _loc2_ - 1;
      }
      this.cardClick._width = _loc3_._width + this.clickPadding;
      delete this.cardClick.onEnterFrame;
   }
   function getState()
   {
      return this.curState;
   }
   function initVars()
   {
      var _loc2_ = this.base.attachMovie("SmallCard","sample",1);
      this.cardWidth = _loc2_._width;
      this.clickPadding = (this.cardWidth - this.cardClick._width) / 2;
      this.baseX = this.cardClick._x + this.cardClick._width / 2;
      _loc2_.removeMovieClip();
   }
   function makeCard(id)
   {
      var _loc3_ = this.cards.length;
      var _loc2_ = this.base.attachMovie("SmallCard","card" + _loc3_,_loc3_ + 1);
      _loc2_._x = this.baseX + (_loc3_ + 1) * (this.cardSpacing + this.cardWidth);
      _loc2_._y = this.cardClick._y + this.cardClick._height / 2;
      _loc2_.tx = _loc2_._x;
      _loc2_.tRotate = 0;
      _loc2_.vector.gotoAndStop(id);
      this.cards.push(_loc2_);
      return _loc2_;
   }
   function initCards(ids)
   {
      this.cards = [];
      var _loc2_;
      var _loc3_ = ids.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.base.attachMovie("SmallCard","card" + _loc3_,1 + _loc3_);
         _loc2_.vector.gotoAndStop(ids[_loc3_]);
         _loc2_._x = this.cardClick._x + this.cardClick._width / 2;
         _loc2_._y = this.cardClick._y + this.cardClick._height / 2;
         _loc2_.tx = this.baseX;
         _loc2_.tRotate = 0;
         this.cards.push(_loc2_);
         _loc3_ = _loc3_ - 1;
      }
   }
}
