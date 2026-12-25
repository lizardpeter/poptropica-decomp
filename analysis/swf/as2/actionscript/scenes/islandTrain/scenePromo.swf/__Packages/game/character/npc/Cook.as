class game.character.npc.Cook extends game.character.npc.Npc
{
   var _id;
   var _menuContainer;
   var _orderContainer;
   var _orderContainerBase;
   var _orders;
   var _preparingOrder;
   var clip;
   var dispatchEvent;
   var x;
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
      super.type = game.character.CharacterType.COOK;
      this._orders = new Array();
   }
   function reset()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._orders.length)
      {
         caurina.transitions.Tweener.removeTweens(this._orders[_loc2_].bar);
         this._orders[_loc2_].bar.removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this._orders = new Array();
      this._preparingOrder = false;
   }
   function setup()
   {
      super.setup();
      delete this.clip.onPress;
      delete this.clip.onRelease;
      delete this.clip.onRollOver;
      this.clip.onRollOver = Delegate.create(this,this.rollOverEvent);
      this.clip.onPress = Delegate.create(this,this.clickEvent);
   }
   function showMenu(orders)
   {
      if(this._menuContainer != null)
      {
         return undefined;
      }
      var _loc3_;
      var _loc6_;
      var _loc7_ = 80;
      this._menuContainer = this._orderContainerBase.createEmptyMovieClip("menuContainer",this._orderContainerBase.getNextHighestDepth());
      this._menuContainer._x = super.x - _loc7_;
      this._menuContainer._y = super.y - 200;
      var _loc4_ = 0;
      while(_loc4_ < orders.length)
      {
         _loc6_ = this._menuContainer.getNextHighestDepth();
         _loc3_ = this._menuContainer.attachMovie(this.BUBBLE_ASSET,this.BUBBLE_ASSET + _loc6_,_loc6_);
         _loc3_.attachMovie(orders[_loc4_],orders[_loc4_],_loc3_.getNextHighestDepth());
         _loc3_.onPress = Delegate.create(this,this.orderPickedFromMenu,orders[_loc4_]);
         _loc3_.onRollOver = Delegate.create(this,this.menuButtonUpdate,_loc3_,true);
         _loc3_.onRollOut = Delegate.create(this,this.menuButtonUpdate,_loc3_,false);
         _loc3_._x = _loc7_ * _loc4_;
         _loc4_ = _loc4_ + 1;
      }
      this._menuContainer._alpha = 0;
      caurina.transitions.Tweener.addTween(this._menuContainer,{time:0.25,transition:"linear",_alpha:100});
   }
   function orderPickedFromMenu(order)
   {
      caurina.transitions.Tweener.addTween(this._menuContainer,{time:0.25,transition:"linear",_alpha:0,onComplete:Delegate.create(this,this.removeMenu)});
      this.addOrder(order);
   }
   function removeMenu()
   {
      this._menuContainer.removeMovieClip();
      this._menuContainer = null;
   }
   function addOrder(order)
   {
      var _loc4_ = this._orderContainer.getNextHighestDepth();
      var _loc3_ = this._orderContainer.attachMovie(this.PROGRESS_BAR_ASSET,order + "_progress_" + _loc4_,_loc4_);
      _loc3_.attachMovie(order,order,_loc3_.getNextHighestDepth(),{_y:4});
      _loc3_._x = this.ORDER_PROGRESS_BAR_X;
      _loc3_._y -= this._orders.length * this.ORDER_PROGRESS_BAR_SPACING;
      _loc3_.total._xscale = 0;
      this._orders.push({type:order,bar:_loc3_,time:0,ready:false});
      _loc3_._alpha = 0;
      caurina.transitions.Tweener.addTween(_loc3_,{transition:"linear",time:0.25,_alpha:100});
      if(!this._preparingOrder)
      {
         this._preparingOrder = true;
         super.clip._xscale = -100;
      }
      this.dispatchEvent({type:"OrderStarted",order:order});
   }
   function menuButtonUpdate(clip, over)
   {
      if(over)
      {
         this.dispatchEvent({type:"MenuButtonRollOver"});
         utils.ImageUtils.customBounceTransition(clip,115,0.5,110);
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
   function orderReady(order)
   {
      order.ready = true;
      caurina.transitions.Tweener.addTween(order.bar,{transition:"linear",time:0.25,_alpha:0,onComplete:Delegate.create(this,this.removeClip,order.bar)});
      this.dispatchEvent({type:"OrderReady",order:order.type});
      this._orders.shift();
      var _loc3_;
      if(this._orders.length == 0)
      {
         this._preparingOrder = false;
         super.clip._xscale = 100;
      }
      else
      {
         _loc3_ = 0;
         while(_loc3_ < this._orders.length)
         {
            order = this._orders[_loc3_];
            caurina.transitions.Tweener.addTween(order.bar,{transition:"linear",time:0.25,_y:order.bar._y + this.ORDER_PROGRESS_BAR_SPACING});
            _loc3_ = _loc3_ + 1;
         }
      }
   }
   function rollOverEvent(event)
   {
      if(this._orders.length < this._maxOrders)
      {
         this.dispatchEvent({type:"RollOver",id:this._id});
      }
   }
   function clickEvent(event)
   {
      if(!this.clip.talking)
      {
      }
      if(this._orders.length < this._maxOrders)
      {
         this.dispatchEvent({type:"ReadyForOrder",id:this._id});
      }
      else
      {
         this.dispatchEvent({type:"Busy",id:this._id});
      }
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function set orderContainer(clip)
   {
      this._orderContainerBase = clip;
      this._orderContainer = clip.createEmptyMovieClip("orderProgress",clip.getNextHighestDepth());
      this._orderContainer._x = this.ORDER_PROGRESS_BAR_X;
      this._orderContainer._y = this.ORDER_PROGRESS_BAR_Y;
      this._orderContainer.onEnterFrame = Delegate.create(this,this.updateOrders);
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
