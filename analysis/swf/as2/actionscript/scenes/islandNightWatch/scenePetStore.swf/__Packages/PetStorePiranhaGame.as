class PetStorePiranhaGame
{
   var _container;
   var _item;
   var _itemWon;
   var _sceneObj;
   var MIN_X = -55;
   var MAX_X = 51;
   var NUM_PIRANHAS = 3;
   function PetStorePiranhaGame(container)
   {
      this._container = container;
   }
   function init(sceneObj)
   {
      this._sceneObj = sceneObj;
      var _loc4_ = [2.7,2.1,1.8];
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.NUM_PIRANHAS)
      {
         _loc2_ = this._container["piranha" + _loc3_];
         _loc2_.num = _loc3_;
         _loc2_.speed = _loc4_[_loc3_];
         if(_loc2_._xscale < 0)
         {
            _loc2_.dir = 1;
         }
         else
         {
            _loc2_.dir = -1;
         }
         _loc3_ = _loc3_ + 1;
      }
      this._item = this._container.item;
      this._item.dy = 0;
      this._item.dx = Math.random() * 0.6 - 0.3;
      this._itemWon = false;
      this._container.onEnterFrame = Delegate.create(this,this.step);
      this._container.onRelease = Delegate.create(this,this.onClick);
      this._container.onRollOver = Delegate.create(this,this.onRollOver);
      this._container.instructions._visible = false;
   }
   function onRollOver()
   {
      _root.useArrow();
      if(this._container.instructions._visible == false)
      {
         this._container.instructions._visible = true;
         this._container.instructions._xscale = 0;
         this._container.instructions._yscale = 0;
         com.greensock.TweenMax.to(this._container.instructions,0.7,{_xscale:100,_yscale:100,ease:com.greensock.easing.Bounce.easeOut});
      }
   }
   function onClick()
   {
      if(this._item.dy == 0)
      {
         this._item.dy = -3;
      }
   }
   function step()
   {
      var _loc2_;
      var _loc5_ = false;
      var _loc4_ = 0;
      var _loc3_;
      while(_loc4_ < this.NUM_PIRANHAS)
      {
         _loc2_ = this._container["piranha" + _loc4_];
         _loc3_ = _loc2_._x + _loc2_.dir * _loc2_.speed;
         if(_loc3_ < this.MIN_X && _loc2_.dir < 0 || _loc3_ > this.MAX_X && _loc2_.dir > 0)
         {
            _loc2_.dir = - _loc2_.dir;
            _loc2_._xscale = -100 * _loc2_.dir;
         }
         else
         {
            _loc2_._x = _loc3_;
         }
         if(this._item.dy < 0 && _loc2_.hitTest(this._item.collision) && this._item._y > _loc2_._y)
         {
            _loc5_ = true;
         }
         _loc4_ = _loc4_ + 1;
      }
      if(!this._itemWon)
      {
         if(_loc5_ && this._item.dy < 0)
         {
            this._item.dy = 4;
         }
         this._item._y += this._item.dy;
         if(this._item.dy != 0)
         {
            this._item.dx += Math.random() * 1 - 0.5;
            this._item._x += this._item.dx;
            if(this._item._x > this.MAX_X && this._item.dx > 0 || this._item._x < this.MIN_X && this._item.dx < 0)
            {
               this._item.dx = - this._item.dx;
            }
         }
         if(this._item._y < -48)
         {
            this.itemWon();
         }
         else if(this._item._y > 30 && this._item.dy > 0)
         {
            this._item._y = 30;
            this._item.dy = 0;
            this._item.dx = Math.random() * 0.6 - 0.3;
         }
      }
   }
   function itemWon()
   {
      this._itemWon = true;
      com.greensock.TweenMax.to(this._container.instructions,0.7,{_alpha:0});
      this._sceneObj.bonusItemWon();
   }
}
