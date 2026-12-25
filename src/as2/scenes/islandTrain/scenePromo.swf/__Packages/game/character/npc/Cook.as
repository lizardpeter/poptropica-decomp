class game.character.npc.Cook extends game.character.npc.Npc
{
   var _maxOrders = 1;
   var _orderTime = 200;
   var ORDER_PROGRESS_BAR_X = 50;
   var ORDER_PROGRESS_BAR_Y = 400;
   var ORDER_PROGRESS_BAR_SPACING = 40;
   var PROGRESS_BAR_ASSET = "bar";
   var BUBBLE_ASSET = "bubble";
   function Cook(clip)
   {
      super(clip);
      super.__set__type(game.character.CharacterType.COOK);
      this._orders = new Array();
   }
   function reset()
   {
      for(var _loc2_ = 0; _loc2_ < this._orders.length; _loc2_++)
      {
         caurina.transitions.Tweener.removeTweens(this._orders[_loc2_].bar);
         this._orders[_loc2_].bar.removeMovieClip();
      }
      this._orders = new Array();
      this._preparingOrder = false;
   }
   function setup()
   {
      super.setup();
      delete this.__get__clip().onPress;
      delete this.__get__clip().onRelease;
      delete this.__get__clip().onRollOver;
      this.__get__clip().onRollOver = Delegate.create(this, this.rollOverEvent);
      this.__get__clip().onPress = Delegate.create(this, this.clickEvent);
   }
   function showMenu(orders) /*: 11 5 */
   {
      if(this._menuContainer != null)
      {
         return;
      }
      var _loc3_ = undefined;
      var _loc6_ = undefined;
      var _loc7_ = 80;
      this._menuContainer = this._orderContainerBase.createEmptyMovieClip("menuContainer", this._orderContainerBase.getNextHighestDepth());
      this._menuContainer._x = super.__get__x() - _loc7_;
      this._menuContainer._y = super.__get__y() - 200;
      for(var _loc4_ = 0; _loc4_ < orders.length; _loc4_++)
      {
         _loc6_ = this._menuContainer.getNextHighestDepth();
         _loc3_ = this._menuContainer.attachMovie(this.BUBBLE_ASSET, this.BUBBLE_ASSET + _loc6_, _loc6_);
         _loc3_.attachMovie(orders[_loc4_], orders[_loc4_], _loc3_.getNextHighestDepth());
         _loc3_.onPress = Delegate.create(this, this.orderPickedFromMenu, orders[_loc4_]);
         _loc3_.onRollOver = Delegate.create(this, this.menuButtonUpdate, _loc3_, true);
         _loc3_.onRollOut = Delegate.create(this, this.menuButtonUpdate, _loc3_, false);
         _loc3_._x = _loc7_ * _loc4_;
      }
      this._menuContainer._alpha = 0;
      caurina.transitions.Tweener.addTween(this._menuContainer, {time: 0.25, transition: "linear", _alpha: 100});
   }
   function orderPickedFromMenu(order) /*: 7 6 */
   {
      caurina.transitions.Tweener.addTween(this._menuContainer, {time: 0.25, transition: "linear", _alpha: 0, onComplete: Delegate.create(this, this.removeMenu)});
      this.addOrder(order);
   }
   function removeMenu()
   {
      this._menuContainer.removeMovieClip();
      this._menuContainer = null;
   }
   function addOrder(order) /*: 12 9 */
   {
      var _loc4_ = this._orderContainer.getNextHighestDepth();
      var _loc3_ = this._orderContainer.attachMovie(this.PROGRESS_BAR_ASSET, order + "_progress_" + _loc4_, _loc4_);
      _loc3_.attachMovie(order, order, _loc3_.getNextHighestDepth(), {_y: 4});
      _loc3_._x = this.ORDER_PROGRESS_BAR_X;
      _loc3_._y -= this._orders.length * this.ORDER_PROGRESS_BAR_SPACING;
      _loc3_.total._xscale = 0;
      this._orders.push({type: order, bar: _loc3_, time: 0, ready: false});
      _loc3_._alpha = 0;
      caurina.transitions.Tweener.addTween(_loc3_, {transition: "linear", time: 0.25, _alpha: 100});
      if(!this._preparingOrder)
      {
         this._preparingOrder = true;
         super.__get__clip()._xscale = -100;
      }
      this.dispatchEvent({type: "OrderStarted", order: order});
   }
   function menuButtonUpdate(clip, over) /*: 5 2 4 */
   {
      if(over)
      {
         this.dispatchEvent({type: "MenuButtonRollOver"});
         utils.ImageUtils.customBounceTransition(clip, 115, 0.5, 110);
      }
      else
      {
         utils.ImageUtils.animationContract(clip);
      }
   }
   function updateOrders()
   {
      this._orderContainer._x = this.x;
      var _loc3_ = this._orders.slice();
      var _loc2_ = _loc3_[0];
      if(!_loc2_.ready && _loc2_.bar)
      {
         _loc2_.time += 1;
         if(_loc2_.time >= this._orderTime)
         {
            this.orderReady(_loc2_);
         }
         _loc2_.bar.total._xscale = _loc2_.time / this._orderTime * 100;
      }
   }
   function orderReady(order) /*: 11 4 */
   {
      order.ready = true;
      caurina.transitions.Tweener.addTween(order.bar, {transition: "linear", time: 0.25, _alpha: 0, onComplete: Delegate.create(this, this.removeClip, order.bar)});
      this.dispatchEvent({type: "OrderReady", order: order.type});
      this._orders.shift();
      if(this._orders.length == 0)
      {
         this._preparingOrder = false;
         super.__get__clip()._xscale = 100;
      }
      else
      {
         for(_loc3_ = 0; _loc3_ < this._orders.length; _loc3_++)
         {
            order = this._orders[_loc3_];
            caurina.transitions.Tweener.addTween(order.bar, {transition: "linear", time: 0.25, _y: order.bar._y + this.ORDER_PROGRESS_BAR_SPACING});
         }
      }
   }
   function rollOverEvent(event) /*: 4 0 */
   {
      if(this._orders.length < this._maxOrders)
      {
         this.dispatchEvent({type: "RollOver", id: this._id});
      }
   }
   function clickEvent(event) /*: 4 0 */
   {
      if(this.__get__clip().talking)
      {
      }
      if(this._orders.length < this._maxOrders)
      {
         this.dispatchEvent({type: "ReadyForOrder", id: this._id});
      }
      else
      {
         this.dispatchEvent({type: "Busy", id: this._id});
      }
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function set orderContainer(clip)
   {
      this._orderContainerBase = clip;
      this._orderContainer = clip.createEmptyMovieClip("orderProgress", clip.getNextHighestDepth());
      this._orderContainer._x = this.ORDER_PROGRESS_BAR_X;
      this._orderContainer._y = this.ORDER_PROGRESS_BAR_Y;
      this._orderContainer.onEnterFrame = Delegate.create(this, this.updateOrders);
   }
   function set orderTime(orderTime)
   {
      this._orderTime = orderTime;
   }
   function set maxOrders(maxOrders)
   {
      this._maxOrders = maxOrders;
   }
   function get currentOrdersTotal()
   {
      return this._orders.length;
   }
}
