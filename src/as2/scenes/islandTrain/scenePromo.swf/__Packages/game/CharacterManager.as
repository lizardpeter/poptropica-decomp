class game.CharacterManager
{
   var _shift = 0;
   var _remainingGuests = 0;
   var _queuedGuests = 0;
   var _visibleGuests = 0;
   var _minGuestDelay = 1000;
   var _maxGuestDelay = 5500;
   var _currentTraySlotNumber = 4;
   var _currentVip = null;
   var ORDER_X = 2480;
   var ORDER_Y = 402;
   var MAX_ORDERS_READY = 3;
   var ORDER_SPACE = 60;
   var MAX_VISIBLE = 5;
   var MAX_INSIDE = 5;
   var CHARACTER_ASSET_PATH = "char.swf";
   var GUEST_SPACE = 100;
   var GUEST_SPACE_OFFSET = 5;
   function CharacterManager(container, base) /*: 4 3 2 */
   {
      this._container = container;
      this._base = base;
      this._employees = new Array();
      this._idManager = new game.IdManager();
      this._behindWindowDepths = new game.IdManager();
      this._frontWindowDepths = new game.IdManager();
      this._windowContainerDepth = this._container.getNextHighestDepth() + this.MAX_VISIBLE;
      this._counterContainerDepth = this._windowContainerDepth + this.MAX_VISIBLE + 1;
      this._behindWindowDepths.setRange(this._windowContainerDepth - this.MAX_VISIBLE, this._windowContainerDepth - 1);
      this._frontWindowDepths.setRange(this._windowContainerDepth + 1, this._counterContainerDepth - 1);
      this._windowContainer = this._container.attachMovie("windowContainer", "windowContainer", this._windowContainerDepth);
      this._windowContainer.back.cacheAsBitmap = true;
      this._door = this._windowContainer.door;
      this._counterContainer = this._container.attachMovie("counterContainer", "counterContainer", this._counterContainerDepth);
      this._counterContainer.cacheAsBitmap = true;
      this._orderContainer = this._container.createEmptyMovieClip("orderContainer", this._counterContainerDepth + 2);
      this._readyOrders = new Array(this.MAX_ORDERS_READY);
      utils.ArrayUtils.fillArray(this._readyOrders, "empty");
      this._eventManager = new game.EventManager();
      mx.events.EventDispatcher.initialize(this);
      this._orderTypeLabels = new Object();
      this._orderTypeLabels[game.character.OrderType.BEER] = "root beer";
      this._orderTypeLabels[game.character.OrderType.BURGER] = "hamburger platter";
      this._orderTypeLabels[game.character.OrderType.CHICKEN] = "chicken platter";
      this._orderTypeLabels[game.character.OrderType.COFFEE] = "coffee";
      this._orderTypeLabels[game.character.OrderType.DESSERT] = "dessert special";
      this._orderTypeLabels[game.character.OrderType.SODA] = "soda";
      this._vipTypes = [game.character.VipType.EDISON, game.character.VipType.TWAIN, game.character.VipType.HOUDINI, game.character.VipType.EIFFEL, game.character.VipType.TESLA];
      caurina.transitions.properties.ColorShortcuts.init();
   }
   function restart(shift, totalGuests, currentVip) /*: 6 4 3 5 */
   {
      _global.clearTimeout(this._hostSeatingTimer);
      _global.clearTimeout(this._newGuestTimer);
      _global.clearTimeout(this._guestResponseLeaveTimer);
      _global.clearTimeout(this._guestResponseSeatedTimer);
      this._base.hideSay(this._player.__get__clip());
      this._base.hideChat();
      <game.character.npc.Cook>(this._employees[game.character.CharacterType.COOK]).reset();
      this._idManager.reset();
      this._behindWindowDepths.reset();
      this._frontWindowDepths.reset();
      this._behindWindowDepths.setRange(this._windowContainerDepth - this.MAX_VISIBLE, this._windowContainerDepth - 1);
      this._frontWindowDepths.setRange(this._windowContainerDepth + 1, this._counterContainerDepth - 1);
      this._tray.reset();
      this.removeReadyOrders();
      this.removeGuests();
      this._visibleGuests = 0;
      this._queuedGuests = 0;
      this.start(shift, totalGuests, currentVip);
   }
   function start(shift, totalGuests, currentVip)
   {
      trace("CharacterManager :: start " + arguments);
      this._shift = shift;
      this._remainingGuests = totalGuests;
      this._guests = new GroupManager();
      if(shift > 0)
      {
         this._currentVip = currentVip;
      }
      if(this._activeUpgrades[game.UpgradeType.TRAY])
      {
         this._currentTraySlotNumber = 6;
      }
      else
      {
         this._currentTraySlotNumber = 4;
      }
      var _loc3_ = this._employees[game.character.CharacterType.COOK];
      if(this._activeUpgrades[game.UpgradeType.COOK])
      {
         _loc3_.__set__orderTime(100);
         _loc3_.__set__maxOrders(3);
         _loc3_.updateLook(game.character.CharacterType.look(game.character.CharacterType.COOK_FAST));
      }
      else
      {
         _loc3_.__set__orderTime(150);
         _loc3_.__set__maxOrders(1);
      }
      if(this._activeUpgrades[game.UpgradeType.HOST])
      {
         this._employees[game.character.CharacterType.HOST].clip._visible = true;
      }
      else
      {
         this._employees[game.character.CharacterType.HOST].clip._visible = false;
      }
      if(this._activeUpgrades[game.UpgradeType.BUSBOY])
      {
         this._employees[game.character.CharacterType.BUSBOY].clip._visible = true;
      }
      else
      {
         this._employees[game.character.CharacterType.BUSBOY].clip._visible = false;
      }
      this._tray.__set__slotNumber(this._currentTraySlotNumber);
      this.tryShowGuest();
   }
   function addPlayer(player)
   {
      this._player = player;
      this._tray = new game.character.Tray(this._player.__get__clip(), this._container);
      this._tray.__set__slotNumber(this._currentTraySlotNumber);
      this._tray.__get__clip().onEnterFrame = Delegate.create(this, this.updateTray);
   }
   function updateTray()
   {
      this._tray.__get__clip()._x = -this._base.camera._x + 80;
      this._tray.__get__clip()._y = -this._base.camera._y + 60;
   }
   function addEmployee(employee)
   {
      this._employees[employee.__get__type()] = employee;
      if(employee.__get__type() == game.character.CharacterType.COOK)
      {
         <game.character.npc.Cook>(employee).__set__orderContainer(this._orderContainer);
         this._eventManager.add(employee, employee.__get__clip(), "RollOver", Delegate.create(this, this.npcRollOverEvent));
         this._eventManager.add(employee, employee.__get__clip(), "OrderReady", Delegate.create(this, this.cookOrderReady));
         this._eventManager.add(employee, employee.__get__clip(), "ReadyForOrder", Delegate.create(this, this.cookReadyForOrder));
         this._eventManager.add(employee, employee.__get__clip(), "Busy", Delegate.create(this, this.cookBusy));
         this._eventManager.add(employee, employee.__get__clip(), "MenuButtonRollOver", Delegate.create(this, this.npcRollOverEvent));
         this._eventManager.add(employee, employee.__get__clip(), "OrderStarted", Delegate.create(this, this.cookOrderStarted));
      }
      this._eventManager.add(employee, employee.__get__clip(), "Loaded", Delegate.create(this, this.employeeLoaded, employee.__get__type()));
      employee.__set__look(game.character.CharacterType.look(employee.__get__type()));
      employee.load();
   }
   function employeeLoaded(event, type)
   {
      if(this._activeUpgrades[game.UpgradeType.HOST] && type == game.character.CharacterType.HOST || this._activeUpgrades[game.UpgradeType.BUSBOY] && type == game.character.CharacterType.BUSBOY || type == game.character.CharacterType.COOK)
      {
         event.clip._visible = true;
      }
      else
      {
         event.clip._visible = false;
      }
      if(type == game.character.CharacterType.BUSBOY)
      {
         event.clip.interaction = "phrase";
         event.clip.talkyText = game.character.CharacterResponses.addLineBreaks(game.character.CharacterResponses.BUSBOY);
      }
      else if(type == game.character.CharacterType.HOST)
      {
         event.clip.interaction = "phrase";
         event.clip.talkyText = game.character.CharacterResponses.addLineBreaks(game.character.CharacterResponses.HOST);
      }
      event.clip.isMasked = true;
   }
   function removeGuest(guest)
   {
      var _loc3_ = guest.__get__clip().getDepth();
      this._base.hideSay(guest.__get__clip());
      if(_loc3_ > this._windowContainerDepth)
      {
         this._frontWindowDepths.unlock(_loc3_);
      }
      this._eventManager.removeAll(guest, guest.__get__clip());
      guest.destroy();
      this._guests.removeElement(guest.__get__id());
   }
   function removeGuests()
   {
      var _loc3_ = this._guests.getAllElements();
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         this.removeGuest(_loc3_[_loc2_]);
      }
      this._guests.deleteAllElements();
   }
   function removeReadyOrders()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.MAX_ORDERS_READY; _loc2_++)
      {
         _loc3_ = this._readyOrders[_loc2_];
         _loc3_.clip.removeMovieClip();
         this._readyOrders[_loc2_] = "empty";
      }
   }
   function tryShowGuest()
   {
      if(this._remainingGuests > 0)
      {
         if(this._visibleGuests < this.MAX_VISIBLE && this._visibleGuests < this._remainingGuests)
         {
            this._visibleGuests++;
            trace("CharacterManager :: Showing guest " + this._visibleGuests + " / " + this.MAX_VISIBLE);
            this.loadGuest();
         }
         this._newGuestTimer = _global.setTimeout(Delegate.create(this, this.tryShowGuest), utils.Utils.getRandomNumber(this._minGuestDelay, this._maxGuestDelay));
      }
   }
   function loadGuest()
   {
      var _loc5_ = this._behindWindowDepths.lock();
      if(_loc5_ != null)
      {
         _loc4_ = this._container.createEmptyMovieClip("guest" + this._idManager.unique(), _loc5_);
         _loc4_._x = this._lineStart.x;
         _loc4_._y = this._lineStart.y;
         _loc2_ = undefined;
         if(this._currentVip != null && Math.random() > 0.75)
         {
            _loc3_ = this._vipTypes[this._currentVip];
            _loc2_ = new game.character.npc.Vip(_loc4_);
            <game.character.npc.Vip>(_loc2_).__set__vipType(_loc3_);
            <game.character.npc.Vip>(_loc2_).__set__reward(game.character.VipType.reward(_loc3_));
            _loc2_.__set__look(game.character.VipType.look(_loc3_));
            trace("setup : vipType : " + _loc3_ + " look : " + game.character.VipType.look(_loc3_) + " _currentVip : " + this._currentVip);
            this._currentVip = null;
         }
         else
         {
            _loc2_ = new game.character.npc.Guest(_loc4_);
         }
         _loc2_.__set__id(this._guests.addElement(_loc2_));
         this._eventManager.add(_loc2_, _loc2_.__get__clip(), "RollOver", Delegate.create(this, this.npcRollOverEvent));
         this._eventManager.add(_loc2_, _loc2_.__get__clip(), "ReadyToSit", Delegate.create(this, this.guestReadyToSitEvent));
         this._eventManager.add(_loc2_, _loc2_.__get__clip(), "ReadyToLeave", Delegate.create(this, this.guestReadyToLeaveEvent));
         this._eventManager.add(_loc2_, _loc2_.__get__clip(), "Loaded", Delegate.create(this, this.guestLoaded));
         this._eventManager.add(_loc2_, _loc2_.__get__clip(), "CheckForOrder", Delegate.create(this, this.checkForOrderEvent));
         this._eventManager.add(_loc2_, _loc2_.__get__clip(), "ReachedPoint", Delegate.create(this, this.guestReachedPoint));
         this._eventManager.add(_loc2_, _loc2_.__get__clip(), "ReadyToOrder", Delegate.create(this, this.guestReadyToOrder));
         _loc2_.load();
      }
      else
      {
         trace("CharacterManager :: ERROR insufficient character slots!");
      }
   }
   function moveUpInQueue(guest)
   {
      var _loc3_ = new flash.geom.Point();
      var _loc4_ = this._entrance.__get__x() + this.GUEST_SPACE;
      _loc3_.y = guest.__get__clip()._y;
      if(guest.__get__queuePosition() >= this.MAX_INSIDE)
      {
         if(guest.__get__queuePosition() == this.MAX_INSIDE)
         {
            _loc3_.x = this._hostStand.__get__x() - (guest.__get__queuePosition() - 1) * this.GUEST_SPACE;
            guest.enqueuePath([new flash.geom.Point(this._entrance.__get__x(), guest.__get__clip()._y), _loc3_]);
         }
         else
         {
            _loc3_.x = this._entrance.__get__x() + this.GUEST_SPACE * 2 + (guest.__get__queuePosition() - 1 - this.MAX_INSIDE) * this.GUEST_SPACE;
            guest.enqueuePoint(_loc3_);
         }
      }
      else if(guest.__get__queuePosition() < this.MAX_INSIDE)
      {
         _loc3_.x = this._hostStand.__get__x() - (guest.__get__queuePosition() - 1) * this.GUEST_SPACE;
         guest.enqueuePoint(_loc3_);
      }
      guest.__set__queuePosition(guest.__get__queuePosition()--);
      trace("CharacterManager :: moving guest at position : " + (guest.__get__queuePosition() + 1) + " to : " + guest.__get__queuePosition() + " targetPosition: " + _loc3_ + " init pos : " + guest.__get__x());
   }
   function moveToEndOfQueue(guest)
   {
      var _loc2_ = new flash.geom.Point();
      _loc2_.y = guest.y;
      guest.__set__state(game.character.GuestState.WAIT);
      if(this._queuedGuests >= this.MAX_INSIDE)
      {
         _loc2_.x = this._entrance.__get__x() + this.GUEST_SPACE * 2 + (this._queuedGuests - this.MAX_INSIDE) * this.GUEST_SPACE;
         guest.moveToPoint(_loc2_);
      }
      else
      {
         _loc2_.x = this._hostStand.__get__x() - this._queuedGuests * this.GUEST_SPACE;
         guest.followPath([new flash.geom.Point(this._entrance.__get__x(), guest.__get__clip()._y), _loc2_]);
      }
      trace("CharacterManager :: moving guest at position : " + this._queuedGuests + " to : " + _loc2_);
      guest.__set__queuePosition(this._queuedGuests);
      this._queuedGuests++;
   }
   function guestReachedPoint(event)
   {
      var _loc2_ = this._guests.getElementByID(event.id, 0);
      if(event.point.x == this._entrance.__get__x())
      {
         this.guestReachedEntrance(_loc2_);
      }
      else if(event.point.x == this._hostStand.__get__x())
      {
         this.guestReachedFront(_loc2_);
      }
   }
   function guestReachedEntrance(guest)
   {
      var _loc2_ = this._frontWindowDepths.lock();
      if(_loc2_ != null)
      {
         this.swingDoor();
         this.moveGuestToForeground(guest, _loc2_);
      }
      else
      {
         trace("CharacterManager :: ERROR insufficient character slots!");
      }
   }
   function moveGuestToForeground(guest, newDepth)
   {
      guest.__set__y(this._entrance.y);
      var _loc3_ = guest.__get__clip().getDepth();
      guest.__get__clip().swapDepths(newDepth);
      this._behindWindowDepths.unlock(_loc3_);
      utils.ColorUtils.removeClipColor(guest.__get__clip());
   }
   function swingDoor() /*: 7 */
   {
      caurina.transitions.Tweener.removeTweens(this._door);
      caurina.transitions.Tweener.addTween(this._door, {_brightness: 0.5, time: 0.25, transition: "easeOutSine", _xscale: 30});
      caurina.transitions.Tweener.addTween(this._door, {delay: 0.25, _brightness: 0, time: 0.25, transition: "easeInSine", _xscale: 100});
   }
   function guestReachedFront(guest)
   {
      guest.__set__state(game.character.GuestState.READY_TO_SIT);
      this._eventManager.remove(guest, guest.__get__clip(), "ReachedPoint");
      this._eventManager.remove(guest, guest.__get__clip(), "ReachedFinalPoint");
      if(this._activeUpgrades[game.UpgradeType.HOST])
      {
         _loc5_ = this._sceneManager.getRandomSeat();
         if(_loc5_ != null)
         {
            this._hostSeatingTimer = _global.setTimeout(Delegate.create(this, this.guestReadyToSitEvent, {seat: _loc5_, id: guest.__get__id()}, true), 1000);
         }
         else
         {
            this._guestIDWaitingForTable = guest.id;
         }
      }
   }
   function removeGuestId(id)
   {
      this.removeGuest(this._guests.getElementByID(id, 0));
   }
   function guestLoaded(event)
   {
      var _loc3_ = this._guests.getElementByID(event.id, 0);
      this._eventManager.remove(_loc3_, _loc3_.__get__clip(), "Loaded");
      event.clip.isMasked = true;
      utils.ColorUtils.setClipColor(event.clip, [-255, -255, -255]);
      delete event.clip.onPress;
      delete event.clip.onRelease;
      delete event.clip.onRollOver;
      this.moveToEndOfQueue(_loc3_);
   }
   function checkForOrderEvent(event)
   {
      var _loc3_ = this._tray.removeOrder(event.order);
      var _loc2_ = this._guests.getElementByID(event.id, 0);
      if(_loc3_ == "empty")
      {
         this.characterResponse(_loc2_, game.character.CharacterResponses.order_empty());
      }
      else if(_loc3_ == "wrong")
      {
         this.characterResponse(_loc2_, game.character.CharacterResponses.order_wrong());
      }
      else if(_loc3_ == "ok")
      {
         this.characterResponse(_loc2_, game.character.CharacterResponses.order_ok());
         _loc2_.__set__state(game.character.GuestState.EATING);
         this._sceneManager.serveSeat(_loc2_.__get__seat().__get__id(), event.order);
      }
   }
   function guestReadyToSitEvent(event, fromHost)
   {
      if(this._activeUpgrades[game.UpgradeType.HOST] && !fromHost)
      {
         this.characterResponse(this._employees[game.character.CharacterType.HOST], game.character.CharacterResponses.HOST);
         return;
      }
      var _loc3_ = this._guests.getElementByID(event.id, 0);
      var _loc4_ = undefined;
      if(event.seat)
      {
         _loc4_ = event.seat;
      }
      else
      {
         _loc4_ = this._sceneManager.getRandomSeat();
      }
      if(_loc4_ != null)
      {
         this._guestIDWaitingForTable = null;
         this._eventManager.remove(_loc3_, _loc3_.__get__clip(), "ReadyToSit");
         if(this._activeUpgrades[game.UpgradeType.HOST])
         {
            this.characterResponse(this._employees[game.character.CharacterType.HOST], game.character.CharacterResponses.takeASeat());
         }
         else
         {
            this.characterResponse(this._player, game.character.CharacterResponses.takeASeat());
         }
         this._guestResponseSeatedTimer = _global.setTimeout(Delegate.create(this, this.characterResponse, _loc3_, game.character.CharacterResponses.seated()), 1000);
         _loc3_.takeSeat(_loc4_);
         this._queuedGuests--;
         this.moveUpGuests();
      }
      else
      {
         this._guestIDWaitingForTable = event.id;
         if(this._sceneManager.__get__totalDirtySeats() > 0)
         {
            this._guestResponseSeatedTimer = _global.setTimeout(Delegate.create(this, this.characterResponse, _loc3_, game.character.CharacterResponses.dirtySeat()), 1000);
            this.characterResponse(this._player, game.character.CharacterResponses.NO_CLEAN_SEATS);
         }
         else
         {
            this.characterResponse(this._player, game.character.CharacterResponses.NO_EMPTY_SEATS);
         }
      }
   }
   function guestReadyToOrder(event)
   {
   }
   function guestReadyToLeaveEvent(event) /*: 9 4 */
   {
      var _loc3_ = this._guests.getElementByID(event.id, 0);
      if(_loc3_.__get__type() == game.character.CharacterType.VIP)
      {
         this.dispatchEvent({type: "GotReward", reward: <game.character.npc.Vip>(_loc3_).__get__reward()});
         this._guestResponseLeaveTimer = _global.setTimeout(Delegate.create(this, this.characterResponse, _loc3_, game.character.CharacterResponses.leaveVip()), 750);
      }
      else
      {
         this._guestResponseLeaveTimer = _global.setTimeout(Delegate.create(this, this.characterResponse, _loc3_, game.character.CharacterResponses.leave()), 750);
      }
      this.dispatchEvent({type: "GuestFinished", x: _loc3_.__get__x(), y: _loc3_.__get__y()});
      _loc3_.leave(this._entrance.__get__x());
      this._sceneManager.dirtySeat(event.seatID);
      this._eventManager.remove(_loc3_, _loc3_.__get__clip(), "ReadyToLeave");
      this._eventManager.add(_loc3_, _loc3_.__get__clip(), "ReachedPoint", Delegate.create(this, this.guestLeftBuilding));
   }
   function cleanSeat(event) /*: 5 4 */
   {
      if(this._tray.__get__roomForMore())
      {
         this._tray.addOrder(game.character.OrderType.DIRTY);
         this._sceneManager.cleanSeat(event.id);
         if(this._activeUpgrades[game.UpgradeType.HOST] && this._guestIDWaitingForTable != null)
         {
            _loc3_ = this._sceneManager.getRandomSeat();
            if(_loc3_ != null)
            {
               this.guestReadyToSitEvent({seat: _loc3_, id: this._guestIDWaitingForTable}, true);
            }
         }
      }
      else
      {
         this.characterResponse(this._player, game.character.CharacterResponses.TRAY_FULL);
      }
   }
   function guestLeftBuilding(event) /*: 5 4 */
   {
      this.swingDoor();
      var _loc2_ = this._guests.getElementByID(event.id, 0);
      this.removeGuest(_loc2_);
      this._visibleGuests--;
      this._remainingGuests--;
      if(_loc2_.__get__type() == game.character.CharacterType.VIP)
      {
         this._sceneManager.showVipPortrait(<game.character.npc.Vip>(_loc2_).__get__vipType());
      }
      if(this._remainingGuests < 1)
      {
         this.dispatchEvent({type: "Won"});
      }
   }
   function moveUpGuests()
   {
      var _loc3_ = this._guests.getElementsWithPropertyValue(0, "state", game.character.GuestState.WAIT);
      trace("CharacterManager : waiting guests : " + _loc3_.length);
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         this.moveUpInQueue(_loc3_[_loc2_]);
      }
   }
   function npcRollOverEvent(event)
   {
      this._base.useArrow();
   }
   function characterResponse(character, response) /*: 4 3 2 */
   {
      this._base.manualSay(character.__get__clip(), game.character.CharacterResponses.addLineBreaks(response));
   }
   function cookReadyForOrder(event)
   {
      var _loc2_ = this._employees[game.character.CharacterType.COOK];
      this._eventManager.add(this._player, this._player.__get__clip(), "ReachedPoint", Delegate.create(this, this.giveOrder));
      this._player.moveToPoint(new flash.geom.Point(_loc2_.__get__x(), this._player.__get__y()));
   }
   function giveOrder(event)
   {
      trace("cook give order " + <game.character.npc.Cook>(this._employees[game.character.CharacterType.COOK]).__get__currentOrdersTotal() + " : " + this.totalReadyOrders());
      if(this.totalReadyOrders() + <game.character.npc.Cook>(this._employees[game.character.CharacterType.COOK]).__get__currentOrdersTotal() >= this._readyOrders.length)
      {
         this.characterResponse(this._player, game.character.CharacterResponses.KITCHEN_FULL);
      }
      else
      {
         this._eventManager.remove(this._player, this._player.__get__clip(), "ReachedPoint");
         this.showOrders();
      }
   }
   function totalReadyOrders()
   {
      var _loc2_ = utils.ArrayUtils.findElements(["empty"], this._readyOrders, true);
      return this._readyOrders.length - _loc2_.length;
   }
   function cookBusy(event)
   {
      this.characterResponse(this._employees[game.character.CharacterType.COOK], game.character.CharacterResponses.COOK_BUSY);
   }
   function showOrders()
   {
      var _loc2_ = this._employees[game.character.CharacterType.COOK];
      var _loc3_ = _loc2_.__get__clip();
      this.characterResponse(_loc2_, game.character.CharacterResponses.COOK_SHOW_MENU);
      _loc2_.showMenu(game.character.OrderType.foodTypes);
   }
   function cookOrderReady(event) /*: 9 3 */
   {
      var _loc6_ = this._orderContainer.getNextHighestDepth();
      var _loc2_ = this._orderContainer.attachMovie(event.order, "order_" + _loc6_, _loc6_);
      var _loc4_ = new Object();
      _loc4_.type = event.order;
      _loc4_.clip = _loc2_;
      var _loc5_ = utils.ArrayUtils.getIndex("empty", this._readyOrders);
      _loc2_._x = this.ORDER_X + _loc5_ * this.ORDER_SPACE;
      _loc2_._y = this.ORDER_Y;
      _loc2_.onPress = Delegate.create(this, this.pickUpOrder, _loc4_);
      _loc2_.onRollOver = Delegate.create(this, this.orderRollOver, event.order);
      this._readyOrders[_loc5_] = {type: event.order, clip: _loc2_};
      this.characterResponse(this._employees[game.character.CharacterType.COOK], game.character.CharacterResponses.cookOrderReady(this._orderTypeLabels[event.order]));
   }
   function cookOrderStarted(event)
   {
      this.characterResponse(this._employees[game.character.CharacterType.COOK], game.character.CharacterResponses.cookOrderStarted(this._orderTypeLabels[event.order]));
   }
   function orderRollOver(orderType)
   {
      this._base.pointer.gotoAndStop("exit3D");
      this._base.pointer.labelFld.text = "TAKE " + orderType.toUpperCase();
   }
   function pickUpOrder(order)
   {
      if(this._tray.__get__roomForMore())
      {
         _loc3_ = undefined;
         for(_loc2_ = 0; _loc2_ < this.MAX_ORDERS_READY; _loc2_++)
         {
            _loc3_ = this._readyOrders[_loc2_];
            if(_loc3_.clip == order.clip)
            {
               _loc3_.clip.removeMovieClip();
               this._readyOrders[_loc2_] = "empty";
               this._tray.addOrder(_loc3_.type);
               return;
            }
         }
      }
      else
      {
         this.characterResponse(this._player, game.character.CharacterResponses.TRAY_FULL);
      }
   }
   function locationReady(event)
   {
      switch(event.locationType)
      {
         case game.scene.location.LocationType.SODA_MACHINE:
         case game.scene.location.LocationType.COFFEE_MAKER:
         case game.scene.location.LocationType.BEER_TAP:
            this._tray.addOrder(event.orderType);
            break;
         case game.scene.location.LocationType.DISHWASHER:
            this._tray.removeOrder(event.orderType);
            break;
      }
   }
   function locationInteraction(event)
   {
      switch(event.locationType)
      {
         case game.scene.location.LocationType.SODA_MACHINE:
         case game.scene.location.LocationType.COFFEE_MAKER:
         case game.scene.location.LocationType.BEER_TAP:
            if(this._tray.__get__roomForMore())
            {
               this._sceneManager.engageInputLocation(event.locationType);
            }
            else
            {
               this.characterResponse(this._player, game.character.CharacterResponses.TRAY_FULL);
            }
            break;
         case game.scene.location.LocationType.DISHWASHER:
            if(this._tray.__get__totalDirty() > 0)
            {
               this._sceneManager.engageInputLocation(event.locationType);
            }
            else
            {
               this.characterResponse(this._player, game.character.CharacterResponses.NO_DIRTY);
            }
            break;
         case game.scene.location.LocationType.TRASH:
            if(this._tray.throwAway())
            {
               this._tray.addOrder(game.character.OrderType.DIRTY);
            }
            else
            {
               this.characterResponse(this._player, game.character.CharacterResponses.NO_ORDERS);
            }
            break;
      }
   }
   function set lineStart(lineStart)
   {
      this._lineStart = lineStart;
   }
   function set entrance(entrance)
   {
      this._entrance = entrance;
   }
   function set hostStand(hostStand)
   {
      this._hostStand = hostStand;
   }
   function set sceneManager(sceneManager)
   {
      this._sceneManager = sceneManager;
      this._sceneManager.__set__orderContainer(this._orderContainer);
      this._sceneManager.__set__counterContainer(this._counterContainer);
      this._eventManager.add(this._sceneManager, "sceneManager", "InputLocationReady", Delegate.create(this, this.locationReady));
      this._eventManager.add(this._sceneManager, "sceneManager", "InputLocationInteraction", Delegate.create(this, this.locationInteraction));
      this._eventManager.add(this._sceneManager, "sceneManager", "DirtySeatInteraction", Delegate.create(this, this.cleanSeat));
   }
   function set activeUpgrades(activeUpgrades)
   {
      this._activeUpgrades = activeUpgrades;
   }
   function get maxDepth()
   {
      return this._counterContainerDepth + 1;
   }
   function get vipTypes()
   {
      return this._vipTypes;
   }
}
